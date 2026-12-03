-- ME Paper III (Technical, Public Health): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'public-health', 'Public Health' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'public-health') is null then raise exception 'unknown specialisation public-health'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Demography relates to study of population with regard to:', null, 'Demography studies the size, density, composition and distribution of populations and the processes that change them: fertility, mortality and migration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Fertility', false, 2), ('C', 'Mortality', false, 3), ('D', 'Size and density', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the ICPD,1994 at Cairo, the population community decided that', null, 'The 1994 Cairo ICPD shifted from demographic targets to individual reproductive rights, holding that gender equality and women''s empowerment are central to family planning and development.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Underdevelopment and economic power relationships between the developing and developed world are perpetuating population growth in developing countries', false, 1), ('B', 'Advancing gender equity and women''s empowerment will play a key role in the success of family planning and other development programs', true, 2), ('C', 'Higher population growth is hindering development and governments should invest in family planning programs', false, 3), ('D', 'Family planning programs should be strengthened to achieve demographic objectives', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The occurrence in a community or region of cases of an illness, specific health related behavior or other health related events in excess of normal expectancy for a given period of time.', null, 'This is the standard (Dictionary of Epidemiology) definition of an epidemic: cases clearly in excess of normal expectancy in a community or region for a given period.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Endemic', false, 1), ('B', 'Epidemic', true, 2), ('C', 'Out break', false, 3), ('D', 'Communicable disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Epidemiology can be regarded as the study of', null, 'Epidemiology is the study of the distribution and determinants of health-related states (disease risk) in human populations, and the application of this study to control health problems.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the incidence and causes of human death', false, 1), ('B', 'the functional parameters of the health care delivery system', false, 2), ('C', 'the etiology of human diseases', false, 3), ('D', 'the distribution and determinants of disease risk in human populations', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All are steps in primary prevention of disease EXCEPT', null, 'Treatment of disease is secondary (early diagnosis and treatment) or tertiary prevention; health promotion, nutrition and immunisation are primary prevention.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Promotion of healthy life styles', false, 1), ('B', 'Immunization', false, 2), ('C', 'Treatment', true, 3), ('D', 'Good nutrition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All are true about Focus Group Discussions EXCEPT', null, 'Focus group discussions are a qualitative method: they explore why people behave as they do, help design questionnaires and point to further investigation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the information is quantitative in nature', true, 1), ('B', 'it gives indication for further investigation', false, 2), ('C', 'it helps prepare a questionnaire', false, 3), ('D', 'used to find out why people behave in a particular way', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How does the incidence of cervical cancer rank among all female malignancies in Bhutan?', null, 'Cervical cancer is the most common cancer among Bhutanese women (Bhutan Population-Based Cancer Registry 2019-2022; HPV Information Centre fact sheet), ahead of stomach and breast cancer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'first place', true, 1), ('B', 'fourth place', false, 2), ('C', 'third place', false, 3), ('D', 'second place', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the mortality rate of rabies?', null, 'Once symptoms of rabies appear the disease is almost always fatal: the case-fatality rate is close to 100%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50-60%', false, 1), ('B', '100%', true, 2), ('C', '70-80%', false, 3), ('D', '20-40%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The World Health Day is celebrated on', null, 'World Health Day is celebrated on 7 April, the founding day of WHO in 1948.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'May 12th', false, 1), ('B', 'April 13th', false, 2), ('C', 'April 7th', true, 3), ('D', 'December 18th', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of these can be sterilized by autoclaving except:', null, 'Most plastics melt or deform at autoclave temperature (121 degC) and are sterilised by ethylene oxide or radiation; gloves, culture media and linen can be autoclaved.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Culture media', false, 1), ('B', 'Linen', false, 2), ('C', 'Gloves', false, 3), ('D', 'Plastics', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most heat sensitive vaccine is:', null, 'Oral polio vaccine is the most heat-sensitive of the routine vaccines; it is stored frozen and needs strict cold chain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Measles', false, 1), ('B', 'OPV', true, 2), ('C', 'DPT', false, 3), ('D', 'BCG', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Primary Schedule of hepatitis B vaccination is:', null, 'The standard primary schedule of hepatitis B vaccine is three doses at 0, 1 and 6 months.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1, 2, 12 months', false, 1), ('B', '3, 6 months', false, 2), ('C', '0, 1, 5 months', false, 3), ('D', '0, 1, 6 months', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The confirmatory test for paralytic poliomyelitis is a:', null, 'Paralytic polio is confirmed by isolating poliovirus from stool samples (two samples 24 hours apart within 14 days of paralysis onset).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stool examination', true, 1), ('B', 'Blood examination', false, 2), ('C', 'Nerve examination', false, 3), ('D', 'CSF examination', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All are barriers to good communication EXCEPT?', null, 'Simple words and language help communication; lack of privacy, fear and lack of time are barriers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Adolescents are unable to talk because of fear', false, 1), ('B', 'Lack of privacy', false, 2), ('C', 'Insufficient time to explain', false, 3), ('D', 'The service provider uses simple words and language', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Some misconceptions about communication are:', null, 'Believing communication solves all problems, that it ''breaks down'' physically, and that words mean the same to everyone are all common misconceptions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The meaning we attach to a word will be the meaning everyone else attaches to the word', false, 1), ('B', 'Communication solves all problems', false, 2), ('C', 'Communication physically breaks down', false, 3), ('D', 'All of the given options', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The person who attaches meaning to a message is called', null, 'The receiver decodes the message and attaches meaning to it; the sender (encoder) creates and transmits it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transmitter', false, 1), ('B', 'Encoder', false, 2), ('C', 'Receiver', true, 3), ('D', 'Sender', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Major route of transmission of Hepatitis A is:', null, 'Hepatitis A spreads mainly by the faeco-oral route through contaminated food and water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parenteral route', false, 1), ('B', 'Sexual transmission', false, 2), ('C', 'Faeco-oral route', true, 3), ('D', 'Perinatal transmission', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The contraceptive failure rate on typical use is highest with', null, 'Of these methods, male condoms have the highest typical-use failure rate (about 13-18% in the first year); LAM (when its criteria are met) and the IUD fail far less often, and oral pills about 7-9%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Exclusive breast feeding in the first six months', false, 1), ('B', 'Condoms', true, 2), ('C', 'Intrauterine device', false, 3), ('D', 'Oral contraceptives', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following factors has the greatest significance in the transmission of nosocomial infections?', null, 'Contaminated hands of health staff are the most important route of hospital-acquired (nosocomial) infection; hand hygiene is the key control measure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'nursing equipment', false, 1), ('B', 'medical instruments and devices', false, 2), ('C', 'contaminated hands of the staff', true, 3), ('D', 'ambient air', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following are the contents of ORS except:', null, 'WHO ORS contains sodium chloride, potassium chloride, glucose (sugar) and trisodium citrate; calcium carbonate is not a component.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium Carbonate', true, 1), ('B', 'Sugar', false, 2), ('C', 'Potassium Chloride', false, 3), ('D', 'Sodium Chloride', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dental caries is associated with a deficiency of:', null, 'Low fluoride intake is associated with dental caries; fluoride strengthens enamel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Iron', false, 1), ('B', 'Copper', false, 2), ('C', 'Iodine', false, 3), ('D', 'Fluorine (fluoride)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. The bar graph shows the age- and sex-disaggregated data of HIV cases detected in Bhutan (1993-2013); the x axis shows age groups of males and females and the y axis the number of positive cases detected (source: NACP, Ministry of Health). You are trying to win local support for HIV/AIDS programme activities in your district, and the District Multisectoral Task Force (MSTF) is an important stakeholder. Critically analyse the data in the graph and write down five pertinent findings you would share with the MSTF members.

a) Finding 1 (1 mark)', 'a) In all 310 HIV cases were detected from 1993 to 2013: 159 females and 151 males, so women are affected as much as or more than men.', null, '[{"point": "Total 310 cases: females 159, males 151 - women are affected as much as men (feminisation of the epidemic)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bar values read from the printed labels (males 5, 4, 1, 13, 45, 61, 21, 1; females 14, 3, 9, 37, 44, 39, 10, 3). Any five valid findings earn the marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s1', 1, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2013-hiv-cases.png')
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. The bar graph shows the age- and sex-disaggregated data of HIV cases detected in Bhutan (1993-2013); the x axis shows age groups of males and females and the y axis the number of positive cases detected (source: NACP, Ministry of Health). You are trying to win local support for HIV/AIDS programme activities in your district, and the District Multisectoral Task Force (MSTF) is an important stakeholder. Critically analyse the data in the graph and write down five pertinent findings you would share with the MSTF members.

b) Finding 2 (1 mark)', 'b) The epidemic is concentrated in the most productive and reproductive age groups: 25-29 (89 cases) and 30-39 (100 cases) make up about 61% of all cases. Male cases peak at 30-39 years (61) and female cases at 25-29 (44); this threatens the workforce, families and the economy.', null, '[{"point": "Most cases are in the productive age group 25-39 years (189 of 310, about 61%): loss of workforce and of parents; men peak at 30-39 (61), women at 25-29 (44)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bar values read from the printed labels (males 5, 4, 1, 13, 45, 61, 21, 1; females 14, 3, 9, 37, 44, 39, 10, 3). Any five valid findings earn the marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s1', 2, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2013-hiv-cases.png')
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. The bar graph shows the age- and sex-disaggregated data of HIV cases detected in Bhutan (1993-2013); the x axis shows age groups of males and females and the y axis the number of positive cases detected (source: NACP, Ministry of Health). You are trying to win local support for HIV/AIDS programme activities in your district, and the District Multisectoral Task Force (MSTF) is an important stakeholder. Critically analyse the data in the graph and write down five pertinent findings you would share with the MSTF members.

c) Finding 3 (1 mark)', 'c) Young women are infected earlier than young men: at 20-24 years there are 37 female against 13 male cases, and at 15-19 years 9 against 1. This points to young women''s higher vulnerability (older partners, transactional sex, low condom use, gender inequality) and the need for youth- and women-focused prevention.', null, '[{"point": "Women are infected younger: 15-24 years, 46 females vs 14 males (20-24: 37 vs 13; 15-19: 9 vs 1) - young women need targeted prevention (older partners, low condom use, sex work, gender power)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bar values read from the printed labels (males 5, 4, 1, 13, 45, 61, 21, 1; females 14, 3, 9, 37, 44, 39, 10, 3). Any five valid findings earn the marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s1', 3, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2013-hiv-cases.png')
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. The bar graph shows the age- and sex-disaggregated data of HIV cases detected in Bhutan (1993-2013); the x axis shows age groups of males and females and the y axis the number of positive cases detected (source: NACP, Ministry of Health). You are trying to win local support for HIV/AIDS programme activities in your district, and the District Multisectoral Task Force (MSTF) is an important stakeholder. Critically analyse the data in the graph and write down five pertinent findings you would share with the MSTF members.

d) Finding 4 (1 mark)', 'd) Nineteen children under five (14 girls, 5 boys) and seven children aged 5-14 are infected, mostly through mother-to-child transmission: universal antenatal HIV testing, prevention of parent-to-child transmission and early infant diagnosis must be strengthened.', null, '[{"point": "19 children under 5 (5 boys, 14 girls) and 7 aged 5-14 - mother-to-child transmission is still happening: antenatal HIV testing and PPTCT are needed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bar values read from the printed labels (males 5, 4, 1, 13, 45, 61, 21, 1; females 14, 3, 9, 37, 44, 39, 10, 3). Any five valid findings earn the marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s1', 4, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2013-hiv-cases.png')
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. The bar graph shows the age- and sex-disaggregated data of HIV cases detected in Bhutan (1993-2013); the x axis shows age groups of males and females and the y axis the number of positive cases detected (source: NACP, Ministry of Health). You are trying to win local support for HIV/AIDS programme activities in your district, and the District Multisectoral Task Force (MSTF) is an important stakeholder. Critically analyse the data in the graph and write down five pertinent findings you would share with the MSTF members.

e) Finding 5 (1 mark)', 'e) Among older adults, men outnumber women (40-49: 21 vs 10), and there are few cases over 50. The reported numbers are only the detected cases; many more people are likely undiagnosed, so the MSTF should support wider testing (VCT), condom promotion, awareness, reduction of stigma and multisectoral action (education, police, business, religious bodies, local government).', null, '[{"point": "Any other valid finding: men 40-49 more than women (21 vs 10); few cases at 50+; cumulative numbers are low but rising and many more are undetected (iceberg) - more testing, condoms, multisectoral action needed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bar values read from the printed labels (males 5, 4, 1, 13, 45, 61, 21, 1; females 14, 3, 9, 37, 44, 39, 10, 3). Any five valid findings earn the marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s1', 5, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2013-hiv-cases.png')
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. You are the District Health Officer of Thimphu Dzongkhag and visit Talakha Goenpa to supervise the monthly outreach for the monks. You measure the diastolic blood pressure (mmHg) of 9 older monks: 83, 90, 80, 105, 80, 85, 80, 74, 88.

a) Calculate (i) the mean, (ii) the median and (iii) the mode. (3 marks)', 'a) (i) Mean = sum / n = (83 + 90 + 80 + 105 + 80 + 85 + 80 + 74 + 88) / 9 = 765 / 9 = 85 mmHg.
(ii) Median: arrange in order - 74, 80, 80, 80, 83, 85, 88, 90, 105. With n = 9 the median is the (9 + 1)/2 = 5th value = 83 mmHg.
(iii) Mode: the most frequent value is 80 mmHg (three times).', null, '[{"point": "Mean = 765 / 9 = 85 mmHg (1); median: ordered 74, 80, 80, 80, 83, 85, 88, 90, 105 - the 5th value = 83 mmHg (1); mode = 80 mmHg (occurs 3 times) (1)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s2', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. You are the District Health Officer of Thimphu Dzongkhag and visit Talakha Goenpa to supervise the monthly outreach for the monks. You measure the diastolic blood pressure (mmHg) of 9 older monks: 83, 90, 80, 105, 80, 85, 80, 74, 88.

b) Calculate the percentage of monks who are hypertensive and require treatment. (1 mark)', 'b) A diastolic pressure of 90 mmHg or more is taken as hypertension needing treatment (JNC/WHO cut-off). Two monks (90 and 105 mmHg) qualify: 2 / 9 x 100 = 22.2%. (If only values above 90 are counted, 1 / 9 = 11.1%.) They should be confirmed with repeat readings and referred.', null, '[{"point": "Diastolic 90 mmHg or more = hypertension: 90 and 105, so 2 / 9 = 22.2% (accept 1/9 = 11.1% if ''above 90'' is used and explained)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s2', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. You are the District Health Officer of Thimphu Dzongkhag and visit Talakha Goenpa to supervise the monthly outreach for the monks. You measure the diastolic blood pressure (mmHg) of 9 older monks: 83, 90, 80, 105, 80, 85, 80, 74, 88.

c) Of the above three measures, which is the most commonly used? (1 mark)', 'c) The mean is the most commonly used measure, because it uses every value and is the basis of further statistics; the median is preferred for skewed data.', null, '[{"point": "The mean (arithmetic average) is the most commonly used measure of central tendency", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s2', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. The National HIV/AIDS Control Programme has decided to expand Voluntary Counselling and Testing (VCT) services to all Basic Health Units in your dzongkhag. You must estimate the logistics and supplies needed, starting from the size of the population that will use VCT, without a local survey.

a) Name two sources of data you will use to identify the size of your target population. (2 marks)', 'a) Existing data sources: (1) the Population and Housing Census and National Statistics Bureau population projections/ Dzongkhag statistical yearbook, giving the number of people by age and sex in each gewog; (2) health information system data - BHU and hospital registers, the Annual Health Bulletin, antenatal care and STI clinic numbers, previous VCT/ HIV testing data and village health worker household records. National HIV programme surveillance and behavioural survey reports, and school, monastery and workplace records of the main target groups, may also be used.', null, '[{"point": "Any two: Population and Housing Census of Bhutan (2005)/ NSB population projections and Dzongkhag statistics; BHU/ hospital records and HMIS (annual health bulletin, VCT/ANC testing data, STI cases); village/ gewog household registers (village health worker records); NACP surveillance and behavioural survey data; school and monastery enrolment records", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s3', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. The National HIV/AIDS Control Programme has decided to expand Voluntary Counselling and Testing (VCT) services to all Basic Health Units in your dzongkhag. You must estimate the logistics and supplies needed, starting from the size of the population that will use VCT, without a local survey.

b) You need more information to make the VCT service acceptable and accessible and decide to conduct audience research. Name three methods you may use. (3 marks)', 'b) Audience research methods: (1) focus group discussions with young people, women, drivers, monks etc. to learn their views on HIV testing and barriers; (2) in-depth or key-informant interviews with community leaders, teachers, health workers and people living with HIV; (3) a short structured questionnaire or exit interviews with BHU clients; observation and participatory community meetings can also be used.', null, '[{"point": "Any three: focus group discussions; in-depth (key informant) interviews; short questionnaire/ exit interviews with clients; observation; community meetings/ participatory methods (mapping); review of existing reports", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s3', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Match each statement with the correct term. Terms: A. Sensitivity; B. Specificity; C. Predictive value; D. Validity; E. Relative risk.

a) Indicates that the method or test in fact measures the targeted parameter. (1 mark)', 'a) D - Validity: the extent to which a test measures what it is intended to measure.', null, '[{"point": "D - Validity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s4', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Match each statement with the correct term. Terms: A. Sensitivity; B. Specificity; C. Predictive value; D. Validity; E. Relative risk.

b) Has a negative value in healthy individuals. (1 mark)', 'b) B - Specificity: the proportion of healthy (disease-free) people who test negative.', null, '[{"point": "B - Specificity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s4', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Match each statement with the correct term. Terms: A. Sensitivity; B. Specificity; C. Predictive value; D. Validity; E. Relative risk.

c) Has a positive value in ill individuals. (1 mark)', 'c) A - Sensitivity: the proportion of ill people who test positive.', null, '[{"point": "A - Sensitivity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s4', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Match each statement with the correct term. Terms: A. Sensitivity; B. Specificity; C. Predictive value; D. Validity; E. Relative risk.

d) Indicates the risk of developing the disease if the individual is exposed to certain risk factors. (1 mark)', 'd) E - Relative risk: the risk of disease in the exposed divided by the risk in the unexposed; it shows how much an exposure raises the risk.', null, '[{"point": "E - Relative risk", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s4', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Match each statement with the correct term. Terms: A. Sensitivity; B. Specificity; C. Predictive value; D. Validity; E. Relative risk.

e) Indicates the proportion of patients among the cases shown positive by the method. (1 mark)', 'e) C - Predictive value: the positive predictive value is the proportion of people with a positive test who truly have the disease.', null, '[{"point": "C - Predictive value (positive predictive value)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-s4', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

A. You want to pass important messages on cervical cancer to this audience through your presentation. Write down 10 key messages in bullet points. (Base your answer on your experience in the districts and think about the key factors related to late detection of cervical cancer.) (10 marks)', 'Key messages:
- Cervical cancer is the most common cancer among women in Bhutan, and it kills women who could have been saved.
- It is caused by long-lasting infection with human papillomavirus (HPV), which spreads through sexual contact; almost every sexually active woman can be exposed.
- It develops slowly over 10-15 years through pre-cancer changes that can be found and treated before cancer develops.
- Every woman in the screening age group should be screened regularly (Pap smear, VIA or HPV test) even if she feels well; it is free at hospitals and BHUs.
- In the early stage there are no symptoms - waiting for symptoms means late detection. Most women in Bhutan are diagnosed late because of shyness, fear of the test or the result, lack of symptoms, distance and costs of travel, and not collecting results.
- See a health worker at once for bleeding after intercourse, between periods or after menopause, a foul-smelling discharge, or pelvic or back pain.
- The examination is quick and private, and a female health worker can do it; there is nothing to be ashamed of.
- Collect your results and complete any follow-up and treatment; pre-cancer is treated simply and cancer found early can be cured.
- Protect your daughters (and sons) with the HPV vaccine given in school; reduce risk by delaying first sex, limiting partners, using condoms and not smoking.
- Share these messages with other women in the village - one woman screened can save a family.', null, '[{"point": "Any ten messages, 1 mark each: cervical cancer is the commonest cancer in Bhutanese women; caused by long-term HPV infection (sexually transmitted); it is preventable and curable if found early; get screened regularly (Pap smear/ VIA/ HPV test) even without symptoms; screening is free at health centres; report warning signs early (bleeding after sex, between periods or after menopause, foul discharge, pain); do not be shy or afraid - female health workers and privacy are available; have daughters (and sons) vaccinated against HPV; delay sexual debut, limit partners, use condoms; do not smoke; collect and act on results, complete referral and treatment; tell other women; late detection is due to shyness, fear, no symptoms early, distance, low awareness, not collecting results", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

B. Several members of the group have teenage daughters and want more information on the recently introduced vaccine their daughters are receiving in school.
(i) Which vaccine are they talking about? In which year was it integrated into the routine immunisation schedule of Bhutan? Why? (5 marks)', '(i) It is the human papillomavirus (HPV) vaccine - the quadrivalent vaccine (Gardasil) protecting against HPV types 6, 11, 16 and 18. Bhutan introduced it into its national immunisation programme in 2010, vaccinating 12-year-old school girls with a catch-up campaign for older girls (13-18 years), and became the first low- or middle-income country to do so. Reason: cervical cancer was (and is) the most common cancer among Bhutanese women, most cases were detected late, screening coverage with Pap smears was low, and the vaccine given before sexual debut prevents infection with the HPV types that cause about 70% of cervical cancer; a donation partnership made a national programme possible.', null, '[{"point": "Human papillomavirus (HPV) vaccine (quadrivalent, Gardasil)", "marks": 1.5}, {"point": "Introduced in 2010 (girls aged 12, with a catch-up campaign for girls up to 18) - Bhutan was the first low/middle-income country with a national HPV programme", "marks": 1.5}, {"point": "Why: cervical cancer is the commonest cancer and a leading cause of cancer death in Bhutanese women; screening coverage was low and cases presented late; the vaccine prevents infection with HPV 16/18 (about 70% of cervical cancers); donated vaccine (partnership) made it affordable", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

B. Several members of the group have teenage daughters and want more information on the recently introduced vaccine their daughters are receiving in school.
(ii) The vaccine protects girls against four main types of the virus. Name the four types and say which type protects against which disease. How many doses would you recommend for full protection? (5 marks)', '(ii) The quadrivalent vaccine covers HPV types 6, 11, 16 and 18. Types 16 and 18 are high-risk types that cause about 70% of cervical cancers (and some vulval, vaginal, anal, penile and throat cancers). Types 6 and 11 are low-risk types that cause about 90% of genital warts and recurrent respiratory papillomatosis. Doses: when it was introduced in 2010 the schedule was 3 doses (0, 2 and 6 months); from 2016 Bhutan followed WHO in giving 2 doses at least 6 months apart to girls aged 9-14. Since 2022 WHO also accepts a single dose for 9-20-year-olds, so the current national schedule should be followed.', null, '[{"point": "HPV 16 and 18 - cervical cancer (about 70%) and other anogenital and throat cancers", "marks": 2}, {"point": "HPV 6 and 11 - genital warts (about 90%) and recurrent respiratory papillomatosis", "marks": 2}, {"point": "Doses: 3 doses at 0, 2 and 6 months when introduced in 2010; 2 doses 6-12 months apart for girls aged 9-14 (Bhutan from 2016); WHO since 2022 accepts 1 or 2 doses - follow the current national schedule", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

B. Several members of the group have teenage daughters and want more information on the recently introduced vaccine their daughters are receiving in school.
(iii) Provide information on the vaccine (dose, route and vaccination schedule) so that mothers can make sure their daughters complete the doses. Enter the information in columns: vaccine, dose, route, schedule. (5 marks)', 'Vaccine | Dose | Route | Schedule
HPV vaccine (quadrivalent, types 6/11/16/18) | 0.5 mL per dose | Intramuscular injection in the deltoid muscle of the upper arm | Given in school to girls of about 12 years: dose 1, then dose 2 six to twelve months later (2-dose schedule for 9-14 years). Girls who start at 15 or more, or who are immunocompromised, need 3 doses (0, 1-2 and 6 months). In 2010 the schedule was 3 doses (0, 2, 6 months).
Mothers should keep the vaccination card and make sure the second dose is not missed.', null, '[{"point": "Vaccine: HPV (quadrivalent) vaccine", "marks": 1}, {"point": "Dose: 0.5 mL", "marks": 1}, {"point": "Route: intramuscular, deltoid (upper arm)", "marks": 1.5}, {"point": "Schedule: girls about 12 years (class 6) in school; 2 doses 6 (to 12) months apart (3 doses at 0, 2, 6 months in 2010, or for those 15 years and older or immunocompromised); follow the current national schedule", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

C. The women''s group wants information on cervical cancer.
(i) Mention five risk factors of cervical cancer. (5 marks)', 'Risk factors: (1) persistent infection with high-risk HPV types (especially 16 and 18) - the necessary cause; (2) early start of sexual activity and early marriage; (3) multiple sexual partners, or a husband with multiple partners; (4) high parity and early first pregnancy; (5) smoking tobacco; also long-term use of oral contraceptive pills (more than 5 years), HIV infection or other immunosuppression, other sexually transmitted infections, never having been screened, and poverty with poor access to services.', null, '[{"point": "Any five, 1 mark each: persistent high-risk HPV infection (16, 18); early sexual debut; multiple sexual partners (or partner with many partners); many pregnancies/ early first pregnancy; long-term oral contraceptive use (over 5 years); smoking; HIV infection/ immunosuppression; other STIs (chlamydia, herpes); never or rarely screened; low socio-economic status; poor genital hygiene", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

C. The women''s group wants information on cervical cancer.
(ii) Tell them about the strategies to prevent cervical cancer, i.e. primary prevention strategies. (5 marks)', 'Primary prevention stops HPV infection or cancer developing in the first place: (1) HPV vaccination of girls aged 9-14 (and boys) before they become sexually active - the most effective measure; (2) health education and comprehensive sexuality education: delaying sexual debut, having fewer sexual partners, faithful relationships and correct, consistent condom use; (3) prevention and treatment of other STIs and HIV, and male circumcision which lowers HPV transmission; (4) avoiding tobacco smoking; (5) community and school awareness programmes. (Screening and treatment of pre-cancer is secondary prevention and should still be promoted.)', null, '[{"point": "HPV vaccination of girls (and boys) aged 9-14 before sexual debut", "marks": 2}, {"point": "Health education and sexual health: delay first sex, fewer partners, condom use, male circumcision, treat STIs", "marks": 2}, {"point": "Avoid tobacco; healthy lifestyle; community awareness and school health programmes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 6, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

C. The women''s group wants information on cervical cancer.
(iii) Tell them about the signs and symptoms of cervical cancer. (5 marks)', 'Early cervical cancer and pre-cancer usually cause no symptoms, which is why regular screening is needed. Symptoms include: abnormal vaginal bleeding - after intercourse, between periods, after menopause, or heavier and longer periods; an unusual watery, blood-stained or foul-smelling vaginal discharge; pain or discomfort during intercourse. In advanced disease: pain in the pelvis, lower back or legs, swelling of one leg, loss of appetite and weight, tiredness from anaemia, difficulty or pain in passing urine or stools, leakage of urine or stool from the vagina (fistula) and kidney failure.', null, '[{"point": "Early stage: often no symptoms - why screening matters", "marks": 1}, {"point": "Abnormal vaginal bleeding: after intercourse (post-coital), between periods, after menopause, heavier or longer periods", "marks": 2}, {"point": "Foul-smelling, watery or blood-stained vaginal discharge; pain during intercourse", "marks": 1}, {"point": "Advanced: pelvic/ back/ leg pain, leg swelling, weight loss, tiredness (anaemia), urinary or bowel problems (fistula), kidney failure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 7, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

D. Some women are confused and ask: "We are told that our daughters are being vaccinated in schools to protect them from cervical cancer. Do they still need Pap smear screening in the future, i.e. after the age of 20 years?" Give an explanation. (5 marks)', 'Yes. The vaccine greatly reduces the risk but does not remove it, so vaccinated girls will still need screening when they reach the screening age. Reasons: (1) the quadrivalent vaccine protects against HPV 16 and 18, which cause about 70% of cervical cancers - other high-risk types (31, 33, 45, 52, 58 and others) cause the rest; (2) the vaccine prevents new infection but does not treat an infection already present, so a girl infected before vaccination is not protected; (3) protection depends on receiving the full doses. Therefore every woman, vaccinated or not, should be screened at the ages set by the national programme (in Bhutan Pap smear/ VIA screening was offered to women about 25-65 years; the programme now also uses HPV testing) and should see a health worker promptly for any warning signs.', null, '[{"point": "Yes, they still need screening", "marks": 1}, {"point": "The vaccine protects against HPV 16/18 (about 70% of cervical cancers), not all high-risk types (31, 33, 45 etc.)", "marks": 1.5}, {"point": "It does not treat an infection acquired before vaccination; protection depends on completing doses; duration being studied", "marks": 1.5}, {"point": "So vaccinated women should still be screened when they reach the screening age (national guideline, e.g. Pap/ VIA or HPV test from about 25-30 to 65 years) and see a health worker for symptoms", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 8, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Cervical cancer talk to a women''s group
You are invited to a local women''s group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session.

E. Since HPV is transmitted through the sexual route, several women ask you about vaccinating boys and men. What would be your best answer? (5 marks)', 'HPV infects men too. It causes genital warts and cancers of the anus, penis and throat in men, and men pass the virus to their partners. The vaccine is safe and effective in boys, so vaccinating boys protects them directly and also reduces the spread of HPV to girls and women (herd protection), which speeds up the elimination of cervical cancer. In 2013, when vaccine supply and money were limited, the priority was to vaccinate girls, who carry the greatest burden; Bhutan has since extended HPV vaccination to boys (a gender-neutral programme, from about 2020-2021). Meanwhile men can protect their partners by delaying sex, having fewer partners and using condoms.', null, '[{"point": "HPV also causes disease in men: genital warts, anal, penile and throat (oropharyngeal) cancers; men transmit HPV to women", "marks": 2}, {"point": "Vaccinating boys gives direct protection and adds herd protection for women; vaccine is safe and effective in males", "marks": 1.5}, {"point": "Bhutan extended HPV vaccination to boys (gender-neutral programme, about 2020-2021); girls remain the priority when supply is limited; condoms and fewer partners also help", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case1', 9, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

a) Which group of symptoms would you use to decide whether a patient is a ''case''? (3 marks)', 'Use the symptoms present in almost all ill monks: malaise (90), myalgia (87), fever (83), chills (83) and headache (83). Case definition: any monk or resident of the sheydra in Pataley with onset of fever and at least two of malaise, muscle aches, chills or headache in the period from two weeks before the visit (with the date of the first case) onwards.', null, '[{"point": "The most common symptoms (present in over 90% of the 91 ill): malaise, myalgia, fever, chills and headache", "marks": 2}, {"point": "Write as a case definition with person, place and time: a monk (or resident) of the sheydra with fever plus at least two of malaise, myalgia, chills or headache since [date] onwards", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

b) Why would you not want to include a symptom such as ''sore throat'' in your definition? (1 marks)', 'Only 28 of the 91 ill monks (about 31%) had a sore throat, so it is not characteristic of this illness; requiring it would miss most cases, and as an alternative it would pull in people with ordinary colds and sore throats, making the case definition less accurate.', null, '[{"point": "Only 28 of 91 (31%) had sore throat - it is not specific or common to the outbreak; including it would miss most cases and include other common illnesses (lower sensitivity/ specificity)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

c) What is the attack rate among the monks at the time of your arrival on Saturday? (Show your working.) (2 marks)', 'Attack rate = number of new cases during the outbreak / population at risk x 100 = 91 / 120 x 100 = 75.8%.', null, '[{"point": "Attack rate = cases / population at risk x 100 = 91 / 120 x 100", "marks": 1}, {"point": "= 75.8% (about 76%)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

d) What information do you need in order to develop a hypothesis? (5 marks)', 'To form a hypothesis I need: (1) time - date of onset for each case to draw an epidemic curve, identify the first cases and estimate the incubation period and type of spread (point source or person to person); (2) place - where cases sleep, eat, study and pray, the water supply, kitchen and toilets, and any spread to the community (spot map); (3) person - age, sex and class of the monks, travel history (who went to Bodh Gaya and when), contact with the returnees, visitors, vaccination status; (4) clinical picture - full symptoms, duration, severity, signs such as rash, jaundice or bleeding, and any laboratory results; (5) possible exposures - shared food and water, ceremonies or gatherings, mosquitoes or other vectors, animals. Interviews with the ill and well monks, the senior monks and the HA, and knowledge of diseases common in Bihar and in Tsirang, complete the picture.', null, '[{"point": "Time: dates of onset of each case - epidemic curve, incubation period, first (index) cases", "marks": 1}, {"point": "Place: where cases live, sleep, eat and study in the sheydra (dormitory, classes), water and food sources, links with community", "marks": 1}, {"point": "Person: age, sex, seniority, travel history (Bodh Gaya returnees), contacts, vaccination status, underlying illness", "marks": 1}, {"point": "Clinical details and lab results: symptoms, duration, severity, signs (rash, jaundice), test results", "marks": 1}, {"point": "Exposures: common food/ water, gatherings, animals, mosquitoes/ vectors, illness in visitors; interviews with cases, monks and HA; local disease patterns and literature", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

e) Considering the geographic location and travel history, which five infectious diseases do you suspect the monks might have, and why? (This is your differential diagnosis.) (5 marks)', 'Differential diagnosis: (1) Influenza (seasonal or pandemic H1N1): sudden fever, chills, headache, myalgia, malaise and cough, spreading rapidly from person to person in a crowded sheydra after travellers returned from a large pilgrimage gathering. (2) Dengue fever: fever, headache, muscle and joint pain; dengue is common in Bihar and in the southern foothills of Bhutan where Aedes mosquitoes live. (3) Malaria: fever with chills and headache; Bihar and southern Bhutan are malaria areas. (4) Chikungunya: fever, muscle and joint pain, Aedes-borne, with large outbreaks in India. (5) Typhoid (enteric) fever: fever, headache, abdominal pain and nausea, linked with food and water. Other possibilities: Japanese encephalitis (confusion, bizarre dreams), scrub typhus and leptospirosis.', null, '[{"point": "Influenza (seasonal or pandemic H1N1) - fever, chills, myalgia, headache, cough, high attack rate in a crowded closed community, rapid person-to-person spread", "marks": 1}, {"point": "Dengue fever - fever, headache, severe myalgia/ joint pain; endemic in Bihar and southern Bhutan (Tsirang foothills), Aedes mosquitoes", "marks": 1}, {"point": "Malaria - fever with chills, headache; Bihar and southern Bhutan are malarious; travel history", "marks": 1}, {"point": "Chikungunya - fever with joint pain, myalgia; Aedes; outbreaks in India", "marks": 1}, {"point": "Others (any): typhoid fever, leptospirosis, scrub typhus, Japanese encephalitis (confusion), measles, COVID-like viral respiratory infection - with reason", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

f) Do you think this is an outbreak? Define an outbreak. (3 marks)', 'Yes. Ninety-one of 120 monks became ill within about two weeks - an attack rate of 76% - which is far more than is normally expected in the sheydra, while community cases stayed at last year''s level, showing clustering in one group. An outbreak is the occurrence of more cases of a disease than normally expected in a particular community, geographic area or season; it is a localised epidemic, and for some diseases (e.g. cholera, polio) even a single case or two linked cases count.', null, '[{"point": "Yes: 91 of 120 monks ill in 2 weeks (attack rate 76%) is far above the expected number of cases in the sheydra (cases in the community were at the usual level)", "marks": 1.5}, {"point": "Definition: the occurrence of cases of a disease in excess of what is normally expected in a defined community, place or season (often a localised epidemic; two or more linked cases)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 6, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

g) Which types of samples would you take to try to identify the organism responsible for the outbreak? (3 marks)', 'From 5-10 recently ill, untreated monks: (1) nasopharyngeal and throat swabs in viral transport medium, kept cold, for influenza and other respiratory viruses (PCR at the Royal Centre for Disease Control); (2) blood - thick and thin smears or RDT for malaria, serum for dengue NS1/ IgM and chikungunya IgM, blood culture for typhoid, and paired acute and convalescent sera for antibody tests; (3) where indicated, stool and urine, CSF from monks with confusion, and water samples from the sheydra supply.', null, '[{"point": "Nasopharyngeal and throat swabs (in viral transport medium) from ill monks within 3-5 days of onset - influenza/ respiratory viruses", "marks": 1}, {"point": "Blood: for malaria smear/ RDT, dengue NS1/ IgM, culture (typhoid), serology (paired acute and convalescent sera), full blood count", "marks": 1}, {"point": "Others as indicated: stool, urine, CSF in confused patients; water and food samples; collect from early, untreated cases and keep cold chain", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 7, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

h) Which tests do you think need to be done? (2 marks)', 'Rapid influenza test and RT-PCR for influenza A/B with subtyping (e.g. H1N1, H3N2) on the swabs; malaria rapid diagnostic test and blood smear; dengue NS1 antigen and IgM ELISA and chikungunya IgM; complete blood count (low platelets suggest dengue; white cell count); blood culture (and Widal) for typhoid; scrub typhus IgM; and bacteriological testing of drinking water if a water-borne cause is suspected.', null, '[{"point": "RT-PCR (or rapid test) for influenza A/B and subtype on swabs; malaria RDT/ smear; dengue NS1/ IgM ELISA, chikungunya IgM", "marks": 1}, {"point": "Complete blood count (platelets, white cells), blood culture/ Widal for typhoid; water quality tests if indicated", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 8, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

i) What is your likeliest diagnosis in this case? Give a reason. (2 marks)', 'Influenza (influenza-like illness, such as seasonal or pandemic H1N1 influenza). Reasons: the symptoms (sudden fever, chills, malaise, myalgia, headache, with cough in more than half) match influenza; the attack rate was very high (76%) in a crowded residential community where monks sleep, eat and pray together; the first cases were monks returning from a large gathering at Bodh Gaya, and the illness then spread person to person within two weeks; most recovered without treatment and nobody died; a mosquito-borne disease would also have affected the surrounding community. Laboratory confirmation is needed.', null, '[{"point": "Influenza (influenza-like illness, e.g. pandemic H1N1/ seasonal influenza)", "marks": 1}, {"point": "Reason: sudden fever, chills, malaise, myalgia, headache with cough; very high attack rate in a crowded, closed community; person-to-person spread starting with travellers from a mass gathering in India; short self-limiting illness, no deaths; little spread by vector (community not affected)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 9, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

j) The disease is clearly infectious. What everyday precautions can the monks take to protect their own health and that of their communities? (5 marks)', '1. Wash hands often with soap and water, especially after coughing or sneezing and before eating. 2. Cover the mouth and nose with a tissue or the elbow when coughing or sneezing, wear a mask when ill, and do not spit. 3. Ill monks should rest in a separate, well-ventilated room, not attend prayers, classes or community events and not travel until at least 24 hours after the fever ends; limit visitors. 4. Keep dormitories, classrooms and prayer halls well ventilated and less crowded, clean shared surfaces, and do not share cups, plates or bedding. 5. Drink plenty of fluids, eat well, report early to the BHU if breathless, very weak or confused, and get the seasonal influenza vaccine when offered; if a mosquito-borne disease is found, sleep under insecticide-treated nets and clear mosquito breeding sites.', null, '[{"point": "Hand hygiene: frequent hand washing with soap and water (or alcohol rub)", "marks": 1}, {"point": "Respiratory etiquette: cover coughs and sneezes (tissue/ elbow), masks for the ill, no spitting", "marks": 1}, {"point": "Isolate ill monks (separate room), rest at home, avoid gatherings/ visitors and travel while ill; stay away until 24 hours without fever", "marks": 1}, {"point": "Ventilation of dormitories and classrooms, less crowding, clean shared surfaces and utensils, do not share cups", "marks": 1}, {"point": "Seek care early for danger signs; good nutrition and fluids; influenza vaccination for high-risk people; mosquito protection if vector-borne (nets, repellents)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 10, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

k) In investigating an outbreak speed is essential, but getting the right answer is essential too, so epidemiologists approach investigations systematically. Write down ten steps you will follow after you are informed about an outbreak. (10 marks)', '1. Prepare for field work: form the team, collect supplies and sample kits, inform supervisors and contacts. 2. Establish the existence of an outbreak by comparing the observed number of cases with the expected number (past records). 3. Verify the diagnosis: review clinical findings, examine patients and confirm with laboratory tests. 4. Construct a working case definition (clinical criteria with time, place and person). 5. Find cases systematically (registers, active search, health workers) and record them in a line list. 6. Perform descriptive epidemiology: epidemic curve (time), spot map (place) and characteristics of cases (person), and calculate attack rates. 7. Develop hypotheses about the source, mode of transmission and exposures. 8. Evaluate the hypotheses with analytical studies (cohort or case-control) and, if needed, refine them with further environmental and laboratory studies. 9. Implement control and prevention measures - as early as possible, even before the investigation is complete. 10. Communicate findings - a written report and feedback to the community, health authorities and media - and maintain surveillance to see that the measures work and detect new cases.', null, '[{"point": "1 Prepare for field work (team, supplies, permission, contacts); 2 establish the existence of an outbreak (compare with expected numbers)", "marks": 2}, {"point": "3 Verify the diagnosis (clinical review, lab); 4 construct a working case definition", "marks": 2}, {"point": "5 Find cases systematically and record information (line list); 6 perform descriptive epidemiology (time, place, person; epidemic curve)", "marks": 2}, {"point": "7 Develop hypotheses; 8 evaluate hypotheses (analytical study: cohort/ case-control); refine and do more studies (environmental, lab)", "marks": 2}, {"point": "9 Implement control and prevention measures (as early as possible); 10 communicate findings (report) and maintain surveillance", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 11, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

l) Prepare a media report. (5 marks)', 'PRESS RELEASE - Dzongkhag Health Sector, Tsirang (date)
Outbreak of fever among monks at Pataley sheydra under investigation
The Dzongkhag health team is investigating an outbreak of acute fever at the sheydra near Pataley BHU, Tsirang. Over the past two weeks 91 of the 120 monks have had fever, body aches, headache and chills, some with cough. Most have recovered without treatment, 40 are still ill and are being cared for at the sheydra; no one has needed admission and there have been no deaths. Cases in the surrounding community remain at the usual level.
A team of a doctor, laboratory technician and the District Health Officer visited the sheydra on Saturday, examined the patients and sent samples to the Royal Centre for Disease Control to find the cause; influenza is suspected. The ill monks have been separated from the others and the sheydra is being advised on hygiene.
The public is advised not to panic. Please wash hands often with soap, cover coughs and sneezes, keep sick family members at home and visit the nearest health centre early if you have fever with difficulty breathing or are very weak. Further information will be released when test results are available. Contact: District Health Officer, Tsirang (phone).', null, '[{"point": "Clear headline and who/ what/ where/ when: illness among monks of the sheydra in Pataley, Tsirang; 91 of 120 ill, no deaths", "marks": 1.5}, {"point": "What is being done: investigation team, samples sent, sick monks isolated and cared for, situation under control", "marks": 1.5}, {"point": "Advice to the public: hygiene, cover coughs, seek care early, no need for panic; contact for information", "marks": 1.5}, {"point": "Factual, simple, no names of patients, issued by the responsible authority with date", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 12, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2.

m) With whom else will you share the above information? Why? (4 marks)', '1. The Ministry of Health - Royal Centre for Disease Control and the Communicable Disease Division - through the national early warning and surveillance system, because outbreaks must be notified, they provide laboratory confirmation and support, and other areas may be affected. 2. The Dzongkhag administration (Dzongdag), gewog administration and local leaders, for resources, coordination and community support. 3. The sheydra authorities and the monastic body (Zhung Dratshang/ Dratshang Lhentshog), so that control measures are applied in this and other monastic schools and travel of monks is managed. 4. The district hospital and neighbouring BHUs and dzongkhags, for case finding and preparedness; the community, schools and media, to prevent panic and rumours; and Tobgay the HA, with feedback and training on routine reporting.', null, '[{"point": "Ministry of Health / Royal Centre for Disease Control (surveillance, NEWARS reporting, lab support, national response, notifiable disease) and Department of Public Health", "marks": 1}, {"point": "Dzongkhag administration (Dzongdag), gewog and local leaders - resources and community mobilisation; hospital and nearby BHUs - case finding, preparedness", "marks": 1}, {"point": "Sheydra/ monastic body (Zhung Dratshang, Dratshang Lhentshog) and lam - cooperation, control measures in monastic institutions; schools", "marks": 1}, {"point": "Community and media - awareness, prevent rumours; HA Tobgay - feedback and training on reporting; neighbouring dzongkhags if travel-related", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2013-case2', 13, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q13' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A community diagnosis is best described as', null, 'Community diagnosis uses health and other data to identify the main health problems and needs of a community and their causes, so that a community health programme can be planned.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A list of the diseases notified by the district hospital', false, 1), ('B', 'The clinical diagnosis made at the community''s health centre', false, 2), ('C', 'Identifying the health problems and needs of a community and the factors that cause them, using data on the community', true, 3), ('D', 'Diagnosing illness in each household member during a home visit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Subclinical infections, carriers and undiagnosed cases that health services do not see make up', null, 'In the iceberg concept the clinical cases seen by health services are the visible tip; subclinical, carrier and undiagnosed cases form the larger hidden (submerged) part.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The herd immunity threshold', false, 1), ('B', 'The submerged part of the ''iceberg'' of disease', true, 2), ('C', 'The tip of the iceberg', false, 3), ('D', 'The case-fatality rate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'BCG vaccine given at birth mainly protects young children against', null, 'BCG protects young children well against severe disseminated TB (TB meningitis, miliary TB); its protection against adult pulmonary TB varies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Measles', false, 1), ('B', 'Severe forms of tuberculosis such as TB meningitis and miliary TB', true, 2), ('C', 'Leprosy only', false, 3), ('D', 'Adult pulmonary tuberculosis in all cases', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''open vial'' policy of WHO allows an opened multi-dose vial of which of the following vaccines to be used in later sessions (up to 28 days) if storage conditions are met?', null, 'The open vial policy applies to liquid vaccines with preservative (e.g. pentavalent, OPV, TT/Td, hepatitis B); reconstituted vaccines such as BCG and MR must be discarded within 6 hours or at the end of the session.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pentavalent (DTP-HepB-Hib) liquid vaccine', true, 1), ('B', 'Measles-rubella (reconstituted)', false, 2), ('C', 'Yellow fever (reconstituted)', false, 3), ('D', 'BCG', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After a needle-stick injury with blood from a person living with HIV, post-exposure prophylaxis (PEP) should be started', null, 'WHO advises starting HIV PEP as soon as possible, ideally within hours and no later than 72 hours after exposure, and continuing it for 28 days.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'As soon as possible, and not later than 72 hours after the exposure', true, 1), ('B', 'Only after the health worker''s own HIV test turns positive', false, 2), ('C', 'Within 7 to 14 days', false, 3), ('D', 'Within one month', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gravida refers to', null, 'Gravidity counts all pregnancies (including the current one, miscarriages and abortions); parity counts births beyond the age of viability.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The number of births after 28 weeks', false, 1), ('B', 'The number of live children a woman has', false, 2), ('C', 'The total number of pregnancies a woman has had, whatever their outcome', true, 3), ('D', 'The number of caesarean sections', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
