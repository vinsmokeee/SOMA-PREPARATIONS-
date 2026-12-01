-- ME Paper III (Technical, ICT): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT one of the standard message exchanges between a DHCP client and a DHCP server?', null, 'DHCP uses Discover, Offer, Request and Acknowledge (DORA); there is no ''Sync'' message.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Offer', false, 1), ('B', 'Acknowledge', false, 2), ('C', 'Discover', false, 3), ('D', 'Sync', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the attributes of good software?', null, 'Maintainability and functionality are attributes of good software; ''development'' is a process, not an attribute.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Software maintainability and functionality.', true, 1), ('B', 'Software maintainability and development.', false, 2), ('C', 'Software functionality and development.', false, 3), ('D', 'All of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In C programming, the output of the following code will be
#include <stdio.h>
main( )
{
    int n = 0, m = 0;
    if (n > 0)
        if (m > 0)
            printf("True");
    else
        printf("False");
}', null, 'An else pairs with the nearest if (the inner one). n > 0 is false, so the whole inner if-else is skipped and nothing is printed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'False', false, 1), ('B', 'No output will be printed', true, 2), ('C', 'Run Time Error', false, 3), ('D', 'True', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the default size of the Maximum Transmission Unit (MTU) for Ethernet?', null, 'The standard Ethernet MTU is 1500 bytes (9000 bytes is a jumbo frame).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2900 bytes', false, 1), ('B', '9000 bytes', false, 2), ('C', '64,000 bytes', false, 3), ('D', '1500 bytes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Key to represent relationship between tables in database is called', null, 'A foreign key refers to the primary key of another table and so represents the relationship.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Primary key', false, 1), ('B', 'Derived key', false, 2), ('C', 'Foreign key', true, 3), ('D', 'Secondary key', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is java bytecode?', null, 'Java bytecode is machine-independent code run by the Java Virtual Machine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Machine-independent code', true, 1), ('B', 'None of the above', false, 2), ('C', 'Machine-specific code', false, 3), ('D', 'Java code', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following statements about TCP is FALSE?', null, 'TCP gives reliable, in-order delivery with retransmission and congestion control, but it does not guarantee any minimum rate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'TCP ensures in-order delivery.', false, 1), ('B', 'TCP reacts to congestion by reducing sender window size.', false, 2), ('C', 'TCP guarantees a minimum communication rate.', true, 3), ('D', 'TCP employs retransmission to compensate for packet loss.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During a team meeting, a team member suggests an enhancement to the scope of work that is beyond the scope of the project chart. The project manager points out that the team needs to concentrate on completing all the work and only the work requires. This is an example of', null, 'Scope management ensures the project includes all the work required, and only the work required.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Change management process', false, 1), ('B', 'Scope decomposition', false, 2), ('C', 'Scope management', true, 3), ('D', 'Quality analysis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Assume that source “S” and destination “D” are connected through two intermediate routers labelled R as show in the diagram. Determine how many times each packet has to visit the network layer and the data link layer during a transmission from S to D.', null, 'Network layer: S, R, R, D = 4 times. Data link layer: S once, each router twice (in and out), D once = 6 times.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict-2020-routers.png')
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Network layer – 4 times and Data link layer – 6 times', true, 1), ('B', 'Network layer – 2 times and Data link layer – 6 times', false, 2), ('C', 'Network layer – 4 times and Data link layer – 3 times', false, 3), ('D', 'Network layer – 4 times and Data link layer – 4 times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A network of physical objects or things embedded with electronics or software is', null, 'The Internet of Things is a network of physical objects embedded with electronics, software and sensors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Machine Learning (ML)', false, 1), ('B', 'Internet', false, 2), ('C', 'Artificial Intelligence (AI)', false, 3), ('D', 'Internet-of-Thing (IOT)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bit stuffing refers to', null, 'Bit stuffing inserts a 0 into the user data after five consecutive 1s so the data never looks like the flag 01111110.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'inserting a ‘0’ in flag stream to avoid ambiguity.', false, 1), ('B', 'appending a nibble to the flag sequence.', false, 2), ('C', 'appending a nibble to the use data stream.', false, 3), ('D', 'inserting a ‘0’ in user stream to differentiate it with a flag.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '____________ represents a particular instance of a class in object-oriented programming (OOP).', null, 'An object is an instance of a class.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Block', false, 1), ('B', 'Object', true, 2), ('C', 'Token', false, 3), ('D', 'Module', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the header fields in an IP datagram is the Time to Live (TTL) field. Which of the following statements best explains the need for this field?', null, 'TTL is decremented by each router and the packet is discarded at 0, so packets cannot loop for ever.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It can be used to optimize throughput.', false, 1), ('B', 'It can be used to reduce delays.', false, 2), ('C', 'It can be used to prevent packet looping.', true, 3), ('D', 'It can be used to prioritize packets.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the notations for the Use case Diagrams?', null, 'A use case diagram uses actors and use cases (ovals), linked by associations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Actor', false, 1), ('B', 'Use case', false, 2), ('C', 'Use case and Actor', true, 3), ('D', 'Prototype', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the correct sequence in which the following packets are transmitted on the network by a host when a browser requests a webpage from a remote server, assuming that the host has just been restarted.', null, 'After a restart the host must first resolve the name (DNS query), then open a TCP connection (SYN), then send the HTTP GET.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'DNS query, HTTP GET request, TCP SYN', false, 1), ('B', 'TCP SYN, DNS query, HTTP GET request', false, 2), ('C', 'HTTP GET request, DNS query, TCP SYN', false, 3), ('D', 'DNS query, TCP SYN, HTTP GET request', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does a simple name in UML Class and objects consist of?', null, 'A UML simple name may contain letters, digits and some punctuation characters.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Digits', false, 1), ('B', 'Letters', false, 2), ('C', 'All of the above', true, 3), ('D', 'Punctuation Characters', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The network protocol which is used to get MAC address of a node by providing IP address is', null, 'ARP (Address Resolution Protocol) finds the MAC address for a known IP address.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BOOTP', false, 1), ('B', 'ARP', true, 2), ('C', 'RIP', false, 3), ('D', 'SMTP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is used to define the structure of the relation, deleting relations and relating schemas?', null, 'DDL defines the database structure: create, alter and drop relations and schemas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Query', false, 1), ('B', 'Data Manipulation Language – DML', false, 2), ('C', 'Relational Schema', false, 3), ('D', 'Data Definition Language – DDL', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which protocol will be used to automate the IP configuration mechanism which includes IP address, subnet mask, default gateway, and DNS information?', null, 'DHCP automatically assigns IP address, subnet mask, default gateway and DNS server.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'DHCP', true, 1), ('B', 'TCP/IP', false, 2), ('C', 'SMTP', false, 3), ('D', 'ARP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'TCP/IP model does not have ______________ but OSI model have this layer.', null, 'The TCP/IP model has no separate session (or presentation) layer; these are part of its application layer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'transport layer', false, 1), ('B', 'network layer', false, 2), ('C', 'application layer', false, 3), ('D', 'session layer', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tables in Second Normal Form (2NF)', null, '2NF: in 1NF and every non-key attribute depends on the whole primary key (no partial dependency).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have all non-key fields depend on the whole primary key.', true, 1), ('B', 'eliminate all hidden dependencies.', false, 2), ('C', 'eliminate the possibility of an insertion anomalies.', false, 3), ('D', 'have composite key.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which UML diagram is shown below?', null, 'Actors (stick figures) linked to ovals (use cases) form a use case diagram.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict-2020-uml.png')
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class Diagram', false, 1), ('B', 'Use Case Diagram', true, 2), ('C', 'Object Diagram', false, 3), ('D', 'Collaboration Diagram', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not provided as a service in cloud computing?', null, 'The cloud service models are IaaS, PaaS and SaaS; ''Architecture as a service'' is not one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Architecture as a service', true, 1), ('B', 'Infrastructure as a service', false, 2), ('C', 'Software as a service', false, 3), ('D', 'Platform as a service', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An Internet Service Provider (ISP) has the following chunk of CIDR-based IP addresses available with it: 245.248.128.0/20. The ISP wants to give half of this chunk of addresses to Organisation A, and a quarter to Organisation B, while retaining the remaining with itself. Which of the following is a valid allocation of addresses to A and B?', null, '245.248.128.0/20 covers 128.0-143.255. A gets half: 136.0/21 (136.0-143.255); B gets a quarter: 128.0/22 (128.0-131.255); 132.0/22 stays with the ISP. No overlap.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '245.248.136.0/24 and 245.248.132.0/21', false, 1), ('B', '245.248.136.0/21 and 245.248.128.0/22', true, 2), ('C', '245.248.132.0/22 and 245.248.132.0/21', false, 3), ('D', '245.248.128.0/21 and 245.248.128.0/22', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the first two hexadecimal characters in an IPv6 Multicast address?', null, 'IPv6 multicast addresses are in FF00::/8, so they start with FF.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FF', true, 1), ('B', '20', false, 2), ('C', '1F', false, 3), ('D', 'FE', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Superclass called Animal have a method called animalSound() as shown below. Subclasses of Animals could be Pigs, Cats and Dogs with their own sound as "the pig oinks", "the cat meows" and "the dog barks". Using Polymorphism, write the subclasses and complete the main function to print all their sounds. (5 marks)
//Superclass
class Animal {
    public void animalSound() {
        System.out.println("The animal makes a sound");
    }
}

//Subclasses
........

class Main {
    public static void main(String[] args) {
        ........
    }
}', 'class Animal {
    public void animalSound() {
        System.out.println("The animal makes a sound");
    }
}

class Pig extends Animal {
    @Override
    public void animalSound() {
        System.out.println("The pig oinks");
    }
}

class Cat extends Animal {
    @Override
    public void animalSound() {
        System.out.println("The cat meows");
    }
}

class Dog extends Animal {
    @Override
    public void animalSound() {
        System.out.println("The dog barks");
    }
}

class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Animal();
        Animal myPig = new Pig();     // superclass reference, subclass object
        Animal myCat = new Cat();
        Animal myDog = new Dog();
        myAnimal.animalSound();
        myPig.animalSound();          // the subclass version runs (run-time polymorphism)
        myCat.animalSound();
        myDog.animalSound();
    }
}
Output: The animal makes a sound / The pig oinks / The cat meows / The dog barks.
Each subclass overrides animalSound(); because the calls are made through Animal references, Java decides at run time which version to run (dynamic method dispatch). An Animal[] array with a for-each loop is also correct.', null, '[{"point": "Three subclasses Pig, Cat and Dog that extend Animal (1.5)", "marks": 1.5}, {"point": "Each overrides animalSound() with its own message (method overriding, @Override optional) (1.5)", "marks": 1.5}, {"point": "main: superclass references to subclass objects (Animal a = new Pig() etc.) and calls to animalSound() - run-time polymorphism; correct output (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. What is e-Governance? Describe four types of e-Governance. (1 + 4 marks)', 'e-Governance is the use of information and communication technology (Internet, mobile phones, online systems) by the government to deliver its services and information to citizens, businesses and other agencies, and to run its own work, so that governance is faster, cheaper, more transparent and accountable. Types: (1) G2C - Government to Citizen: services to the public, e.g. online applications for certificates, licences and passports, tax payment, online public services portals. (2) G2B - Government to Business: services and transactions with businesses, e.g. online business licences, e-procurement/ e-tendering, customs and tax filing. (3) G2G - Government to Government: sharing data and services between ministries, agencies and local governments, e.g. shared citizen databases, inter-agency file and payment systems over the government network. (4) G2E - Government to Employee: services to civil servants, e.g. online HR systems for leave, payroll, performance management and training.', null, '[{"point": "e-Governance: use of ICT (Internet, mobile, digital systems) by government to deliver services and information, exchange information and run its processes efficiently, transparently and accountably (1)", "marks": 1}, {"point": "Four types, 1 mark each with a short description and example: G2C (government to citizens), G2B (government to business), G2G (government to government), G2E (government to employees) (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Illustrate IPv4 Header Format. List down and explain any five IP header fields. (5 marks)', 'IPv4 header (rows of 32 bits; minimum 20 bytes, up to 60 with options):
| Version (4) | IHL (4) | Type of Service/ DSCP+ECN (8) | Total Length (16) |
| Identification (16) | Flags (3) | Fragment Offset (13) |
| Time to Live (8) | Protocol (8) | Header Checksum (16) |
| Source IP Address (32) |
| Destination IP Address (32) |
| Options (variable) + Padding |
Fields: (1) Version - IP version, 4 for IPv4. (2) IHL (Internet Header Length) - header length in 32-bit words (5 = 20 bytes, up to 15 = 60 bytes). (3) Type of Service/ DSCP - priority and quality-of-service marking. (4) Total Length - length of the whole datagram (header + data), up to 65,535 bytes. (5) Identification, Flags (DF - don''t fragment, MF - more fragments) and Fragment Offset - used to fragment and reassemble datagrams. (6) Time to Live - decremented by 1 by every router; the datagram is discarded at 0, so it cannot loop for ever. (7) Protocol - the upper-layer protocol carried (1 ICMP, 6 TCP, 17 UDP). (8) Header Checksum - error check of the header only, recalculated at each hop. (9) Source and Destination Address - 32-bit IP addresses of the sender and the final receiver.', null, '[{"point": "Diagram of the 20-byte (minimum) header in 32-bit rows: Version, IHL, Type of Service/ DSCP, Total Length; Identification, Flags, Fragment Offset; TTL, Protocol, Header Checksum; Source Address; Destination Address; Options (+ padding) (2)", "marks": 2}, {"point": "Any five fields explained correctly, e.g. Version (4 = IPv4), IHL (header length in 32-bit words), ToS/ DSCP (priority/ QoS), Total Length (header + data, max 65,535), Identification/ Flags/ Fragment Offset (fragmentation), TTL (hop limit, prevents loops), Protocol (6 TCP, 17 UDP, 1 ICMP), Header Checksum, Source and Destination IP addresses (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. A central office is maintaining the record of their employees as follows:
ID | FirstName | MiddleName | LastName | Department | Position | Salary
1 | Sonam | | Dorji | IT | Chief | 30000
2 | Pema | Dorji | Tshering | Accounts | DCFO | 25000
3 | Sangay | Lhamo | Dorji | ADM | Adm | 20000
4 | Tshering | | Dema | IT | ITO | 20000

Based on the above record, answer the following questions:
a) Write SQL query to create above table. (1.5 marks)
b) Write SQL query to insert new record with the following details. (1.5 marks)
Name: Sangay Penjor
Department: ADM
Position: Chief Adm
Salary: 30000
c) Write SQL query to fetch the records whose salary is more than 20000 and belongs to IT department. (2 marks)', 'a) CREATE TABLE Employee (
    ID          INT PRIMARY KEY,
    FirstName   VARCHAR(50) NOT NULL,
    MiddleName  VARCHAR(50),
    LastName    VARCHAR(50),
    Department  VARCHAR(30),
    Position    VARCHAR(50),
    Salary      DECIMAL(10, 2)
);
(The paper gives no table name; any name such as Employee is accepted. The four rows shown can then be added with INSERT statements.)
b) INSERT INTO Employee (ID, FirstName, MiddleName, LastName, Department, Position, Salary)
VALUES (5, ''Sangay'', NULL, ''Penjor'', ''ADM'', ''Chief Adm'', 30000);
c) SELECT *
FROM Employee
WHERE Salary > 20000 AND Department = ''IT'';
Result: 1 | Sonam | | Dorji | IT | Chief | 30000 (Tshering Dema earns exactly 20000, so is not ''more than 20000'').', null, '[{"point": "a) CREATE TABLE with the seven columns, suitable data types, ID as PRIMARY KEY (MiddleName may be NULL) (1.5)", "marks": 1.5}, {"point": "b) INSERT INTO ... (columns) VALUES (5, ''Sangay'', NULL, ''Penjor'', ''ADM'', ''Chief Adm'', 30000) - name split into first and last name, new ID (1.5)", "marks": 1.5}, {"point": "c) SELECT * FROM Employee WHERE Salary > 20000 AND Department = ''IT'' (returns Sonam Dorji) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Jigme Dorji Wangchuk Public Library (JDWPL) has been a place for the public and student to get access to the public library for reading and/or to borrow the books for certain duration. With the increasing number of interested visitors, the JDWPL management is looking forward to the adoption of ICT system for the better management.
For the task, you are hired to design and develop Library Management System.
The Library management system is to manage asset collections as well as relationships with their members. Library management system helps librarians keep track of the books and their checkouts, as well as members'' subscriptions and profiles.
Library management system also involve maintaining the database for entering new books and recording books that have been borrowed with their respective due dates.
You should consider the following set of requirements while designing the Library Management System:
- Any library member should be able to search books by their title, author, subject category as well by the publication date.
- Each book will have a unique identification number and other details including a rack number which will help to physically locate the book.
- There could be more than one copy of a book, and library members should be able to check-out and reserve any copy. We will call each copy of a book, a book item.
- The system should be able to retrieve information like who has taken the particular book or what are the books checked-out by a specific library member.
- There should be a maximum limit (5) on how many books a member can check-out.
- There should be a maximum limit (10) on how many days a member can keep a book.
- The system should be able to collect fines for books returned after the due date.
- Members should be able to reserve books that are not currently available.
- The system should be able to send notifications whenever the reserved books become available, as well as when the book is not returned within the due date.
- Each book and member card will have a unique barcode. The system will be able to read barcodes from books and members'' library cards.

1. Identify the actors and design use case diagram for the following use cases:
(i) Add/Remove/Edit book: To add, remove or modify a book. (2 marks)
(ii) Search catalog: To search books by title, author, subject or publication date. (2 marks)
(iii) Librarian Issue book, and Member or Librarian checkout book. (2 marks)
(iv) Mention applicable Use case relationships to demonstrate <<include>> and <<extend>>. (2 marks) (8 marks)', 'Diagram (drawn): a rectangle labelled ''Library Management System'' with use-case ovals inside; actors outside: Librarian and Member (stick figures) on the left and System (for automatic notifications and fines) on the right. (i) Librarian is linked to ''Add book'', ''Remove book'' and ''Edit book''. (ii) ''Search catalog'' (by title, author, subject category or publication date) is linked to both Member and Librarian. (iii) Librarian is linked to ''Issue book''; ''Checkout book'' is linked to both Member and Librarian. (iv) Relationships: ''Checkout book'' --<<include>>--> ''Scan barcode'' and ''Verify membership/ check limit'' (always done, arrow from the base use case to the included one); ''Issue book'' --<<include>>--> ''Checkout book''; ''Pay fine'' --<<extend>>--> ''Return book'' (only when the book is late; arrow from the extending use case to the base); ''Reserve book'' --<<extend>>--> ''Search catalog'' (only when no copy is available); ''Send notification'' --<<extend>>--> ''Reserve book'' (when the reserved book becomes available). System actor linked to ''Send notification'' and ''Calculate fine''.', null, '[{"point": "(i) Actors identified (Librarian, Member; System for notifications/ fines) with a system boundary; Librarian associated with Add book, Remove book, Edit book (or one Add/Remove/Edit book use case) (2)", "marks": 2}, {"point": "(ii) Search catalog (by title, author, subject, publication date) associated with both Member and Librarian (2)", "marks": 2}, {"point": "(iii) Issue book linked to Librarian; Checkout book linked to Member and Librarian (2)", "marks": 2}, {"point": "(iv) Correct <<include>> (e.g. Checkout book includes Scan barcode/ Verify member; Issue book includes Checkout book) and <<extend>> (e.g. Pay fine extends Return book; Reserve book extends Search catalog/ Checkout when not available; Send notification extends Reserve book), with arrow directions right (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Jigme Dorji Wangchuk Public Library (JDWPL) has been a place for the public and student to get access to the public library for reading and/or to borrow the books for certain duration. With the increasing number of interested visitors, the JDWPL management is looking forward to the adoption of ICT system for the better management.
For the task, you are hired to design and develop Library Management System.
The Library management system is to manage asset collections as well as relationships with their members. Library management system helps librarians keep track of the books and their checkouts, as well as members'' subscriptions and profiles.
Library management system also involve maintaining the database for entering new books and recording books that have been borrowed with their respective due dates.
You should consider the following set of requirements while designing the Library Management System:
- Any library member should be able to search books by their title, author, subject category as well by the publication date.
- Each book will have a unique identification number and other details including a rack number which will help to physically locate the book.
- There could be more than one copy of a book, and library members should be able to check-out and reserve any copy. We will call each copy of a book, a book item.
- The system should be able to retrieve information like who has taken the particular book or what are the books checked-out by a specific library member.
- There should be a maximum limit (5) on how many books a member can check-out.
- There should be a maximum limit (10) on how many days a member can keep a book.
- The system should be able to collect fines for books returned after the due date.
- Members should be able to reserve books that are not currently available.
- The system should be able to send notifications whenever the reserved books become available, as well as when the book is not returned within the due date.
- Each book and member card will have a unique barcode. The system will be able to read barcodes from books and members'' library cards.

2. Draw a Class Diagram for the User class, Book class and other related classes to implement following methods checkoutStatus( ), getAuthorName( ), getBookTitle( ), getReturnDate( ). (2 + 2 + 2 + 2 marks) (8 marks)', 'Class diagram (drawn as boxes: name / attributes / methods):
User (abstract): -userId: String, -name: String, -email: String, -cardBarcode: String; +login(), +searchCatalog()
Member extends User: -dateOfMembership: Date, -totalBooksCheckedOut: int (max 5); +checkoutBook(), +reserveBook(), +returnBook(), +checkoutStatus(): List<BookLending>
Librarian extends User: +addBook(), +removeBook(), +editBook(), +issueBook()
Book: -ISBN: String, -title: String, -subject: String, -publisher: String, -publicationDate: Date; +getBookTitle(): String
Author: -name: String, -description: String; +getAuthorName(): String
BookItem extends Book (one copy): -barcode: String, -rackNumber: String, -status: BookStatus (Available, Reserved, Loaned, Lost), -dueDate: Date; +checkoutStatus(): BookStatus, +getReturnDate(): Date
BookLending: -lendingId, -issueDate: Date, -dueDate: Date (= issueDate + 10 days), -returnDate: Date; +getReturnDate(): Date
BookReservation: -reservationDate, -status; Fine: -amount; +calculateFine()
Relationships: Member and Librarian inherit from User (hollow triangle arrow); Book 1..* - 1..* Author; Book 1 - 0..* BookItem (or BookItem inherits Book); Member 1 - 0..5 BookLending; BookLending * - 1 BookItem; Member 1 - 0..* BookReservation; BookLending 1 - 0..1 Fine.', null, '[{"point": "checkoutStatus() in a suitable class (e.g. BookItem/ Member) with the status attribute (enum Available, Reserved, Loaned, Lost) (2)", "marks": 2}, {"point": "getAuthorName() in Author (or Book) with Book-Author association (1..* authors) (2)", "marks": 2}, {"point": "getBookTitle() in Book; BookItem inherits from/ is a copy of Book (1 Book - * BookItem), with attributes ISBN, title, subject, publicationDate, rackNumber, barcode (2)", "marks": 2}, {"point": "getReturnDate() in BookLending/ BookItem (dueDate, returnDate); User superclass with Member and Librarian subclasses (generalisation) and correct multiplicities (Member 0..5 lendings) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Jigme Dorji Wangchuk Public Library (JDWPL) has been a place for the public and student to get access to the public library for reading and/or to borrow the books for certain duration. With the increasing number of interested visitors, the JDWPL management is looking forward to the adoption of ICT system for the better management.
For the task, you are hired to design and develop Library Management System.
The Library management system is to manage asset collections as well as relationships with their members. Library management system helps librarians keep track of the books and their checkouts, as well as members'' subscriptions and profiles.
Library management system also involve maintaining the database for entering new books and recording books that have been borrowed with their respective due dates.
You should consider the following set of requirements while designing the Library Management System:
- Any library member should be able to search books by their title, author, subject category as well by the publication date.
- Each book will have a unique identification number and other details including a rack number which will help to physically locate the book.
- There could be more than one copy of a book, and library members should be able to check-out and reserve any copy. We will call each copy of a book, a book item.
- The system should be able to retrieve information like who has taken the particular book or what are the books checked-out by a specific library member.
- There should be a maximum limit (5) on how many books a member can check-out.
- There should be a maximum limit (10) on how many days a member can keep a book.
- The system should be able to collect fines for books returned after the due date.
- Members should be able to reserve books that are not currently available.
- The system should be able to send notifications whenever the reserved books become available, as well as when the book is not returned within the due date.
- Each book and member card will have a unique barcode. The system will be able to read barcodes from books and members'' library cards.

3. Draw Activity Diagram for the "Check-out a book". (10 marks)', 'Activity diagram (drawn): Start (filled circle) -> Member brings the book to the desk -> Librarian scans the member''s library card barcode -> System checks membership. Decision ''Membership valid?'' - No: show ''Invalid/ expired membership'' -> End. Yes -> Decision ''Books checked out < 5?'' - No: show ''Maximum limit reached'' -> End. Yes -> Librarian scans the book item barcode -> Decision ''Book item available (not lost, not reserved by another member)?'' - No: show ''Book not available'' (option to reserve) -> End. Yes -> System creates a BookLending record with issue date = today and due date = today + 10 days -> updates book item status to ''Loaned'' -> increases the member''s checked-out count -> if the member had reserved this book, marks the reservation ''Completed'' -> prints the slip/ sends a confirmation with the due date -> End (bullseye). Rounded rectangles for actions, diamonds for decisions with guard labels [Yes]/[No]; swim lanes Member, Librarian and System may be used.', null, '[{"point": "Start and end nodes, actions in order: member brings book, scan member card, scan book barcode, create lending record, update status, issue (2)", "marks": 2}, {"point": "Decision: membership valid/ active? No -> show error and end (2)", "marks": 2}, {"point": "Decision: books already checked out < 5? No -> refuse and end (2)", "marks": 2}, {"point": "Decision: book item available/ not reserved by another member? No -> refuse (offer reservation) (2)", "marks": 2}, {"point": "Set due date = today + 10 days, update book item status to Loaned and member''s count, complete any reservation, print slip/ notify; correct symbols (rounded actions, diamonds, arrows, optional swim lanes Member/ Librarian/ System) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Jigme Dorji Wangchuk Public Library (JDWPL) has been a place for the public and student to get access to the public library for reading and/or to borrow the books for certain duration. With the increasing number of interested visitors, the JDWPL management is looking forward to the adoption of ICT system for the better management.
For the task, you are hired to design and develop Library Management System.
The Library management system is to manage asset collections as well as relationships with their members. Library management system helps librarians keep track of the books and their checkouts, as well as members'' subscriptions and profiles.
Library management system also involve maintaining the database for entering new books and recording books that have been borrowed with their respective due dates.
You should consider the following set of requirements while designing the Library Management System:
- Any library member should be able to search books by their title, author, subject category as well by the publication date.
- Each book will have a unique identification number and other details including a rack number which will help to physically locate the book.
- There could be more than one copy of a book, and library members should be able to check-out and reserve any copy. We will call each copy of a book, a book item.
- The system should be able to retrieve information like who has taken the particular book or what are the books checked-out by a specific library member.
- There should be a maximum limit (5) on how many books a member can check-out.
- There should be a maximum limit (10) on how many days a member can keep a book.
- The system should be able to collect fines for books returned after the due date.
- Members should be able to reserve books that are not currently available.
- The system should be able to send notifications whenever the reserved books become available, as well as when the book is not returned within the due date.
- Each book and member card will have a unique barcode. The system will be able to read barcodes from books and members'' library cards.

4. What is Software Development Life Cycle (SDLC)? Explain briefly five major phases of SDLC. (1 + 5 marks) (6 marks)', 'The Software Development Life Cycle (SDLC) is a structured framework of phases followed to plan, develop, test, deliver and maintain a software system so that it meets users'' needs, with good quality, on time and within budget. Phases: (1) Planning and requirement analysis - study the problem, feasibility (technical, economic, operational), gather and document requirements in a Software Requirements Specification (SRS). (2) Design - turn requirements into system architecture, database design (ERD), user interface and module design. (3) Implementation/ coding - programmers write the code in the chosen language following the design. (4) Testing - unit, integration, system and user acceptance testing to find and fix defects and confirm the requirements are met. (5) Deployment and maintenance - install the system for users, train them, migrate data, then fix bugs, make improvements and adapt the system over time.', null, '[{"point": "SDLC: a structured process/ framework of phases for planning, building, testing, delivering and maintaining software of good quality on time and within budget (1)", "marks": 1}, {"point": "Five phases, 1 mark each: planning and requirement analysis (gathering, feasibility, SRS); design (architecture, database, interfaces); implementation/ coding; testing (unit, integration, system, acceptance); deployment and maintenance (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Jigme Dorji Wangchuk Public Library (JDWPL) has been a place for the public and student to get access to the public library for reading and/or to borrow the books for certain duration. With the increasing number of interested visitors, the JDWPL management is looking forward to the adoption of ICT system for the better management.
For the task, you are hired to design and develop Library Management System.
The Library management system is to manage asset collections as well as relationships with their members. Library management system helps librarians keep track of the books and their checkouts, as well as members'' subscriptions and profiles.
Library management system also involve maintaining the database for entering new books and recording books that have been borrowed with their respective due dates.
You should consider the following set of requirements while designing the Library Management System:
- Any library member should be able to search books by their title, author, subject category as well by the publication date.
- Each book will have a unique identification number and other details including a rack number which will help to physically locate the book.
- There could be more than one copy of a book, and library members should be able to check-out and reserve any copy. We will call each copy of a book, a book item.
- The system should be able to retrieve information like who has taken the particular book or what are the books checked-out by a specific library member.
- There should be a maximum limit (5) on how many books a member can check-out.
- There should be a maximum limit (10) on how many days a member can keep a book.
- The system should be able to collect fines for books returned after the due date.
- Members should be able to reserve books that are not currently available.
- The system should be able to send notifications whenever the reserved books become available, as well as when the book is not returned within the due date.
- Each book and member card will have a unique barcode. The system will be able to read barcodes from books and members'' library cards.

5. State two advantages and two disadvantages of Waterfall Model. (6 marks)', 'Advantages: (1) It is simple and easy to understand and manage - phases are done one at a time in a fixed order, with clear milestones, deliverables and reviews. (2) It produces thorough documentation and works well for small projects whose requirements are clear, fixed and well understood, making cost and schedule easier to estimate. Disadvantages: (1) It is inflexible - once a phase is finished it is difficult and costly to go back, so changing requirements are poorly handled. (2) Working software appears only late in the life cycle and testing comes at the end, so defects and misunderstandings are found late, users see the product late, and the risk is high for large, complex or long projects.', null, '[{"point": "Two advantages (1.5 each): simple, easy to understand and manage; clear phases, milestones and deliverables; good documentation; works well when requirements are fixed and well understood (3)", "marks": 3}, {"point": "Two disadvantages (1.5 each): inflexible - hard to go back and change requirements; working software only late in the cycle; late testing finds defects late and costly; little user involvement; high risk for large or changing projects (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Jigme Dorji Wangchuk Public Library (JDWPL) has been a place for the public and student to get access to the public library for reading and/or to borrow the books for certain duration. With the increasing number of interested visitors, the JDWPL management is looking forward to the adoption of ICT system for the better management.
For the task, you are hired to design and develop Library Management System.
The Library management system is to manage asset collections as well as relationships with their members. Library management system helps librarians keep track of the books and their checkouts, as well as members'' subscriptions and profiles.
Library management system also involve maintaining the database for entering new books and recording books that have been borrowed with their respective due dates.
You should consider the following set of requirements while designing the Library Management System:
- Any library member should be able to search books by their title, author, subject category as well by the publication date.
- Each book will have a unique identification number and other details including a rack number which will help to physically locate the book.
- There could be more than one copy of a book, and library members should be able to check-out and reserve any copy. We will call each copy of a book, a book item.
- The system should be able to retrieve information like who has taken the particular book or what are the books checked-out by a specific library member.
- There should be a maximum limit (5) on how many books a member can check-out.
- There should be a maximum limit (10) on how many days a member can keep a book.
- The system should be able to collect fines for books returned after the due date.
- Members should be able to reserve books that are not currently available.
- The system should be able to send notifications whenever the reserved books become available, as well as when the book is not returned within the due date.
- Each book and member card will have a unique barcode. The system will be able to read barcodes from books and members'' library cards.

6. Differentiate Entity Relationship Diagram (ERD) from Class Diagram. Draw ER-Diagram in relation to Q2. (2 + 10 marks) (12 marks)', 'ERD vs class diagram: an ERD models only the data to be stored - entities, their attributes, primary and foreign keys and relationships with cardinality - and is used to design the database. A UML class diagram models the classes of object-oriented software: attributes and also methods (operations), visibility, inheritance/ generalisation, aggregation and composition; it shows behaviour as well as structure.
ER diagram (drawn, crow''s foot or Chen notation):
MEMBER (MemberID PK, Name, Email, Phone, CardBarcode, DateOfMembership, Status)
LIBRARIAN (LibrarianID PK, Name, Email)
BOOK (ISBN PK, Title, Subject, Publisher, PublicationDate)
AUTHOR (AuthorID PK, Name)
BOOK_AUTHOR (ISBN FK, AuthorID FK) - resolves the many-to-many Book-Author
BOOK_ITEM (Barcode PK, ISBN FK, RackNumber, Status, Price)
BOOK_LENDING (LendingID PK, Barcode FK, MemberID FK, LibrarianID FK, IssueDate, DueDate, ReturnDate)
RESERVATION (ReservationID PK, Barcode/ ISBN FK, MemberID FK, ReservationDate, Status)
FINE (FineID PK, LendingID FK, Amount, PaidDate)
Relationships: BOOK 1 - N BOOK_ITEM (''has copies''); BOOK M - N AUTHOR (''written by''); MEMBER 1 - N BOOK_LENDING (''borrows'', at most 5 active); BOOK_ITEM 1 - N BOOK_LENDING (''is lent in''); LIBRARIAN 1 - N BOOK_LENDING (''issues''); MEMBER 1 - N RESERVATION (''reserves''); BOOK_ITEM 1 - N RESERVATION; BOOK_LENDING 1 - 0..1 FINE (''incurs'').', null, '[{"point": "Difference: ERD models only the data/ database (entities, attributes, keys, relationships with cardinality) for database design; class diagram (UML) models classes with attributes AND methods (behaviour), inheritance, visibility, for object-oriented software design (2)", "marks": 2}, {"point": "Entities with attributes and primary keys: Member, Librarian (or User), Book (ISBN), Author, BookItem (barcode, rack number, status), BookLending, Reservation, Fine, (Rack) (4)", "marks": 4}, {"point": "Foreign keys placed correctly (e.g. BookItem.ISBN, BookLending.Barcode and MemberID, Reservation.MemberID and Barcode, Fine.LendingID) (2)", "marks": 2}, {"point": "Relationships with correct cardinality: Book M:N Author (via BookAuthor), Book 1:N BookItem, Member 1:N BookLending (max 5 active), BookItem 1:N BookLending, Member 1:N Reservation, BookLending 1:0..1 Fine; correct notation (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case1', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

1. What is the network''s technical requirements? (2 marks)', 'The network must: (1) put each department/ floor in its own network segment (VLAN and subnet) - Dentistry 60, Dermatology 100, Forensic Medicine 90, ENT 40, Emergency 200 computers; (2) provide wireless LAN coverage in the patient rooms on floors 2-4 of Building-II for about 200 portable devices, with access to the Internet and the medical systems; (3) give the data centre''s 10 servers (30 services) high availability - redundant servers, switches, links and power; (4) publish only the 10 public health services to the Internet (in a DMZ, behind a firewall) while all services are reachable from the LAN; (5) give all staff Internet access through the border router (NAT for private IPv4) and support both IPv4 and IPv6 (dual stack); (6) be secure, manageable and scalable for future growth.', null, '[{"point": "Any four, 0.5 each: separate network segments (VLANs/ subnets) per department/ floor; wired LAN for about 490 computers and WLAN for about 200 devices in patient rooms; high availability (redundant servers, links, switches, power) for the data centre; Internet access for all staff; 10 health services published to the public (DMZ) and all 30 services internal only; security (firewall, NAT, access control, encryption); IPv4 and IPv6 (dual stack) addressing; scalability and performance", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

2. Prepare a logical network diagram of JDWNRH based on the information given in the case study. (5 marks)', 'Diagram (drawn): DrukREN cloud (Internet) - border router (data centre, Building-II ground floor) - firewall with three zones: outside (DrukREN), DMZ (the 10 public health services on public IPv4/ IPv6 addresses, preferably on two servers or a load balancer for availability) and inside. Inside: two redundant core multilayer switches (inter-VLAN routing, HSRP/ VRRP) connected to the server farm (10 servers, clustered/ virtualised, dual-homed for high availability, hosting the 20 health and 10 Finance/ HR services) and a management VLAN. Building-II: access switch for the Emergency department (1st floor, 200 PCs, VLAN) and one access point in the communication closet of each of floors 2, 3 and 4 for the patient rooms, managed by a wireless LAN controller with a staff SSID (WLAN VLAN). Building-I (fibre uplinks to the core, ideally two): one access switch per floor - Dentistry (GF), Dermatology (1F), Forensic Medicine (2F), ENT (3F), each a separate VLAN. Each VLAN and link is labelled with its IPv4 subnet and IPv6 /64.', null, '[{"point": "DrukREN/ Internet - border router - firewall with DMZ for the 10 public health services (1)", "marks": 1}, {"point": "Redundant core (multilayer) switches in the Building-II data centre, server farm with the 10 servers (internal services, HR/ Finance), high availability (1)", "marks": 1}, {"point": "Building-I: distribution/ access switch per floor with VLANs Dentistry (GF), Dermatology (1F), Forensic Medicine (2F), ENT (3F), uplinked (fibre) to the core (1)", "marks": 1}, {"point": "Building-II: Emergency VLAN (1F); one access point per floor (2, 3, 4) in the communication closet, WLAN controller/ SSIDs (1)", "marks": 1}, {"point": "Labels: VLANs/ subnets, links, devices; diagram neat and logical (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

3. What do you mean by CIDR in IP Addressing? Give one example. (2 marks)', 'CIDR (Classless Inter-Domain Routing) is the method of allocating IP addresses and routing without the old fixed classes (A, B, C). The network part is given by a prefix length written after a slash (/n), so blocks of any size (powers of two) can be allocated, wasting fewer addresses, and many networks can be summarised into one route (supernetting/ route aggregation). Example: 103.197.176.0/28 - the first 28 bits are the network part, mask 255.255.255.240, 16 addresses (103.197.176.0-103.197.176.15, 14 usable hosts). Similarly 200.1.0.0/22 aggregates 200.1.0.0/24 to 200.1.3.0/24 into one route.', null, '[{"point": "CIDR = Classless Inter-Domain Routing: addresses allocated and routed with a variable-length prefix (/n) instead of fixed classes A/B/C; allows subnetting/ supernetting (route aggregation) and saves addresses (1)", "marks": 1}, {"point": "Example with meaning, e.g. 192.168.10.0/26 = 26 network bits, mask 255.255.255.192, 64 addresses; or 103.197.176.0/28 = 16 addresses (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

4. A Network Engineer in the Ministry of Information and Communications has suggested you to implement NAT in your network.
(i) What does NAT stand for? (1 mark)
(ii) What does NAT do? (1 mark)
(iii) Explain three types of NAT. (3 marks) (5 marks)', '(i) NAT stands for Network Address Translation. (ii) NAT, done on the border router or firewall, changes the source/ destination IP addresses in packets as they pass between the inside (private) network and the outside (Internet). It lets many hosts with private addresses (e.g. 172.16.x.x) reach the Internet with few public addresses, saving IPv4 addresses and hiding the internal addressing. (iii) Types: Static NAT - a fixed one-to-one mapping of a private address to a public address, used for servers that must be reachable from the Internet (e.g. the 10 public health services). Dynamic NAT - private addresses are mapped to addresses taken from a pool of public addresses when needed, one-to-one while the session lasts. PAT (Port Address Translation, NAT overload) - many private addresses share one public address, told apart by different source port numbers; the usual way to give all staff Internet access.', null, '[{"point": "(i) Network Address Translation (1)", "marks": 1}, {"point": "(ii) Translates private (inside) IP addresses to public (outside) addresses and back at the router/ firewall, so many private hosts share few public addresses and internal addresses are hidden (1)", "marks": 1}, {"point": "(iii) Static NAT - one-to-one fixed mapping (e.g. public servers); Dynamic NAT - private addresses mapped to a pool of public addresses on demand; PAT/ NAT overload - many private addresses share one public address using port numbers (1 each) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

5. State three differences between IPv4 and IPv6 Addresses. (3 marks)', '(1) Size: an IPv4 address is 32 bits; an IPv6 address is 128 bits. (2) Notation: IPv4 is written in dotted decimal (e.g. 103.197.176.1); IPv6 in eight groups of hexadecimal separated by colons, with leading zeros dropped and one run of zero groups written ''::'' (e.g. 2001:db8:8::1). (3) Address space: IPv4 gives about 4.3 billion addresses, so private addresses and NAT are needed; IPv6 gives about 3.4 x 10^38, allowing end-to-end addressing. Also: IPv4 has broadcast addresses, IPv6 has none (it uses multicast and anycast); IPv6 hosts can configure themselves with SLAAC; the IPv6 header is a fixed 40 bytes without a checksum.', null, '[{"point": "Any three, 1 mark each: 32-bit vs 128-bit; dotted decimal vs hexadecimal colon notation (with :: compression); about 4.3 billion vs 3.4 x 10^38 addresses; broadcast in IPv4 vs none in IPv6 (multicast/ anycast); manual/ DHCP vs SLAAC/ DHCPv6; NAT commonly needed vs end-to-end addressing; variable header with checksum vs fixed 40-byte header without checksum; IPsec optional vs built-in support", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

6. A computer in the Dentistry Department has auto-generated a Link Local IPv6 Address - "FE80::C800:0EFF:FE74:0008" using EUI-64 method. Calculate the MAC address of the computer. (5 marks)', '1. The link-local prefix is FE80::/64, so the interface ID is the last 64 bits: C800:0EFF:FE74:0008, i.e. bytes C8 00 0E FF FE 74 00 08. 2. EUI-64 inserted FF FE in the middle of the 48-bit MAC; removing it leaves C8 00 0E and 74 00 08 -> C8:00:0E:74:00:08. 3. EUI-64 also inverted the 7th bit (universal/ local bit) of the first byte, so invert it back: C8 hex = 1100 1000; flipping the 7th bit (value 02) gives 1100 1010 = CA. 4. MAC address = CA:00:0E:74:00:08.', null, '[{"point": "Take the interface ID (last 64 bits): C800:0EFF:FE74:0008 = C8 00 0E FF FE 74 00 08 (1)", "marks": 1}, {"point": "Remove the FFFE inserted in the middle: C8 00 0E | 74 00 08 (1.5)", "marks": 1.5}, {"point": "Invert the 7th bit (U/L bit) of the first byte: C8 = 1100 1000 -> 1100 1010 = CA (1.5)", "marks": 1.5}, {"point": "MAC address CA:00:0E:74:00:08 (CA-00-0E-74-00-08) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

7. Prepare IPv4 Address Plan for JDWNRH. In addition to DrukREN Public IP Addresses, you are provided with 172.16.7.0/22 private IPv4 Address space to design your LAN. (10 marks)', 'Private block: 172.16.7.0 is not on a /22 boundary (a /22 must start at a multiple of 4 in the third octet), so the /22 that contains it, 172.16.4.0/22 (172.16.4.0-172.16.7.255, 1,024 addresses), is used. VLSM, largest first (gateway = first usable address):
Emergency (Bldg-II 1F, 200 PCs): 172.16.4.0/24, mask 255.255.255.0, hosts .4.1-.4.254, broadcast .4.255
WLAN, patient rooms Bldg-II 2F-4F (~200 devices): 172.16.5.0/24, hosts .5.1-.5.254
Dermatology (Bldg-I 1F, 100): 172.16.6.0/25, mask 255.255.255.128, hosts .6.1-.6.126
Forensic Medicine (Bldg-I 2F, 90): 172.16.6.128/25, hosts .6.129-.6.254
Dentistry (Bldg-I GF, 60): 172.16.7.0/26, mask 255.255.255.192, hosts .7.1-.7.62 (60 PCs + gateway = 61)
ENT (Bldg-I 3F, 40): 172.16.7.64/26, hosts .7.65-.7.126
Data-centre servers (10 servers, 30 services, virtual IPs for clusters): 172.16.7.128/26, hosts .7.129-.7.190
Network management and point-to-point links: 172.16.7.192/27 (management) and 172.16.7.224/27 (links /30, spare)
The whole /22 is used; for growth a larger block (e.g. a /21) would be requested.
Public block 103.197.176.0/28: mask 255.255.255.240, usable 103.197.176.1-.14, broadcast .15. .1 border router (or the DrukREN link), .2 firewall outside interface/ PAT address for all staff Internet access, .3-.12 static NAT for the 10 public health services (one each), .13-.14 spare. (With a reverse proxy/ load balancer the 10 services could share fewer addresses.)', null, '[{"point": "Notes the block: 172.16.7.0 is not a /22 boundary - the /22 containing it is 172.16.4.0/22 (172.16.4.0-172.16.7.255, 1,024 addresses); uses it (2)", "marks": 2}, {"point": "VLSM from the largest need: Emergency 200 and WLAN ~200 -> /24 each; Dermatology 100 and Forensic Medicine 90 -> /25 each; Dentistry 60 and ENT 40 -> /26 each (2)", "marks": 2}, {"point": "Table with network address, mask/ prefix, usable range and gateway for every segment, no overlaps, within the block (3)", "marks": 3}, {"point": "Data-centre server segment (10 servers, 30 services), management and links planned from the remaining space (1)", "marks": 1}, {"point": "Public 103.197.176.0/28 (usable .1-.14, broadcast .15): border router/ firewall, static NAT for the 10 public health services, PAT address for staff Internet (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 7, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

8. Prepare IPv6 Address Plan for JDWNRH. (10 marks)', 'Block 2001:DB8:8::/48 (2001:db8::/32 is the documentation prefix, used here as given). The 4th group (16 bits) numbers the subnets, each a /64: scheme 2001:DB8:8:BFVV::/64 - B = building (0 = data centre/ infrastructure, 1 = Building-I, 2 = Building-II), F = floor, VV = VLAN/ function.
Data centre (2001:DB8:8:0000::/52):
  Public DMZ (10 public health services): 2001:DB8:8:0010::/64
  Internal servers (20 health + 10 Finance/ HR services): 2001:DB8:8:0020::/64
  Network management: 2001:DB8:8:0030::/64
  Point-to-point links: 2001:DB8:8:00FF::/64 (or /127s from it)
Building-I (2001:DB8:8:1000::/52):
  Dentistry (GF): 2001:DB8:8:1001::/64
  Dermatology (1F): 2001:DB8:8:1101::/64
  Forensic Medicine (2F): 2001:DB8:8:1201::/64
  ENT (3F): 2001:DB8:8:1301::/64
Building-II (2001:DB8:8:2000::/52):
  Emergency (1F): 2001:DB8:8:2101::/64
  WLAN patient rooms 2F, 3F, 4F: 2001:DB8:8:2210::/64, 2001:DB8:8:2310::/64, 2001:DB8:8:2410::/64 (or one WLAN /64 2001:DB8:8:2010::/64)
Gateways use ::1 in each /64; hosts use SLAAC or DHCPv6; servers get static addresses (e.g. 2001:DB8:8:10::11). The rest of the /48 is kept for growth.', null, '[{"point": "Uses 2001:DB8:8::/48: 16 subnet bits = 65,536 /64 subnets; every LAN/ VLAN gets a /64 (2)", "marks": 2}, {"point": "Structured, readable scheme (e.g. one nibble for building, one for floor/ function, VLAN number) allowing summarisation per building (2)", "marks": 2}, {"point": "Table with a /64 for every segment: Dentistry, Dermatology, Forensic Medicine, ENT, Emergency, WLAN (patient rooms) (4)", "marks": 4}, {"point": "Data centre: public DMZ for the 10 public services, internal servers, management, point-to-point links (/64 or /127) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 8, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

9. The management of the hospital has decided to provide Internet access to all the patients admitted in the patient rooms of the hospital. What changes would you make in your network and why? (5 marks)', 'Changes: (1) Create a separate guest wireless network (SSID ''Patient-WiFi'') on its own VLAN and subnet, isolated from the staff WLAN and the hospital LAN; firewall rules/ ACLs allow it only to reach the Internet (through NAT/ PAT), never e-PIS, x-rays or other servers - patient and hospital data must stay protected. (2) Add capacity: patients and visitors will add many devices, so add access points (or higher-capacity APs) on floors 2-4 and plan a larger address pool (e.g. a new /23 or more IPv4 space, a separate IPv6 /64). (3) Control use: a captive portal with registration or vouchers, client isolation so patient devices cannot attack each other, bandwidth limits per user and QoS so that medical traffic always has priority, web content filtering and logging to meet legal requirements. (4) Possibly a separate Internet link or bandwidth allocation so patient traffic does not slow hospital systems.', null, '[{"point": "Separate guest SSID and VLAN/ subnet for patients, isolated from the staff and medical network (firewall/ ACL: Internet only, no access to e-PIS or servers) - to protect patient data (2)", "marks": 2}, {"point": "Capacity: more access points/ higher-capacity APs per floor and more addresses (bigger subnet/ DHCP pool, IPv6), because device numbers will grow beyond the 200 staff devices (1)", "marks": 1}, {"point": "Control: captive portal/ vouchers and authentication, bandwidth limits/ QoS giving priority to medical traffic, content filtering, client isolation, logging (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 9, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital''s requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital''s local area network.
The hospital''s border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor.

10. JDWNRH Hospital Management has decided to extend e-PIS system access to doctors and nurses in Mongar Regional Referral Hospital over DrukREN. Explain how you would ensure secure connection between the two hospitals. (3 marks)', 'Set up a site-to-site IPsec VPN tunnel over DrukREN between the firewall/ border router at JDWNRH and the one at Mongar Regional Referral Hospital: all traffic is encrypted (e.g. AES), protected against tampering (integrity) and the two sites authenticate each other with certificates or strong pre-shared keys. On the JDWNRH firewall, allow only Mongar''s internal subnets through the tunnel and only to the e-PIS servers and ports (least privilege). At the application level, use HTTPS/ TLS, individual user accounts for doctors and nurses with strong passwords or multi-factor authentication and role-based access to patient records, and log and monitor all access.', null, '[{"point": "Site-to-site VPN (IPsec) between the two hospitals'' border routers/ firewalls over DrukREN: encryption, integrity, mutual authentication with certificates/ pre-shared keys (1)", "marks": 1}, {"point": "Access control: firewall rules/ ACLs allowing only Mongar''s subnets to the e-PIS servers and ports (least privilege) (1)", "marks": 1}, {"point": "Application security: HTTPS/ TLS, user accounts with strong passwords/ MFA and role-based access, logging and monitoring (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2020-case2', 10, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a star schema of a data warehouse, the central table that stores the measurable values (e.g. sales amount, quantity) is the', null, 'The fact table holds the measures and foreign keys to the surrounding dimension tables.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'staging table', false, 1), ('B', 'fact table', true, 2), ('C', 'lookup table', false, 3), ('D', 'dimension table', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An IP datagram leaves the source with a TTL of 64 and passes through 5 routers before reaching the destination host. What is the TTL value when it arrives at the destination?', null, 'Each router decrements the TTL by 1: 64 - 5 = 59. Hosts do not decrement it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '58', false, 1), ('B', '59', true, 2), ('C', '64', false, 3), ('D', '60', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A digital signature is created by encrypting the hash (message digest) of a message with the', null, 'The sender signs with its private key; anyone can verify the signature with the sender''s public key.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'receiver''s private key', false, 1), ('B', 'receiver''s public key', false, 2), ('C', 'sender''s private key', true, 3), ('D', 'sender''s public key', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;
