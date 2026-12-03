-- ME Paper III (Technical, Public Health): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'public-health', 'Public Health' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'public-health') is null then raise exception 'unknown specialisation public-health'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There is an outbreak of cholera in a village with population of two thousand (2000). Twenty (20) people got infected of which five (5) succumbed to the infection. The case fatality rate is', null, 'Case fatality rate = deaths / cases x 100 = 5 / 20 x 100 = 25%. The village population (2000) is not used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25%', true, 1), ('B', '0.25%', false, 2), ('C', '5%', false, 3), ('D', '1%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Descriptive epidemiology is the study in relation to', null, 'Descriptive epidemiology describes the occurrence of disease by time, place and person.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Place', false, 2), ('C', 'Time', false, 3), ('D', 'Person', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Random sampling or probability sampling includes all the following techniques except', null, 'Purposive (judgement) sampling is a non-probability method; simple random, stratified and cluster sampling are probability methods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Simple random sampling', false, 1), ('B', 'Purposive sampling', true, 2), ('C', 'Stratified random sampling', false, 3), ('D', 'Cluster sampling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The statistical approach which helps the investigator to decide whether the outcome of the study is a result of factors planned within design of the study or determined by chance is called', null, 'Inferential statistics (tests of significance) decide whether a result is due to the study factors or to chance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Standard deviation', false, 1), ('B', 'Inferential statistics', true, 2), ('C', 'Normal distribution', false, 3), ('D', 'Descriptive statistics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is true about research hypothesis?', null, 'A research hypothesis states the expected relationship between variables; the null hypothesis states no relationship, and it need not be directional.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'States a negative relationship between the variables', false, 1), ('B', 'Research hypothesis should always be directional', false, 2), ('C', 'Statement about the expected relationship of the variables', true, 3), ('D', 'States there is no relationship between the variables', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not part of public health?', null, 'Outpatient therapy is individual clinical care; workplace inspections, vaccination clinics and water fluoridation are population (public health) measures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Outpatient therapy services', true, 1), ('B', 'Fluoridation of drinking water', false, 2), ('C', 'Vaccination clinics', false, 3), ('D', 'Workplace safety inspections', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A disease is called ''endemic'' when it', null, 'Endemic = constant presence of a disease at a usual (often low) level in a given geographic area; more than expected is an epidemic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Occurs in a frequency more than expected in a specified geographical area', false, 1), ('B', 'Is constantly present at low rate in a geographical area', true, 2), ('C', 'Occurs in more than one geographical area', false, 3), ('D', 'Occurs in more than one season', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following best describes the objective of the epidemic investigation?', null, 'An epidemic investigation defines its magnitude, finds the conditions and factors responsible and identifies the cause/ source, in order to control it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To define the magnitude of the epidemic', false, 1), ('B', 'Identify the cause/source of infection', false, 2), ('C', 'All of the above', true, 3), ('D', 'To determine particular conditions and factors responsible', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are true about disaster except', null, 'Disasters may be natural or man-made, local or international, sudden or gradual; they do not always receive wide media coverage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A disaster may be domestic or international', false, 1), ('B', 'A disaster may be caused by nature or have human origin', false, 2), ('C', 'A disaster always receives widespread media coverage', true, 3), ('D', 'A disaster may have a known and gradual onset', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Responsibility for securing the scene, preserving life, and treating the wounded is the responsibility of', null, 'At the scene, first-aid/ first responders secure the scene, preserve life and treat the injured; mental health and social workers help later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mental health professionals', false, 1), ('B', 'All of the above', false, 2), ('C', 'Social worker who specializes in crisis', false, 3), ('D', 'First Aid responder', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are modes of direct transmission of communicable diseases except', null, 'Droplet nuclei are airborne particles that stay suspended and travel far: indirect (airborne) transmission. Droplet spread, contact with soil and transplacental spread are direct modes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transplacental', false, 1), ('B', 'Contact with soil', false, 2), ('C', 'Droplet infection', false, 3), ('D', 'Droplet nuclei', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The time interval between receipt of the infection by host and maximal infectivity of that host is', null, 'Generation time is the interval between receipt of infection by a host and the maximal infectivity of that host.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Period of communicability', false, 1), ('B', 'Generation time', true, 2), ('C', 'Latent period', false, 3), ('D', 'Incubation period', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Separation for the period of communicability of infected person or animal is termed as', null, 'Isolation is the separation of infected persons or animals for the period of communicability; quarantine restricts healthy contacts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quarantine', false, 1), ('B', 'Segregation', false, 2), ('C', 'Isolation', true, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Modifiable risk factors in case of hypertension include all except', null, 'Age is a non-modifiable risk factor; obesity, salt intake and alcohol can be changed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Salt intake', false, 1), ('B', 'Alcohol intake', false, 2), ('C', 'Obesity', false, 3), ('D', 'Age', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gender, caste, religion, type of disease, and blood group are measured on', null, 'Gender, caste, religion, disease type and blood group are categories with no order: nominal scale.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ratio scale of measurement', false, 1), ('B', 'Interval scale of measurement', false, 2), ('C', 'Ordinal scale of measurement', false, 3), ('D', 'Nominal scale of measurement', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A measure of dispersion of a set of observations, which is calculated by the difference between highest and lowest value produced, is called', null, 'Range = highest value - lowest value.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Range', true, 1), ('B', 'Variance', false, 2), ('C', 'Standard deviation', false, 3), ('D', 'Mode', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A study of a person who has already contracted the disease is called', null, 'A case-control study starts with people who already have the disease (cases) and compares their past exposures with controls.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Control cohort', false, 1), ('B', 'Case control', true, 2), ('C', 'Longitudinal', false, 3), ('D', 'Cohort', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Standard Operating Procedure (SOP) refers to', null, 'An SOP is a detailed written instruction to achieve uniform performance of a specific task.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Detailed, written instructions to achieve uniformity of the performance of a specific function', true, 1), ('B', 'A process of meeting the needs and expectations of the customers both internal and external', false, 2), ('C', 'Doing the right thing, right way, the first time', false, 3), ('D', 'An optimal balance between possibilities realized and a framework of norms and values', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The basis of ABC analysis in inventory control is', null, 'ABC analysis groups items by annual consumption value (A = few items with most of the value).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Unit cost of item', false, 1), ('B', 'Criticality of items', false, 2), ('C', 'Annual consumption value', true, 3), ('D', 'Procurement difficulty and market availability', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a two-way communication?', null, 'A lecture is one-way communication; group and panel discussions and symposia allow exchange.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lecture', true, 1), ('B', 'Symposium', false, 2), ('C', 'Panel discussion', false, 3), ('D', 'Group discussion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Type of educational assessment which is generally carried out throughout the course or project is', null, 'Formative assessment is done during the course to give feedback; summative assessment is done at the end.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Summative assessment', false, 1), ('B', 'Formative assessment', true, 2), ('C', 'Ipsative assessment', false, 3), ('D', 'Criterion reference assessment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cognitive domain in Bloom''s taxonomy includes all the following except', null, 'Bloom''s cognitive domain: knowledge, comprehension, application, analysis, synthesis and evaluation; ''criticism'' is not a level.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Criticism', true, 1), ('B', 'Evaluation', false, 2), ('C', 'Synthesis', false, 3), ('D', 'Analysis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mycobacterium tuberculosis and Vibrio cholerae were identified by', null, 'Robert Koch identified Mycobacterium tuberculosis (1882) and Vibrio cholerae (1883-84).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Von Helmholtz', false, 1), ('B', 'Robert Koch', true, 2), ('C', 'Louis Pasteur', false, 3), ('D', 'Van Leeuwenhoek', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Anthrax is a zoonotic disease caused by Bacillus anthracis and is contracted through all of the following routes except', null, 'Anthrax spreads by contact with infected animals/ products (cutaneous), inhalation of spores and ingestion of meat; it is not a vector-borne disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inhalation', false, 1), ('B', 'Contact', false, 2), ('C', 'Via vectors', true, 3), ('D', 'Ingestion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Segregation is a critical step in efficient healthcare waste management for ensuring safe disposal. It should be done at', null, 'Health-care waste must be segregated at the point of generation, into colour-coded containers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'At the storage site', false, 2), ('C', 'During transportation to site of final disposal', false, 3), ('D', 'Point of generation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pre-placement medical examination means', null, 'A pre-placement examination is done at recruitment, before the worker is placed in a job; periodic examinations are done during the job.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Examination at the time of recruitment for a new job', true, 1), ('B', 'Examination of worker at predetermined interval regularly while on the job', false, 2), ('C', 'All of the above', false, 3), ('D', 'Daily examination at the beginning of the shift in a hazardous job', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are posted as DHO of Samtse district. The health assistant of Sipsu has reported an increased number of fever cases. The blood samples sent to the Public Health Laboratory (PHL) for analysis confirmed cases of chikungunya.

a) List four main symptoms of chikungunya. (2 marks)', 'a) Sudden onset of high fever; severe joint pain (polyarthralgia) affecting hands, wrists and ankles, which can be disabling and may last for months; joint swelling; headache; muscle pain; a maculopapular rash; fatigue and nausea.', null, '[{"point": "Any four: sudden high fever, severe joint pain (polyarthralgia, often disabling, may persist), joint swelling, headache, muscle pain, maculopapular rash, fatigue, nausea (0.5 each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s1', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are posted as DHO of Samtse district. The health assistant of Sipsu has reported an increased number of fever cases. The blood samples sent to the Public Health Laboratory (PHL) for analysis confirmed cases of chikungunya.

b) Describe the transmission cycle of chikungunya. (2 marks)', 'b) Chikungunya is caused by an alphavirus spread by day-biting Aedes mosquitoes (Aedes aegypti and Aedes albopictus). A female mosquito bites a person who has virus in the blood (viraemia, in the first days of fever); the virus multiplies in the mosquito for about a week (extrinsic incubation); the infected mosquito then bites a healthy person, who falls ill after an incubation period of about 3-7 days (range 1-12). The cycle is human - mosquito - human; in Africa and Asia a forest (sylvatic) cycle involves monkeys.', null, '[{"point": "Virus (alphavirus) - Aedes aegypti/ Aedes albopictus mosquito bites viraemic person, extrinsic incubation in mosquito (about 8-10 days), infected mosquito bites a healthy person; human-mosquito-human urban cycle; (sylvatic cycle in primates)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s1', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are posted as DHO of Samtse district. The health assistant of Sipsu has reported an increased number of fever cases. The blood samples sent to the Public Health Laboratory (PHL) for analysis confirmed cases of chikungunya.

c) List two methods for the control of vectors for immediate containment of the disease. (1 mark)', 'c) (1) Space spraying (fogging) or indoor residual/ targeted spraying with insecticide to kill infected adult mosquitoes. (2) Source reduction - emptying, covering or destroying water containers, tyres and other breeding sites, with larvicides where needed; plus personal protection (repellents, long sleeves, nets during the day).', null, '[{"point": "Any two: space spraying/ fogging with insecticide for adult mosquitoes, source reduction/ removal of breeding sites (containers, tyres), larvicides, personal protection (repellents, nets, long sleeves)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s1', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Bhutan Multiple Indicator Survey (BMIS) conducted in 2010 found the results below. Explain the public health importance of each finding.

a) Infant mortality: 47 per thousand live births. (1 mark)', 'a) The infant mortality rate (47 per 1000 live births) is one of the most sensitive indicators of a community''s health and development: it reflects maternal health, antenatal and delivery care, newborn care, immunisation, nutrition, water and sanitation. A rate of 47 was high (about 1 infant in 21 died before age one), so neonatal care, skilled birth attendance, immunisation and management of childhood illness (IMNCI) had to be strengthened.', null, '[{"point": "IMR is a sensitive indicator of child health, maternal care and socio-economic development; 47/1000 is high - need neonatal care, skilled delivery, immunisation, IMNCI", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s2', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Bhutan Multiple Indicator Survey (BMIS) conducted in 2010 found the results below. Explain the public health importance of each finding.

b) Prevalence of severe stunting: 13.3 percent. (1 mark)', 'b) Severe stunting (height-for-age below -3 SD) shows long-term (chronic) undernutrition and repeated infections. 13.3% of children severely stunted means poor growth and brain development, poor school performance, lower adult productivity and a cycle of poverty; it calls for nutrition action in the first 1000 days (maternal nutrition, exclusive breastfeeding, complementary feeding, micronutrients, WASH).', null, '[{"point": "Severe stunting = chronic undernutrition; affects growth, cognition, school performance, adult productivity; need first 1000 days nutrition", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s2', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Bhutan Multiple Indicator Survey (BMIS) conducted in 2010 found the results below. Explain the public health importance of each finding.

c) Prevalence of severe wasting: 2 percent. (1 mark)', 'c) Severe wasting (weight-for-height below -3 SD) is acute malnutrition; though 2% looks small, these children have a many-fold higher risk of death and need early screening (MUAC, weight-for-height) and therapeutic feeding (community management of acute malnutrition).', null, '[{"point": "Severe wasting = acute malnutrition with high risk of death; needs early detection and therapeutic feeding", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s2', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Bhutan Multiple Indicator Survey (BMIS) conducted in 2010 found the results below. Explain the public health importance of each finding.

d) Unmet need for contraception: 11.7 percent. (1 mark)', 'd) An unmet need for contraception of 11.7% means about one in nine married women who want to space or stop births is not using a method. This leads to unintended pregnancies, closely spaced births, unsafe abortion and higher maternal, infant and child mortality; access to and counselling on family planning methods must improve.', null, '[{"point": "Unmet need means women who want to space/ limit births are not using contraception - unintended pregnancies, unsafe abortion, maternal and child risk; improve FP access", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s2', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Bhutan Multiple Indicator Survey (BMIS) conducted in 2010 found the results below. Explain the public health importance of each finding.

e) Adolescent fertility rate: 59 per thousand. (1 mark)', 'e) An adolescent fertility rate of 59 births per 1000 girls aged 15-19 is high. Teenage pregnancy carries a higher risk of obstructed labour, eclampsia, maternal death, low birth weight and newborn death, and causes school dropout and poverty; it needs adolescent-friendly health services, comprehensive sexuality education, contraception for young people and keeping girls in school.', null, '[{"point": "Births to girls 15-19: high risk of maternal/ newborn complications and deaths, school dropout, poverty; need adolescent-friendly services, sex education, keep girls in school", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s2', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are posted as DHO of Chukha. You realised that there were five cases of mother-to-child transmission out of 20 mothers infected with HIV/AIDS. Your role is to develop a project that will reduce the number of new HIV infections in children by focusing on prevention of mother-to-child transmission of HIV.

a) Explain the possible factors for the failure of Prevention of Mother to Child Transmission (PMTCT) during antenatal, intrapartum and postnatal care. (2 marks)', 'a) Five of 20 infected mothers transmitted HIV (25%), about the rate seen with no intervention, so PMTCT is failing. Antenatal: late or no antenatal visits; women not offered or not accepting HIV testing (stigma, fear, no partner support); no retesting in late pregnancy; ART not started or started late; poor adherence and high maternal viral load. Intrapartum: home or unsupervised delivery; prolonged rupture of membranes, episiotomy and other invasive procedures; no ARV prophylaxis for the baby at birth. Postnatal: mixed feeding, no infant prophylaxis, mothers lost to follow-up, no early infant diagnosis, and new maternal infection during breastfeeding.', null, '[{"point": "Transmission rate 5/20 = 25% (similar to no intervention). Antenatal: late/ no ANC, not tested or retested, stigma, no/ late ART, poor adherence, high viral load. Intrapartum: home delivery, prolonged rupture of membranes, invasive procedures, no infant prophylaxis. Postnatal: mixed feeding, no infant ARV prophylaxis, no follow-up/ early infant diagnosis, new maternal infection", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s3', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are posted as DHO of Chukha. You realised that there were five cases of mother-to-child transmission out of 20 mothers infected with HIV/AIDS. Your role is to develop a project that will reduce the number of new HIV infections in children by focusing on prevention of mother-to-child transmission of HIV.

b) What would be your approach to strengthen PMTCT in your district? (3 marks)', 'b) Strengthen all four PMTCT prongs: (1) primary prevention of HIV in women of reproductive age (awareness, condoms, testing of partners); (2) family planning counselling for women living with HIV to prevent unintended pregnancies; (3) for pregnant women - universal opt-out HIV testing at the first ANC visit with retesting in the third trimester, partner testing, immediate lifelong ART for every positive woman (Option B+), adherence support and viral-load monitoring, institutional delivery with safe obstetric practices, ARV prophylaxis for the newborn and counselling on safe infant feeding (exclusive breastfeeding on ART); (4) care and support - early infant diagnosis (DNA PCR at 6 weeks), cotrimoxazole, follow-up of mother and baby. Support with staff training, steady supply of test kits and drugs, stigma reduction and confidentiality, involving VHWs and community, case tracking and regular review of PMTCT data.', null, '[{"point": "Approach: universal HIV testing and counselling in ANC (opt-out, partner testing, retesting), immediate lifelong ART for all pregnant/ breastfeeding women with adherence and viral load monitoring, institutional delivery with safe practices, infant ARV prophylaxis, counselling on safe infant feeding, early infant diagnosis and follow-up, primary prevention/ family planning for women with HIV, reduce stigma, community/ VHW involvement, training, supplies, data and monitoring", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s3', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The bar graph shows the top 10 causes of death at the JDWNRH in the year 2011. You are posted at JDWNRH as the administrative officer and the data were presented to you by your information unit.

a) Critically analyse the data and propose a next line of action. (2 marks)', 'a) Total deaths shown = 443. The largest bar is ''others'' (178, about 40%), which means many deaths were not classified - the data quality and coding of causes of death must improve. Carcinoma (77, 17%) and alcohol liver disease (72, 16%) are the leading named causes; together with chronic renal failure, type 2 diabetes, heart failure and acute myocardial infarction, non-communicable diseases cause about 209 deaths (47%), while infections (bacterial diseases 27, pneumonia 17) cause about 10%, showing an epidemiological transition. Limitations: hospital (referral) deaths only, numbers without rates, no age or sex breakdown, overlapping vague categories (carcinoma of all sites, ''bacterial diseases''). Next steps: code causes of death with ICD-10 and break down ''others'' and cancer by site; analyse by age, sex and district; share with the Ministry of Health to strengthen NCD programmes - alcohol control, cancer screening and early detection, diabetes/ hypertension and kidney disease management - and plan hospital services (oncology, dialysis, palliative care).', null, '[{"point": "Analysis: total 443 deaths; ''others'' 178 (40%) largest - poor coding/ categorisation; carcinoma 77 (17%) and alcohol liver disease 72 (16%) lead; NCDs dominate (carcinoma, ALD, CRF, diabetes, heart failure, AMI = 209, ~47%); infections (bacterial, pneumonia) 44; hospital data only (referral bias), no age/sex/rates, vague categories. Action: improve cause-of-death recording (ICD-10, break down ''others'' and cancer sites), age/sex analysis, NCD/ alcohol control, cancer screening, share with MoH", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s4', 1, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2012-causes-of-death.png')
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The bar graph shows the top 10 causes of death at the JDWNRH in the year 2011. You are posted at JDWNRH as the administrative officer and the data were presented to you by your information unit.

b) As shown in the graph, carcinoma is one of the main causes of death. You want to establish the causes of cancer. What research design will you use? List two advantages and two disadvantages of the proposed research design. (3 marks)', 'b) A case-control study: people with cancer (cases) are compared with similar people without cancer (controls) for past exposure to suspected causes (alcohol, tobacco, doma, smoked/ salted foods, H. pylori, HBV, HPV, family history), and odds ratios are calculated. Advantages: quick and cheap; suitable for diseases with long latency like cancer; needs fewer subjects; many risk factors can be studied at once. Disadvantages: recall bias and selection bias; difficult to choose suitable controls; incidence and relative risk cannot be measured directly (only the odds ratio); the time sequence between exposure and disease may be unclear.', null, '[{"point": "Case-control study (cancer cases vs controls, compare past exposures: alcohol, tobacco, doma, diet, H. pylori, HPV, HBV); advantages: quick, cheap, good for rare/ long-latency disease like cancer, many exposures studied, small sample; disadvantages: recall/ selection bias, cannot measure incidence or RR directly (only OR), temporal sequence unclear, choosing controls difficult", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-s4', 2, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2012-causes-of-death.png')
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

1. You want to know more about this problem and decide to do a literature search. List five sources of information and give one advantage and one disadvantage of each source. (5 marks)', '(1) Peer-reviewed journals and databases (PubMed, Google Scholar, Bhutan Health Journal): advantage - reliable, scientifically reviewed evidence; disadvantage - may need subscription/ internet, few Bhutan studies. (2) Government reports and surveys (BMIS 2010, National Health Survey, Annual Health Bulletin, district HMIS data): advantage - local, relevant population data; disadvantage - limited detail on causes, may be outdated or of variable quality. (3) WHO/ UNICEF reports and websites (Global Strategy for Infant and Young Child Feeding, Baby-Friendly Hospital Initiative): advantage - up-to-date global guidance and evidence; disadvantage - general, not specific to Lhuentse culture. (4) Textbooks and library resources: advantage - clear basic concepts, easily available; disadvantage - may be old, not local. (5) Grey literature - theses, programme evaluations, NGO reports, and discussion with experts/ health workers: advantage - local practical insight, unpublished findings; disadvantage - not peer reviewed, hard to find, possible bias.', null, '[{"point": "Five sources with one advantage and one disadvantage each (1 mark per source): e.g. journals/ PubMed/ Google Scholar, government reports/ surveys (BMIS, NHS, AHB), books/ libraries, WHO/ UNICEF websites, grey literature/ theses/ unpublished programme data, experts/ key informants", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

2. Establish the social determinants of this problem using a fishbone (cause-and-effect) analysis. (5 marks)', 'Draw a fishbone: the ''head'' is the problem - median exclusive breastfeeding of only 0.5 months in Lhuentse; the main ''bones'' are the groups of causes. Mother: poor knowledge of the benefits of exclusive breastfeeding for six months, belief that breast milk is not enough or that colostrum is harmful, young or less educated mothers, poor maternal nutrition and health. Family and culture: traditional practice of giving water, butter, ara, porridge or rice to newborns; advice of elders and mothers-in-law; low involvement of husbands. Socio-economic and work: heavy farm work in the fields far from home, women''s workload, poverty, lack of maternity leave or child care for working women. Health services: home deliveries, little breastfeeding counselling during ANC, delivery and PNC, few postnatal visits, health workers not trained, no baby-friendly practices, distance to BHUs in remote gewogs. Environment and policy: rugged terrain and scattered villages, marketing of formula and baby foods, weak IEC and community support (VHWs, mother groups).', null, '[{"point": "Fishbone with head = short exclusive breastfeeding (0.5 months) and bones/ categories: mother (knowledge, beliefs, work, health, young age, perceived insufficient milk)", "marks": 1}, {"point": "Family/ culture (early water, butter, rice/ cereal feeding, elders'' advice, gender roles)", "marks": 1}, {"point": "Health services (poor counselling in ANC/ PNC, home deliveries, low contact, staff training, no BFHI)", "marks": 1}, {"point": "Socio-economic/ work (farm work, women''s workload, poverty, maternity leave, distance)", "marks": 1}, {"point": "Environment/ policy/ media (formula marketing, remote terrain, education, IEC)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(i) Research questions (provide general and specific questions). (4 marks)', 'General research question: What factors are responsible for the very short duration of exclusive breastfeeding among mothers of infants in Lhuentse district? Specific questions: (1) What is the current prevalence and median duration of exclusive breastfeeding among mothers of children aged 0-23 months? (2) What are mothers'' knowledge, attitudes and practices on breastfeeding and the age at which other foods/ liquids are introduced? (3) Which socio-demographic, family, cultural and work factors are associated with early stopping of exclusive breastfeeding? (4) What breastfeeding counselling and support do mothers receive from health services (ANC, delivery, PNC)?', null, '[{"point": "General question: why is the duration of exclusive breastfeeding so short in Lhuentse?", "marks": 1}, {"point": "Specific questions: what are mothers'' knowledge/ attitudes/ practices; what cultural/ family practices; what work/ socio-economic factors; what health service factors; which are associated with early cessation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(ii) Study objectives (provide general and specific objectives). (4 marks)', 'General objective: To determine the duration of exclusive breastfeeding and the factors associated with its early cessation among mothers of infants in Lhuentse district, in order to recommend interventions. Specific objectives: (1) To estimate the prevalence and median duration of exclusive breastfeeding among mothers of children aged 0-23 months. (2) To assess mothers'' knowledge, attitudes and practices on breastfeeding. (3) To identify the socio-demographic, cultural, work-related and health-service factors associated with early cessation of exclusive breastfeeding. (4) To recommend practical interventions to the district health sector.', null, '[{"point": "General objective: to assess the duration of and factors affecting exclusive breastfeeding in Lhuentse", "marks": 1}, {"point": "Specific objectives (SMART): estimate prevalence/ median duration; assess KAP; identify socio-cultural/ economic/ health service factors and their association; recommend interventions", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(iii) Research hypothesis if required, OR give reasons if you think it is not required. (4 marks)', 'Because the study tests associations between factors and early cessation, hypotheses are required for the analytical part. Null hypothesis (H0): there is no association between mothers'' knowledge of breastfeeding (or mother''s work outside the home, place of delivery, breastfeeding counselling during ANC) and the duration of exclusive breastfeeding. Alternative hypothesis (H1): mothers with good knowledge (who delivered in a health facility, who were counselled) breastfeed exclusively for longer. For the purely descriptive objectives (prevalence, median duration, KAP description) no hypothesis is needed, because nothing is being tested - they only describe the situation.', null, '[{"point": "Analytical part needs hypothesis: e.g. H0 - no association between mothers'' knowledge/ work/ place of delivery/ counselling and duration of exclusive breastfeeding; H1 - there is an association", "marks": 2}, {"point": "Reasoning: descriptive parts (prevalence, KAP) do not need hypotheses; hypothesis is needed when testing associations statistically", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(iv) Study methodology. (4 marks)', 'Design: a community-based cross-sectional analytical study, with a qualitative component (focus group discussions with mothers and grandmothers, in-depth interviews with health workers) - a mixed-methods design. Study area: all gewogs of Lhuentse district. Study population: mothers of children aged 0-23 months living in the district; exclusion - mothers who are seriously ill, infants with conditions preventing breastfeeding, mothers who refuse. Study period: e.g. 6 months. Variables: outcome - exclusive breastfeeding (WHO definition: only breast milk, no other food or water, except ORS, drops and syrups of vitamins/ minerals/ medicines) and its duration; explanatory - mother''s age, education, occupation, parity, place of delivery, ANC/ PNC counselling, knowledge, family practices. Pre-test the tools, train data collectors and supervise data collection.', null, '[{"point": "Design: community-based cross-sectional analytical study (with qualitative component - FGDs/ in-depth interviews: mixed methods)", "marks": 2}, {"point": "Study area/ population (mothers of children 0-23 months in Lhuentse), inclusion/ exclusion, study period, variables and operational definitions (exclusive breastfeeding as WHO)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 6, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(v) Ethical issues. (4 marks)', 'Obtain ethical approval from the Research Ethics Board of Health (Ministry of Health) and permission from the Dzongkhag administration and gewog leaders. Take informed consent from each mother (written, or thumbprint/ witnessed verbal consent for those who cannot read), in Dzongkha or the local language, explaining the purpose, procedures, risks and benefits; participation is voluntary and she can withdraw at any time without losing services. Keep information confidential and anonymous (codes instead of names, data stored securely). Do no harm: interviews at a convenient time and in private; give correct breastfeeding advice after the interview and refer any sick or malnourished child; respect local culture; share the results with the community and the health sector.', null, '[{"point": "Ethical approval from REBH (Research Ethics Board of Health)/ MoH and district administration permission", "marks": 1}, {"point": "Informed consent (written/ verbal for illiterate, in local language), voluntary participation, right to withdraw", "marks": 1}, {"point": "Confidentiality, anonymity, data security", "marks": 1}, {"point": "No harm/ beneficence: counselling and referral of malnourished/ sick children, no coercion, respect culture, benefit sharing/ feedback of results", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 7, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(vi) Sampling and sample size. (4 marks)', 'Sample size for a proportion: n = Z² p(1 - p) / d². With p = 0.5 (unknown prevalence, gives the largest sample), Z = 1.96 (95% confidence) and d = 0.07 (7% precision): n = 3.84 x 0.25 / 0.0049 ≈ 196; multiply by a design effect of 1.5 for cluster sampling ≈ 294, plus 10% for non-response ≈ 323 mothers. (If the district has fewer eligible mothers, all can be included - a census.) Sampling: multistage cluster sampling - select gewogs/ villages (clusters) with probability proportional to size, then select mothers of children 0-23 months from the BHU/ ORC and VHW registers by simple random or systematic sampling. For the qualitative part, purposive sampling of mothers, grandmothers and health workers until saturation.', null, '[{"point": "Sample size formula n = Z^2 p(1-p)/d^2 with assumptions (e.g. p from BMIS/ 50%, 95% CI Z = 1.96, d = 5-10%), design effect, non-response", "marks": 2}, {"point": "Sampling: multistage cluster/ stratified - gewogs/ villages (PPS), then mothers by simple random/ systematic sampling from BHU/ VHW registers; or census if small", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 8, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(vii) Data collection methods and tools. (4 marks)', 'Methods: face-to-face interviews with mothers during household visits; focus group discussions with mothers and grandmothers; in-depth interviews with health workers and VHWs; review of records (Mother and Child Health handbook, BHU registers). Tools: a structured questionnaire (socio-demographic data, 24-hour recall and since-birth recall of feeding, age at introduction of water and other foods, knowledge and attitudes, ANC/ PNC counselling), FGD and interview guides, and a record-review checklist. The tools are translated into Dzongkha/ local language and back-translated, pre-tested in a neighbouring district, data collectors are trained, and supervisors check completed forms daily for quality.', null, '[{"point": "Methods: face-to-face interviews with mothers (household visits), FGDs, in-depth/ key informant interviews, record review (MCH handbook, registers)", "marks": 2}, {"point": "Tools: structured pre-tested questionnaire (24-hour and since-birth recall, KAP), FGD/ interview guides, checklist; translated, trained enumerators, supervision, quality checks", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 9, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(viii) Data analysis. (4 marks)', 'Data will be entered in EpiData (double entry to reduce errors), cleaned and analysed in SPSS or STATA. Descriptive analysis: frequencies and percentages for categorical variables, mean (SD) or median (IQR) for continuous ones; prevalence of exclusive breastfeeding with 95% confidence interval and median duration (Kaplan-Meier/ life-table analysis). Analytical: chi-square test for associations, crude and adjusted odds ratios with 95% CI by multiple logistic regression to find independent factors for early cessation; p < 0.05 significant. Qualitative data: transcribe, translate, code and analyse by themes, then triangulate with the survey results.', null, '[{"point": "Data entry (EpiData/ Excel, double entry, cleaning) and software (SPSS/ STATA/ EpiInfo)", "marks": 1}, {"point": "Descriptive: frequencies, percentages, mean/ median (median duration, survival/ Kaplan-Meier)", "marks": 1}, {"point": "Analytical: chi-square test, odds ratios with 95% CI, logistic regression for factors, p<0.05", "marks": 1}, {"point": "Qualitative: transcription, coding, thematic analysis; triangulation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 10, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(ix) Develop a dummy table for data analysis for five key variables in the following format (columns: Sl. number | Variable name | Data type | Analysis). (4 marks)', 'Sl. 1 | Exclusive breastfeeding at 6 months (yes/no) | Categorical - nominal (binary) | Proportion with 95% CI; chi-square, odds ratio, logistic regression. Sl. 2 | Duration of exclusive breastfeeding (months) | Numerical - continuous (ratio) | Median, IQR; Kaplan-Meier survival curve, log-rank test. Sl. 3 | Mother''s age (years) | Numerical - continuous | Mean, SD; t-test (or grouped and chi-square). Sl. 4 | Mother''s education (none, primary, secondary, higher) | Categorical - ordinal | Frequency and percentage; chi-square test for trend. Sl. 5 | Place of delivery (home/ health facility) | Categorical - nominal | Percentage; chi-square test, odds ratio. (Other acceptable variables: occupation, breastfeeding counselling received, knowledge score, parity.)', null, '[{"point": "Five relevant variables with correct data type and analysis (0.8 each): e.g. exclusive breastfeeding (binary/ nominal - proportion, chi-square/ OR); duration of EBF (continuous/ ratio - median, IQR, Kaplan-Meier); mother''s age (continuous - mean/ SD, t-test); education (ordinal - frequency, chi-square); place of delivery (nominal - percentage, chi-square/ OR); knowledge score (ordinal/ interval)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 11, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Exclusive breastfeeding in Lhuentse
You are posted as Lhuentse DHO. The Bhutan Multiple Indicator Survey conducted in 2010 found the median duration of exclusive breastfeeding in your district to be 0.5 months ONLY. This is one of the lowest compared with all other districts. This is a major problem for your district and you want to address this issue.

3. Develop a study proposal to address this problem. The proposal should contain:
(x) Timeline and budget. (4 marks)', 'Timeline (Gantt chart over about 12 months): months 1-2 literature review, proposal writing and ethical clearance; month 3 tool development, translation, pre-test and training of data collectors; months 4-6 data collection; months 7-8 data entry, cleaning and analysis; months 9-10 report writing; months 11-12 dissemination to the district, Ministry of Health and communities, and publication. Budget (illustrative, in Nu): daily allowance and travel for data collectors and supervisors (largest item, as Lhuentse villages are remote); training of enumerators; printing of questionnaires and consent forms; stationery and communication; data entry and analysis (software, computer time); refreshments for FGDs; dissemination workshop; contingency of about 10%. State the expected funding source (e.g. Ministry of Health, UNICEF or WHO research grant).', null, '[{"point": "Timeline (Gantt chart) of activities: proposal and ethical approval, tool development/ pre-test, training, data collection, entry/ analysis, report writing, dissemination with months", "marks": 2}, {"point": "Budget with items and amounts (Nu): personnel/ DSA, travel, stationery/ printing, training, communication, data entry/ software, dissemination, contingency (~10%), and funding source", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case1', 12, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

a) What are the four pillars of Gross National Happiness? (2 marks)', '(1) Sustainable and equitable socio-economic development; (2) conservation of the environment; (3) preservation and promotion of culture; (4) good governance.', null, '[{"point": "Sustainable and equitable socio-economic development; conservation of the environment; preservation and promotion of culture; good governance (0.5 each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

b) List the nine domains of Gross National Happiness. (3 marks)', 'Psychological well-being; health; education; time use; cultural diversity and resilience; good governance; community vitality; ecological diversity and resilience; living standards.', null, '[{"point": "Psychological well-being, health, education, time use, cultural diversity and resilience, good governance, community vitality, ecological diversity and resilience, living standards (1/3 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

c) Write down the MDG target related to malaria. (2 marks)', 'Millennium Development Goal 6 - combat HIV/AIDS, malaria and other diseases; Target 6.C: have halted by 2015 and begun to reverse the incidence of malaria and other major diseases (indicators: malaria incidence and death rates, use of insecticide-treated nets by children under five, treatment of febrile children with appropriate antimalarials). Since 2016 the MDGs have been replaced by the SDGs: target 3.3 aims to end the epidemics of AIDS, tuberculosis, malaria and neglected tropical diseases by 2030.', null, '[{"point": "MDG 6 (combat HIV/AIDS, malaria and other diseases), target 6.C: have halted by 2015 and begun to reverse the incidence of malaria and other major diseases", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

d) Bhutan has embarked on malaria elimination. What are the differences between elimination, control and eradication? (3 marks)', 'Control: reduction of disease incidence, prevalence, illness and deaths to a locally acceptable level by deliberate efforts; transmission continues and interventions must be maintained. Elimination: interruption of local (indigenous) transmission, i.e. zero indigenous cases, in a defined geographical area such as a country; imported cases may still occur, so surveillance and measures to prevent re-introduction must continue (WHO certifies a country malaria-free after at least three consecutive years with no indigenous cases). Eradication: permanent reduction to zero of the worldwide incidence of infection, so that interventions are no longer needed - e.g. smallpox (1980).', null, '[{"point": "Control: reduce incidence/ prevalence/ deaths to a locally acceptable level; continued measures needed", "marks": 1}, {"point": "Elimination: interruption of local (indigenous) transmission/ zero indigenous cases in a defined geographic area; measures to prevent re-introduction continue", "marks": 1}, {"point": "Eradication: permanent reduction to zero of worldwide incidence; interventions no longer needed (e.g. smallpox)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

e) Explain the social determinants of malaria in terms of poverty, gender, age, sex and occupation. (10 marks)', 'Poverty: poor families live in houses with gaps in walls and roofs, near rice fields, streams and forests where Anopheles breed; they cannot afford bed nets, repellents or screens; malnutrition lowers resistance; distance and costs delay treatment; illness causes lost workdays and income, keeping families poor - malaria and poverty form a vicious cycle. Gender: social roles change exposure - men work in forests and fields, guard crops and travel at night; women cook and work outdoors early morning and evening; women may have less decision-making power and money to seek care and less access to information. Sex: pregnant women are more susceptible to severe malaria, with maternal anaemia, abortion, low birth weight and stillbirth. Age: young children without acquired immunity develop severe malaria and die more often; in low-transmission settings like Bhutan, working-age adults with occupational exposure carry most of the burden, and the elderly may have severe illness. Occupation: farmers, forest workers, migrant construction and hydropower labourers, security personnel and others working or sleeping outdoors at night in the southern foothills or along the border, and people travelling to endemic areas, are at the highest risk; migrants often have poor housing and access to care.', null, '[{"point": "Poverty: poor housing (gaps, near breeding sites), cannot afford nets/ repellents, malnutrition, delay in care, lost income - vicious cycle of malaria and poverty", "marks": 3}, {"point": "Gender and sex: gender roles (women''s evening work, men in forests/ outdoors at night), pregnant women more severe malaria/ anaemia/ low birth weight, decision-making and access to care", "marks": 2.5}, {"point": "Age: children under five lack immunity - severe malaria/ deaths; elderly; in low-transmission areas like Bhutan all ages, mostly working-age adults", "marks": 2}, {"point": "Occupation: farmers, forest workers, migrant/ construction labourers, security forces, night watchmen, workers on development projects, cross-border travel - outdoor exposure at biting times", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

f) Develop malaria elimination indicators for the 11th FYP and link them to the four pillars of GNH, providing justification and explanation for the indicators and their relation with the four pillars of GNH. (10 marks)', 'Possible 11th FYP indicators (with baseline and target): (1) number of indigenous malaria cases / annual parasite incidence per 1000 population - target zero indigenous cases in the plan period; (2) malaria deaths - zero; (3) percentage of suspected cases tested by microscopy or RDT and of confirmed cases treated within 24 hours according to national guidelines (target over 95%); (4) percentage of cases investigated and classified (imported/ indigenous) and foci responded to within set days; (5) coverage of long-lasting insecticidal nets and indoor residual spraying in at-risk areas; (6) completeness and timeliness of surveillance reporting. Links to GNH pillars: Sustainable and equitable socio-economic development - fewer cases and deaths mean higher productivity, school attendance, lower treatment and household costs, directly reducing poverty in the poorer southern districts (equity). Conservation of the environment - indicators on environmental management and larval source reduction, safe and limited insecticide use, and health impact assessment of hydropower and road projects protect both environment and health. Preservation and promotion of culture - community participation indicators (village malaria volunteers, involvement of local and religious leaders, IEC in local languages) build on community values; regular net use becomes a social norm. Good governance - indicators on reporting completeness, multisectoral coordination, cross-border collaboration with India, accountability and sustained national financing show transparent and effective programme management.', null, '[{"point": "Indicators (SMART, with baseline/ target): zero indigenous cases/ annual parasite incidence, % suspected cases tested (RDT/ microscopy) and treated within 24 h, % cases investigated/ classified, LLIN/ IRS coverage, zero malaria deaths, surveillance/ reporting completeness", "marks": 4}, {"point": "Socio-economic development: fewer cases - productivity, lower household/ health costs, poverty reduction, school attendance", "marks": 1.5}, {"point": "Environment: environmental management/ larval source reduction, safe use of insecticides, development projects with health impact assessment", "marks": 1.5}, {"point": "Culture: community participation, religious/ community leaders, culturally appropriate IEC, net use as a social norm", "marks": 1.5}, {"point": "Good governance: political commitment, multisectoral coordination, accountability, data transparency, cross-border cooperation, sustainable financing", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 6, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

g) Currently, malaria functions as a vertical programme, with the head office at Gelephu. What do you mean by this? List two advantages and two disadvantages each of vertical and integrated systems. (5 marks)', 'A vertical programme is a single-disease programme with its own management, specialised staff, budget, supplies, surveillance and reporting lines, run separately from the general health services (here from the head office at Gelephu). Vertical - advantages: (1) clear focus, specialised technical expertise and quick, measurable results; (2) clear accountability and protected (often donor) funds. Disadvantages: (1) duplication of staff, transport and reporting, so it is costly and can weaken general health services; (2) poor sustainability when donor funds end and poor coordination with other programmes. Integrated system - advantages: (1) efficient use of shared staff, facilities and logistics, and comprehensive care through primary health care; (2) more sustainable and accessible to the community. Disadvantages: (1) the disease may lose priority and focus among many tasks, with workload on general staff; (2) loss of specialised skills and slower response to outbreaks - critical in the elimination phase.', null, '[{"point": "Vertical: single-disease programme with its own management, staff, funding, logistics and reporting, separate from general health services", "marks": 1}, {"point": "Vertical advantages: focused, specialised expertise, quick results, clear accountability, ring-fenced funds; disadvantages: duplication, high cost, poor sustainability, weakens general services, poor coordination", "marks": 2}, {"point": "Integrated advantages: efficient use of resources, comprehensive/ continuous care, sustainable, community access via PHC; disadvantages: less focus/ priority, staff overload, loss of expertise, slower response", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 7, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

h) Bhutan is slowly embarking on the establishment of private health care systems. What would be its impact on the overall health system, and in particular on the malaria elimination strategy? (5 marks)', 'Overall health system: private clinics, pharmacies and diagnostic centres can increase choice and access, reduce the load on public facilities and bring investment and new technology. But they can increase out-of-pocket costs and inequity in a system built on free care, draw trained staff away from the public sector, and - without good regulation - lead to irrational testing and prescribing and variable quality. Malaria elimination: elimination needs every case to be confirmed, treated with the national regimen, notified within 24 hours and investigated. If private providers treat fever without testing, use non-standard drugs or do not report, cases and foci will be missed, surveillance will be incomplete and drug resistance may develop. The strategy must therefore include regulation and licensing conditions, mandatory notification of malaria, national treatment guidelines and training for private providers, supply of RDTs and antimalarials only through the public system, and a public-private mix partnership.', null, '[{"point": "Overall: positive - more choice/ access, reduces public load, investment; negative - inequity/ out-of-pocket costs, brain drain from public sector, irrational care, weak regulation, quality variation", "marks": 2.5}, {"point": "Malaria: cases may be treated without confirmation or not reported - gaps in surveillance and case investigation, non-standard drugs, resistance; need regulation, mandatory notification, guidelines, training, free RDTs/ drugs via public system, public-private mix", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 8, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

i) Currently, the programme provides free mosquito nets, which cost about Nu 200 per net, from GFATM grants. The GFATM grant will phase out soon and the RGoB cannot afford to provide free mosquito nets. How would you address the sustainability of mosquito net supplies beyond the GFATM project? (5 marks)', '(1) Advocate with the Ministry of Health, Ministry of Finance and parliament for a budget line for nets, using evidence of cost-effectiveness and the cost of malaria resurgence. (2) Target free nets only to the highest-risk groups and areas identified by surveillance (active foci, border villages, pregnant women, migrant workers) instead of blanket coverage, and promote care and repair so nets last longer. (3) Cost sharing: subsidised sale and social marketing through shops and BHUs, community funds and gewog/ dzongkhag budgets. (4) Make employers (hydropower, road and construction companies, security forces) provide nets for their workers as a condition of work permits. (5) Seek other partners - WHO, regional initiatives, private sector corporate social responsibility - and improve procurement efficiency (pooled or bulk procurement). (6) Behaviour change communication so households value, buy and use nets, and integrate net distribution into routine primary health care (ANC, immunisation clinics).', null, '[{"point": "Advocacy for government budget allocation (targeted to high-risk groups/ areas only), cost-effectiveness case", "marks": 1}, {"point": "Targeting/ prioritisation using surveillance (foci, migrants, pregnant women, high-risk villages) and longer-lasting LLINs, care and repair to extend life", "marks": 1}, {"point": "Cost sharing/ subsidised sale, social marketing, community/ local government funds, employer provision (hydropower/ construction companies for workers)", "marks": 1.5}, {"point": "Other partners (WHO, UNICEF, regional initiatives, private sector CSR), local production/ procurement efficiency, integrate into routine health budget, behaviour change to buy/ use nets", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 9, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

j) Bhutan embarked on democracy in 2008 and, subsequently, politicians are keen to improve the health of the people in their constituencies. How would you take this opportunity to push your agenda for malaria elimination? (2 marks)', 'Brief members of parliament, the National Council and local government leaders (Dzongkhag Tshogdu, gups) with simple constituency-level data on malaria cases, costs and the benefits of elimination; seek their support for budget allocation, policies (mandatory reporting, health impact assessment of projects, cross-border collaboration) and parliamentary questions; and involve them as champions in community meetings and campaigns (net use, early testing, indoor spraying acceptance).', null, '[{"point": "Advocacy/ briefing of MPs and local leaders with constituency data and cost of malaria; seek budget, policy support (e.g. notification, cross-border), use them as champions in community mobilisation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 10, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Malaria elimination and Gross National Happiness
You are posted as malaria programme manager at the Vector-borne Disease Control Programme. For the 11th Five Year Plan, you are required to develop strategies for malaria elimination with Gross National Happiness as an overarching developmental philosophy and poverty reduction as the main goal.

k) In a democratic country, there is an increasing role for NGOs and private organisations. What would be the advantages and disadvantages of bringing these organisations into the overall health system, and in particular into malaria elimination? (3 marks)', 'Advantages: NGOs and private organisations bring extra funds, staff and expertise; they are often close to and trusted by communities, flexible and innovative; they can run awareness and behaviour change activities, reach migrant workers and remote groups, and employers can protect their workers (nets, testing). Disadvantages: duplication and poor coordination with the national programme; activities that do not follow national guidelines or reporting requirements, creating gaps in surveillance; dependence on short-term project funding; possible profit motive and inequity; and difficulty in holding them accountable - so a clear coordination and regulation mechanism is needed.', null, '[{"point": "Advantages: extra resources and funds, community reach/ trust, flexibility and innovation, IEC/ advocacy, reach migrants and remote groups, employer-based prevention", "marks": 1.5}, {"point": "Disadvantages: duplication/ poor coordination, inconsistent standards/ non-adherence to national guidelines, incomplete reporting, dependency on short-term funding, profit motive/ inequity, accountability issues", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Public Health", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2012-case2', 11, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which graph is most suitable for showing the frequency distribution of a continuous variable such as the heights of students?', null, 'A histogram shows a continuous variable in class intervals with adjoining bars whose area is proportional to frequency; bar diagrams and pie charts suit categorical data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Simple bar diagram', false, 1), ('B', 'Pictogram', false, 2), ('C', 'Histogram', true, 3), ('D', 'Pie chart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the International Health Regulations, proof of vaccination may be required from travellers to or from certain countries for which disease?', null, 'Yellow fever is the disease for which an International Certificate of Vaccination can be required as a condition of entry under the IHR (2005).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Influenza', false, 1), ('B', 'Measles', false, 2), ('C', 'Typhoid', false, 3), ('D', 'Yellow fever', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A short statement that describes the long-term desired future or aspiration of an organisation is its', null, 'The vision describes where the organisation wants to be in the future; the mission describes its purpose and what it does to get there.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Budget', false, 1), ('B', 'Vision statement', true, 2), ('C', 'Work plan', false, 3), ('D', 'Standard operating procedure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When taking an occupational history from a worker with chronic cough, the most important information is', null, 'An occupational history records all present and past jobs, tasks, exposures (dust, fumes, chemicals), their duration and use of protective equipment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The number of the worker''s siblings', false, 1), ('B', 'The worker''s favourite foods', false, 2), ('C', 'The worker''s childhood immunisation record', false, 3), ('D', 'Present and past jobs, and exposure to dusts, fumes and chemicals', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;
