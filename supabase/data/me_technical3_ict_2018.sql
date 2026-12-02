-- ME Paper III (Technical, ICT): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Testing of a program''s component is called ___________.', null, 'Testing an individual component (unit) of a program is unit testing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'System Testing', false, 1), ('B', 'Integration Testing', false, 2), ('C', 'Pilot Testing', false, 3), ('D', 'Unit Testing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who invented the ''QWERTY'' computer keyboard layout?', null, 'Christopher Latham Sholes designed the QWERTY layout for his typewriter (1870s).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Christopher Latham Sholes', true, 1), ('B', 'Alexander Graham Bell', false, 2), ('C', 'Bill Gates', false, 3), ('D', 'Steve Jobs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Process of modifying information system to meet the changing needs is called ______.', null, 'Modifying an information system to meet changing needs is system maintenance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'system upkeep', false, 1), ('B', 'system maintenance', true, 2), ('C', 'system modification', false, 3), ('D', 'system management', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these is not one of the phase names defined by the Unified Process Model for software development?', null, 'Unified Process phases: Inception, Elaboration, Construction and Transition - there is no Validation phase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Elaboration phase', false, 1), ('B', 'Validation phase', true, 2), ('C', 'Construction phase', false, 3), ('D', 'Inception phase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many usable IP addresses will be there in the class C network segment with a subnet mask of 255.255.255.192?', null, '255.255.255.192 = /26: 2^6 - 2 = 62 usable hosts per subnet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '62', true, 1), ('B', '92', false, 2), ('C', '122', false, 3), ('D', '32', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'FIFO scheduling in operating system is ___________.', null, 'FIFO (FCFS) runs each process to completion - non-preemptive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Deadline scheduling', false, 1), ('B', 'Fair share scheduling', false, 2), ('C', 'Non preemptive scheduling', true, 3), ('D', 'Preemptive scheduling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which are two ways in which entities can participate in a relationship?', null, 'Participation of an entity set in a relationship is total or partial.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Real and Assumed participation', false, 1), ('B', 'Total and Partial participation', true, 2), ('C', 'Complex and Simple participation', false, 3), ('D', 'Passive and Active participation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does the acronym CAN stand for?', null, 'CAN = Campus Area Network.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cluster Area Network', false, 1), ('B', 'Controlled Area Network', false, 2), ('C', 'Campus Area Network', true, 3), ('D', 'College Area Network', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What would be the output for calculate(10) in the following Java code?
int calculate(int n)
{
    int x = 0;
    x = calculate(n - 1);
    return x;
}', null, 'calculate() calls itself with no base case, so the recursion never ends and a StackOverflowError occurs at run time.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0', false, 1), ('B', 'Compilation error', false, 2), ('C', '1', false, 3), ('D', 'Run time error', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'DML is provided for __________.', null, 'Data Manipulation Language is used to insert, update, delete and retrieve data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Description of logical structures of database.', false, 1), ('B', 'Addition of new structures in the database system.', false, 2), ('C', 'Definition of physical structure of database system.', false, 3), ('D', 'Manipulation and processing of database.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What command is used in order to find the number of hops between the routers?', null, 'traceroute (tracert) lists each router hop to the destination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Traceroute', true, 1), ('B', 'Route', false, 2), ('C', 'Ifconfig', false, 3), ('D', 'Ipconfig', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The role of the packet sniffers is ____________.', null, 'A packet sniffer only listens to (copies) traffic - a passive receiver.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Passive receiver', true, 1), ('B', 'Active sender', false, 2), ('C', 'Passive sender', false, 3), ('D', 'Active receiver', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does ''Rollback'' in the following database operations do?
Some transactions ...;
commit;
Rollback;', null, 'After COMMIT there is nothing left to roll back, so ROLLBACK has no effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It undoes the transactions before commit.', false, 1), ('B', 'It has no effect on database.', true, 2), ('C', 'It clears all transactions.', false, 3), ('D', 'It redoes the transactions before commit.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the given tree structure, what is the output of postorder tree traversal?', null, 'Postorder = left, right, root: P Q N O M.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict-2018-tree.png')
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'M N P Q O', false, 1), ('B', 'Q P N O M', false, 2), ('C', 'P N Q M O', false, 3), ('D', 'P Q N O M', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What represents an ''attribute'' in a relational database?', null, 'An attribute is a column of a relation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Records', false, 1), ('B', 'Columns', true, 2), ('C', 'Rows', false, 3), ('D', 'Tables', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where do we send the IP packet whose destination is outside the local TCP/IP network segment?', null, 'Packets for other networks are sent to the default gateway (router).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'File server', false, 1), ('B', 'Firewall', false, 2), ('C', 'Default gateway', true, 3), ('D', 'DHCP server', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many NOR gates are required to make an OR gate?', null, 'One NOR gives NOT(A+B); a second NOR with both inputs tied inverts it to A+B.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', true, 1), ('B', '4', false, 2), ('C', '5', false, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''The data used during the execution of a transaction cannot be used by a second transaction until the first one is completed.'' Which of the following ACID properties is applicable?', null, 'Isolation: a transaction''s intermediate data are not visible to other transactions until it completes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Isolation', true, 1), ('B', 'Atomicity', false, 2), ('C', 'Consistency', false, 3), ('D', 'Durability', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of diagram is most common in project management software?', null, 'Gantt charts are the standard schedule view in project management software.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'System flowchart', false, 1), ('B', 'CASE tool', false, 2), ('C', 'Gantt chart', true, 3), ('D', 'Data flowchart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the output of the following Java code?
class Parent
{
    public Parent() { System.out.print("Parent "); }
}
class Child extends Parent
{
    public Child() { System.out.print("Children "); }
}
class Grandchild extends Child
{
    public Grandchild() { System.out.print("Grandchildren "); }
}
public class MainClass
{
    public static void main(String[] args)
    {
        Grandchild C = new Grandchild();
    }
}', null, 'Constructors run from the top of the hierarchy down: Parent, Children, Grandchildren.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parent Children Grandchildren', true, 1), ('B', 'Grandchildren Children Parent', false, 2), ('C', 'Grandchildren', false, 3), ('D', 'Children Grandchildren', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The simplified Boolean expression ((A+B)'' + C)'' = __________.', null, '((A+B)'' + C)'' = (A+B)C'' = AC'' + BC'' (De Morgan).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AB + C''', false, 1), ('B', 'A'' + B'' + C''', false, 2), ('C', 'AC'' + BC''', true, 3), ('D', 'C'' + AB', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which layer of OSI model does repeater operate?', null, 'A repeater regenerates signals at the physical layer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data link layer', false, 1), ('B', 'Physical layer', true, 2), ('C', 'Transport layer', false, 3), ('D', 'Network layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is also referred as a set of physical addresses?', null, 'In Mano''s terms the set of physical addresses (locations) is the memory space; virtual addresses form the address space.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Disk space', false, 1), ('B', 'Address space', false, 2), ('C', 'Locations', false, 3), ('D', 'Memory space', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The proxy server keeps the copies of _____________.', null, 'A proxy (web cache) keeps copies of responses to recent requests.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Current requests', false, 1), ('B', 'Recent requests', true, 2), ('C', 'Incomplete requests', false, 3), ('D', 'Received Requests', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the octal equivalent of hexadecimal (B5A)?', null, 'B5A = 1011 0101 1010 = 101 101 011 010 = 5532 (octal).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5235', false, 1), ('B', '5325', false, 2), ('C', '5532', true, 3), ('D', '5523', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the prefix expression of given infix expression: (X+Y)*(Z+W)?', null, 'Prefix: operator before operands: * (+XY) (+ZW) = *+XY+ZW.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '+XY*ZW+', false, 1), ('B', '+XY+ZW*', false, 2), ('C', 'XY+ZW+*', false, 3), ('D', '*+XY+ZW', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a relation schema R= (A, B, C, D, E) with functional dependencies: {A→B, A→C, CD→E, B→D, E→A}, which of the following functional dependencies is NOT implied?', null, 'BD+ = {B, D} (no FD derives A or C from B and D), so BD -> AD is not implied; the others follow from the FDs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BC→CD', false, 1), ('B', 'AC→AD', false, 2), ('C', 'CD→AE', false, 3), ('D', 'BD→AD', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. To enhance the security of the networks and systems of an organisation, network engineers are expected to ensure the highest level of security. With respect to their responsibilities, answer the following questions.
a) What are the methods used to secure Wi-Fi access points? (2 marks)
b) How do subnets help to improve the security of the network, and when do we use them? (2 marks)
c) Do you think that a standalone computer system is secure? (1 mark)', 'a) Securing Wi-Fi access points: use WPA2 or WPA3 encryption (never WEP or open networks) with a strong passphrase, or WPA2/3-Enterprise (802.1X with a RADIUS server) so each user logs in individually; change the default administrator username and password and default SSID; keep the access point firmware updated; disable WPS and remote management; put guests on a separate SSID/ VLAN isolated from the internal network; optionally MAC address filtering and hiding the SSID (weak on their own); place APs and set power so coverage does not leak far outside the building; monitor for rogue access points.
b) Subnetting divides one large network into smaller logical networks (separate broadcast domains). Traffic between subnets must go through a router or Layer-3 firewall where access control lists and firewall rules can allow only needed traffic. So an infected or compromised machine in one subnet cannot easily reach others, broadcasts and sniffing are limited to the segment, and sensitive systems (servers, finance, management) can be isolated. We use subnets (often with VLANs) when the network has different departments or user types (staff, guests, servers, IoT/ printers), when it grows large, or when different security levels are needed.
c) No, not completely. A standalone computer is safe from network attacks, but it can still be compromised through physical access and theft, infected USB drives or CDs, insiders and weak or shared passwords, unpatched software, and data loss from hardware failure if there are no backups. It needs physical security, strong authentication, encryption, antivirus and backups.', null, '[{"point": "a) Any four, 0.5 each: WPA2/ WPA3 encryption (not WEP), strong passphrase or WPA-Enterprise 802.1X with RADIUS, change default admin password/ SSID, update firmware, disable WPS, MAC filtering, separate guest network/ VLAN, reduce signal power/ placement, disable remote admin (2)", "marks": 2}, {"point": "b) Subnets split a network into smaller segments/ broadcast domains so traffic between them passes a router/ firewall with ACLs; attacks and malware are contained; sensitive groups (servers, finance) isolated; used when departments/ user types/ guest and server zones need separation or the network grows (2)", "marks": 2}, {"point": "c) Not fully secure: no network attacks, but still physical theft, insider misuse, USB-borne malware, weak passwords, no backups/ hardware failure (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Write the SQL statements for the queries using the relation schemas below.
employee (employee_name, street, city)
works (employee_name, company_name, salary)
company (company_name, city)
a) Find the names, streets and cities of residence of all employees who work for "Bank of Bhutan" and earn a salary of more than Nu 10,000. (2.5 marks)
b) Find the names of all employees who live in the same city as the company for which they work. (2.5 marks)', 'a) SELECT e.employee_name, e.street, e.city
FROM employee e
JOIN works w ON w.employee_name = e.employee_name
WHERE w.company_name = ''Bank of Bhutan''
  AND w.salary > 10000;
b) SELECT e.employee_name
FROM employee e
JOIN works w ON w.employee_name = e.employee_name
JOIN company c ON c.company_name = w.company_name
WHERE e.city = c.city;
(Equivalent forms with FROM employee, works, company and the join conditions in WHERE, or with IN sub-queries, earn full marks.)', null, '[{"point": "a) Join employee and works on employee_name; WHERE company_name = ''Bank of Bhutan'' AND salary > 10000; select name, street, city (2.5)", "marks": 2.5}, {"point": "b) Join employee, works and company (on employee_name and company_name) WHERE employee.city = company.city (2.5)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. You are given the following processes, all arriving at time 0 in the order shown.
Process | Burst time (ms) | Priority
P1 | 10 | 3
P2 | 1 | 1
P3 | 2 | 4
P4 | 1 | 5
P5 | 5 | 2
a) Calculate the average waiting time of the processes in the given order (first-come, first-served), without using priority. (2.5 marks)
b) Calculate the average waiting time of the processes using the priority (a lower number means a higher priority). (2.5 marks)', 'a) FCFS - Gantt chart: P1 0-10 | P2 10-11 | P3 11-13 | P4 13-14 | P5 14-19.
Waiting times: P1 = 0, P2 = 10, P3 = 11, P4 = 13, P5 = 14; total = 48 ms.
Average waiting time = 48 / 5 = 9.6 ms.
b) Non-preemptive priority (1 = highest) - Gantt chart: P2 0-1 | P5 1-6 | P1 6-16 | P3 16-18 | P4 18-19.
Waiting times: P2 = 0, P5 = 1, P1 = 6, P3 = 16, P4 = 18; total = 41 ms.
Average waiting time = 41 / 5 = 8.2 ms.
(Since all processes arrive at time 0, preemptive and non-preemptive priority give the same result.)', null, '[{"point": "a) FCFS order P1, P2, P3, P4, P5: waiting times 0, 10, 11, 13, 14 = 48; average 9.6 ms (Gantt chart shown) (2.5)", "marks": 2.5}, {"point": "b) Priority order P2, P5, P1, P3, P4: waiting times P2 0, P5 1, P1 6, P3 16, P4 18 = 41; average 8.2 ms (2.5)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Compare open source software and proprietary software. (5 marks)', 'Open source software (OSS) is software whose source code is published under a licence (e.g. GPL, MIT, Apache) that lets anyone use, study, modify and redistribute it - e.g. Linux, LibreOffice, Firefox, MySQL/ PostgreSQL, Moodle. Proprietary (closed source) software is owned by a person or company that keeps the source code secret and allows use only under a restrictive licence, usually for a fee - e.g. Microsoft Windows and Office, Adobe Photoshop, Oracle Database.
Comparison:
1. Cost - OSS is usually free of licence fees (costs are for support, training and integration); proprietary software needs purchase or subscription licences.
2. Source code and customisation - OSS can be inspected and modified to suit local needs (e.g. Dzongkha localisation); proprietary code cannot be changed, only configured.
3. Support - OSS relies on community forums or paid third-party support; proprietary software comes with vendor support, warranties and SLAs.
4. Security - OSS code is open to review by many people, so flaws can be found and fixed quickly, but patching depends on the community/ user; proprietary security depends on the vendor (''security through obscurity'') and fixes come on the vendor''s schedule.
5. Vendor lock-in and flexibility - OSS uses open standards and avoids lock-in; proprietary software may tie users to one vendor''s formats and upgrade cycles.
6. Usability and compatibility - proprietary products are often more polished, with better documentation and hardware/ software compatibility; some OSS needs more technical skill.
Choice depends on total cost of ownership, support needs, skills available and security requirements.', null, '[{"point": "Definitions: open source - source code freely available to view, modify and redistribute under an OSI licence (GPL, MIT, Apache); proprietary - owned by a company, source closed, used under a restrictive licence (1)", "marks": 1}, {"point": "Any four comparisons, 1 each: cost/ licence fees; access to and modification of source code; support (community vs vendor/ SLA); security and transparency; customisation and vendor lock-in; usability/ compatibility and documentation; examples (Linux, LibreOffice, MySQL vs Windows, MS Office, Oracle) (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Hospital Database System
The objective of this case study is to design and develop a simple Hospital Database System (HDBS) for a new regional hospital in one of the Dzongkhags. The database should maintain the records of the various departments and doctors in the hospital. It should also maintain records of patients visiting the hospital, the diagnosis and check-up of patients done by doctors, the patients admitted into hospital, and patients discharged or referred to the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) in Thimphu.
Description: The new regional hospital has many departments such as Emergency, Pathology, Gynaecology, Dental, ENT, ICU, Blood Bank, Operation Theatre, Laboratory, Anaesthetics and MRI. There is also an Out-Patient Department (OPD), where patients are registered and sent to the concerned doctor for diagnosis of their ailments. According to the ailments, doctors either prescribe medicine or admit the patients in the concerned departments for further diagnosis and treatment. After the treatment, the patients are either discharged or referred to the Thimphu hospital in serious cases.
During the initial requirements gathering, the following information and processes are documented:
- The hospital consists of various departments, with their name, location and facilities available.
- The doctors'' information is required, such as name, CID, qualification, gender, phone number and address, and the department they are associated with.
- When patients visit the hospital, at the registration counter the patient''s information such as CID, name, age, gender, address, phone number, entry date and the name of the referred doctor is recorded on the prescription form. After registration, patients are directed to the concerned doctor for check-up.
- During the check-up on a particular day, the referred doctor conducts diagnosis and provides treatment. The doctor also indicates the status of the patient, based on which the patient needs admission into hospital or goes home with medical prescriptions.
- If admitted into hospital, additional information is recorded, which includes department, room, date of admission, diagnosis, treatment, doctors under whom the treatments are done, and nurse(s) assigned. Finally, based on diagnosis, treatment and condition of the patient, the patient is either discharged or referred to JDWNRH. If discharged, the information recorded includes treatments, prescribed medicines, date of discharge and follow-up advice, if any. Likewise, if referred, the additional information recorded is the date of referral, diagnosis, treatment and condition of the patient.

1. In the given requirements of the HDBS, study the processes of a patient visiting the hospital to receive medical services. Based on the processes you identify, draw a complete process flow diagram. (8 marks)', 'Drawing (flowchart, top to bottom): Start → Patient arrives at hospital → OPD registration counter: record CID, name, age, gender, address, phone, entry date and referred doctor (data store: Patient/ Registration) → Patient sent to the referred doctor → Doctor''s check-up: diagnosis and treatment, status recorded (data store: Check-up) → Decision ''Admission needed?''
- No → Doctor gives prescription → Patient goes home → End.
- Yes → Admission: record department, room, admission date, diagnosis, treating doctor(s) and assigned nurse(s) (data store: Admission) → Treatment in ward → Decision ''Condition allows discharge?''
  - Yes → Discharge: record treatments, prescribed medicines, discharge date, follow-up advice → End.
  - No (serious) → Referral to JDWNRH: record referral date, diagnosis, treatment and condition → End.
Use standard symbols: ovals for start/ end, rectangles for processes, diamonds for decisions, document/ cylinder symbols for records.', null, '[{"point": "Start/ end symbols and correct flowchart symbols (process, decision, data/ document)", "marks": 2}, {"point": "Processes in order: arrive - OPD registration (record details, assign doctor) - check-up/ diagnosis by doctor - decision admit?", "marks": 3}, {"point": "Branches: not admitted - prescription, go home; admitted - record admission (department, room, doctor, nurse), treatment - decision discharge or refer - record discharge details (medicines, follow-up) or referral details to JDWNRH - end", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Hospital Database System
The objective of this case study is to design and develop a simple Hospital Database System (HDBS) for a new regional hospital in one of the Dzongkhags. The database should maintain the records of the various departments and doctors in the hospital. It should also maintain records of patients visiting the hospital, the diagnosis and check-up of patients done by doctors, the patients admitted into hospital, and patients discharged or referred to the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) in Thimphu.
Description: The new regional hospital has many departments such as Emergency, Pathology, Gynaecology, Dental, ENT, ICU, Blood Bank, Operation Theatre, Laboratory, Anaesthetics and MRI. There is also an Out-Patient Department (OPD), where patients are registered and sent to the concerned doctor for diagnosis of their ailments. According to the ailments, doctors either prescribe medicine or admit the patients in the concerned departments for further diagnosis and treatment. After the treatment, the patients are either discharged or referred to the Thimphu hospital in serious cases.
During the initial requirements gathering, the following information and processes are documented:
- The hospital consists of various departments, with their name, location and facilities available.
- The doctors'' information is required, such as name, CID, qualification, gender, phone number and address, and the department they are associated with.
- When patients visit the hospital, at the registration counter the patient''s information such as CID, name, age, gender, address, phone number, entry date and the name of the referred doctor is recorded on the prescription form. After registration, patients are directed to the concerned doctor for check-up.
- During the check-up on a particular day, the referred doctor conducts diagnosis and provides treatment. The doctor also indicates the status of the patient, based on which the patient needs admission into hospital or goes home with medical prescriptions.
- If admitted into hospital, additional information is recorded, which includes department, room, date of admission, diagnosis, treatment, doctors under whom the treatments are done, and nurse(s) assigned. Finally, based on diagnosis, treatment and condition of the patient, the patient is either discharged or referred to JDWNRH. If discharged, the information recorded includes treatments, prescribed medicines, date of discharge and follow-up advice, if any. Likewise, if referred, the additional information recorded is the date of referral, diagnosis, treatment and condition of the patient.

2. To build a database for the HDBS, it is important to model the database.
(i) What is an E-R model? Identify all the entities of the database given in the requirements. (2 marks)
(ii) Provide a complete E-R diagram with entities, attributes, relationships and primary keys to model the database. (10 marks)
(iii) In your E-R model, if Doctor-Patient has a many-to-many relationship, how can you implement such a relationship in the database design? Explain with an example. (5 marks) (17 marks)', '(i) An Entity-Relationship (E-R) model is a high-level conceptual data model that describes the data of a system as entities (things about which data are kept), their attributes, and the relationships between them, usually drawn as an E-R diagram (rectangles for entities, ovals for attributes, diamonds for relationships, with cardinalities). Entities in the HDBS: Department, Doctor, Patient, Check-up (visit/ consultation), Admission, Nurse, Discharge and Referral (Room and Prescription/ Medicine may also be modelled).
(ii) E-R diagram (drawn) - entities with primary keys:
Department (dept_id PK, name, location, facilities)
Doctor (doctor_cid PK, name, qualification, gender, phone, address, dept_id FK)
Nurse (nurse_id PK, name, gender, phone, dept_id FK)
Patient (patient_cid PK, name, age/ date of birth, gender, address, phone)
Checkup (checkup_id PK, patient_cid FK, doctor_cid FK, entry_date, checkup_date, diagnosis, treatment, prescription, status)
Admission (admission_id PK, patient_cid FK, dept_id FK, room_no, admission_date, diagnosis, treatment)
Admission_Doctor (admission_id, doctor_cid) and Admission_Nurse (admission_id, nurse_id)
Discharge (admission_id PK/FK, discharge_date, treatments, medicines, follow_up_advice)
Referral (admission_id PK/FK, referral_date, diagnosis, treatment, condition, referred_to = JDWNRH)
Relationships: Department 1 - N Doctor (works in) and 1 - N Nurse; Doctor M - N Patient (examines, through Checkup); Patient 1 - N Admission; Department 1 - N Admission (admitted to); Admission M - N Doctor (treated by) and M - N Nurse (cared for by); Admission 1 - 0..1 Discharge and 1 - 0..1 Referral (each admission ends in either a discharge or a referral).
(iii) A relational database cannot store a many-to-many relationship directly. It is broken into two one-to-many relationships with an associative (junction) table that contains the primary keys of both entities as foreign keys; together (often with the date) they form the primary key, and attributes of the relationship are stored there. Example:
Doctor(doctor_cid PK, name ...), Patient(patient_cid PK, name ...),
Checkup(doctor_cid FK, patient_cid FK, checkup_date, diagnosis, treatment, status, PRIMARY KEY (doctor_cid, patient_cid, checkup_date)).
Rows: (D101 Dr Sonam, P1234 Karma, 2018-10-01, fever ...), (D102 Dr Kezang, P1234 Karma, 2018-10-03 ...), (D102 Dr Kezang, P3445 Wangmo, 2018-10-03 ...) - one patient sees many doctors and one doctor sees many patients.', null, '[{"point": "(i) E-R model: conceptual data model showing entities, attributes and relationships (Chen); entities Department, Doctor, Patient, Nurse, Check-up/ Visit, Admission, Discharge, Referral (Room, Medicine/ Prescription optional) (2)", "marks": 2}, {"point": "(ii) Entities with attributes and primary keys underlined (Department dept_id, name, location, facilities; Doctor CID, name, qualification, gender, phone, address; Patient CID, name, age, gender, address, phone; Nurse; Admission; Discharge; Referral) (4)", "marks": 4}, {"point": "(ii) Relationships with cardinalities: Department 1-N Doctor; Doctor M-N Patient via Check-up; Patient 1-N Admission; Admission N-1 Department; Admission M-N Nurse; Admission M-N Doctor; Admission 1-0..1 Discharge/ Referral (6)", "marks": 6}, {"point": "(iii) Resolve M:N with an associative (junction) table holding both primary keys as foreign keys, composite/ surrogate primary key, plus relationship attributes; example Checkup(doctor_cid, patient_cid, checkup_date, diagnosis, treatment, status) with sample rows (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 17,
    1836, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 10.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Hospital Database System
The objective of this case study is to design and develop a simple Hospital Database System (HDBS) for a new regional hospital in one of the Dzongkhags. The database should maintain the records of the various departments and doctors in the hospital. It should also maintain records of patients visiting the hospital, the diagnosis and check-up of patients done by doctors, the patients admitted into hospital, and patients discharged or referred to the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) in Thimphu.
Description: The new regional hospital has many departments such as Emergency, Pathology, Gynaecology, Dental, ENT, ICU, Blood Bank, Operation Theatre, Laboratory, Anaesthetics and MRI. There is also an Out-Patient Department (OPD), where patients are registered and sent to the concerned doctor for diagnosis of their ailments. According to the ailments, doctors either prescribe medicine or admit the patients in the concerned departments for further diagnosis and treatment. After the treatment, the patients are either discharged or referred to the Thimphu hospital in serious cases.
During the initial requirements gathering, the following information and processes are documented:
- The hospital consists of various departments, with their name, location and facilities available.
- The doctors'' information is required, such as name, CID, qualification, gender, phone number and address, and the department they are associated with.
- When patients visit the hospital, at the registration counter the patient''s information such as CID, name, age, gender, address, phone number, entry date and the name of the referred doctor is recorded on the prescription form. After registration, patients are directed to the concerned doctor for check-up.
- During the check-up on a particular day, the referred doctor conducts diagnosis and provides treatment. The doctor also indicates the status of the patient, based on which the patient needs admission into hospital or goes home with medical prescriptions.
- If admitted into hospital, additional information is recorded, which includes department, room, date of admission, diagnosis, treatment, doctors under whom the treatments are done, and nurse(s) assigned. Finally, based on diagnosis, treatment and condition of the patient, the patient is either discharged or referred to JDWNRH. If discharged, the information recorded includes treatments, prescribed medicines, date of discharge and follow-up advice, if any. Likewise, if referred, the additional information recorded is the date of referral, diagnosis, treatment and condition of the patient.

3. While gathering the requirements of the HDBS, you came across the following data in the patient registration book.
CID | Patient Name | Age | Gender | Doctors referred
1234 | Karma | 18 | Male | Dr. Sonam, Dr. Kezang
3445 | Wangmo | 65 | Female | Dr. Kezang
1249 | Dechen | 34 | Female | Dr. Kezang, Dr. Pema, Dr. Arun
4578 | Karma | 25 | Female | Dr. Pema
3120 | Dorji | 55 | Male | Dr. Sonam, Dr. Dechen
Normalise the table into Third Normal Form (3NF). (8 marks)', 'Unnormalised: ''Doctors referred'' holds several values in one cell (repeating group).
1NF - make every value atomic: one row per patient and doctor:
(1234, Karma, 18, Male, Dr. Sonam), (1234, Karma, 18, Male, Dr. Kezang), (3445, Wangmo, 65, Female, Dr. Kezang), (1249, Dechen, 34, Female, Dr. Kezang), (1249, Dechen, 34, Female, Dr. Pema), (1249, Dechen, 34, Female, Dr. Arun), (4578, Karma, 25, Female, Dr. Pema), (3120, Dorji, 55, Male, Dr. Sonam), (3120, Dorji, 55, Male, Dr. Dechen). Primary key = (CID, Doctor).
2NF - Name, Age and Gender depend only on CID (part of the key), a partial dependency. Move them out:
Patient (CID PK, PatientName, Age, Gender)
PatientDoctor (CID FK, DoctorID FK, PK (CID, DoctorID))
and give doctors their own table with an ID, since names may repeat or change:
Doctor (DoctorID PK, DoctorName) - D1 Dr. Sonam, D2 Dr. Kezang, D3 Dr. Pema, D4 Dr. Arun, D5 Dr. Dechen.
3NF - no non-key attribute depends on another non-key attribute in any table (Age, Name, Gender depend only on CID; DoctorName only on DoctorID), so the design is in 3NF. (Storing date of birth instead of age is better, as age changes.)
Final tables:
Patient: (1234, Karma, 18, Male), (3445, Wangmo, 65, Female), (1249, Dechen, 34, Female), (4578, Karma, 25, Female), (3120, Dorji, 55, Male)
Doctor: (D1, Dr. Sonam), (D2, Dr. Kezang), (D3, Dr. Pema), (D4, Dr. Arun), (D5, Dr. Dechen)
PatientDoctor: (1234, D1), (1234, D2), (3445, D2), (1249, D2), (1249, D3), (1249, D4), (4578, D3), (3120, D1), (3120, D5).
Note: two patients are named Karma, which shows why CID, not the name, must be the key.', null, '[{"point": "1NF: ''Doctors referred'' is multi-valued - split into one row per patient-doctor pair (atomic values), key (CID, Doctor) (3)", "marks": 3}, {"point": "2NF: remove partial dependency - patient details depend only on CID: Patient(CID, Name, Age, Gender); Doctor(DoctorID, DoctorName); Referral(CID, DoctorID) (3)", "marks": 3}, {"point": "3NF: no transitive dependencies; final tables with keys and sample data; note the same name Karma with different CIDs shows why CID is the key (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Hospital Database System
The objective of this case study is to design and develop a simple Hospital Database System (HDBS) for a new regional hospital in one of the Dzongkhags. The database should maintain the records of the various departments and doctors in the hospital. It should also maintain records of patients visiting the hospital, the diagnosis and check-up of patients done by doctors, the patients admitted into hospital, and patients discharged or referred to the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) in Thimphu.
Description: The new regional hospital has many departments such as Emergency, Pathology, Gynaecology, Dental, ENT, ICU, Blood Bank, Operation Theatre, Laboratory, Anaesthetics and MRI. There is also an Out-Patient Department (OPD), where patients are registered and sent to the concerned doctor for diagnosis of their ailments. According to the ailments, doctors either prescribe medicine or admit the patients in the concerned departments for further diagnosis and treatment. After the treatment, the patients are either discharged or referred to the Thimphu hospital in serious cases.
During the initial requirements gathering, the following information and processes are documented:
- The hospital consists of various departments, with their name, location and facilities available.
- The doctors'' information is required, such as name, CID, qualification, gender, phone number and address, and the department they are associated with.
- When patients visit the hospital, at the registration counter the patient''s information such as CID, name, age, gender, address, phone number, entry date and the name of the referred doctor is recorded on the prescription form. After registration, patients are directed to the concerned doctor for check-up.
- During the check-up on a particular day, the referred doctor conducts diagnosis and provides treatment. The doctor also indicates the status of the patient, based on which the patient needs admission into hospital or goes home with medical prescriptions.
- If admitted into hospital, additional information is recorded, which includes department, room, date of admission, diagnosis, treatment, doctors under whom the treatments are done, and nurse(s) assigned. Finally, based on diagnosis, treatment and condition of the patient, the patient is either discharged or referred to JDWNRH. If discharged, the information recorded includes treatments, prescribed medicines, date of discharge and follow-up advice, if any. Likewise, if referred, the additional information recorded is the date of referral, diagnosis, treatment and condition of the patient.

4. To design and develop the system, you are required to make some prototypes.
(i) What is a prototype? Provide one simple prototype of a user interface for any one component of the HDBS. (2 marks)
(ii) What are the benefits of prototyping during system design? (3 marks) (5 marks)', '(i) A prototype is an early, simplified working model or mock-up of a system (or part of it, such as a screen) built quickly to show users how it will look and work, so that requirements can be checked and refined before full development.
Example (drawn) - OPD Patient Registration screen: title ''Patient Registration''; fields: CID, Name, Date of birth/ Age, Gender (drop-down), Address (Village, Gewog, Dzongkhag), Phone number, Entry date (auto-filled), Referred doctor (drop-down by department); buttons: Search by CID, Save, Clear, Print prescription form.
(ii) Benefits: users see and try the system early, so requirements are clarified and validated; missing or wrong functions are found early, when changes are cheap; users are involved and give feedback, improving usability and acceptance; reduces the risk and cost of building the wrong system; improves communication between users and developers; can help estimate effort and test design ideas.', null, '[{"point": "(i) Prototype: early working model/ mock-up of the system or screen to show and test requirements with users; sketch of a screen (e.g. patient registration form with fields and buttons) (2)", "marks": 2}, {"point": "(ii) Any three: clarifies and validates requirements, early user feedback and involvement, finds errors/ missing functions early, reduces cost and risk of failure, improves usability, better communication between users and developers (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Hospital Database System
The objective of this case study is to design and develop a simple Hospital Database System (HDBS) for a new regional hospital in one of the Dzongkhags. The database should maintain the records of the various departments and doctors in the hospital. It should also maintain records of patients visiting the hospital, the diagnosis and check-up of patients done by doctors, the patients admitted into hospital, and patients discharged or referred to the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) in Thimphu.
Description: The new regional hospital has many departments such as Emergency, Pathology, Gynaecology, Dental, ENT, ICU, Blood Bank, Operation Theatre, Laboratory, Anaesthetics and MRI. There is also an Out-Patient Department (OPD), where patients are registered and sent to the concerned doctor for diagnosis of their ailments. According to the ailments, doctors either prescribe medicine or admit the patients in the concerned departments for further diagnosis and treatment. After the treatment, the patients are either discharged or referred to the Thimphu hospital in serious cases.
During the initial requirements gathering, the following information and processes are documented:
- The hospital consists of various departments, with their name, location and facilities available.
- The doctors'' information is required, such as name, CID, qualification, gender, phone number and address, and the department they are associated with.
- When patients visit the hospital, at the registration counter the patient''s information such as CID, name, age, gender, address, phone number, entry date and the name of the referred doctor is recorded on the prescription form. After registration, patients are directed to the concerned doctor for check-up.
- During the check-up on a particular day, the referred doctor conducts diagnosis and provides treatment. The doctor also indicates the status of the patient, based on which the patient needs admission into hospital or goes home with medical prescriptions.
- If admitted into hospital, additional information is recorded, which includes department, room, date of admission, diagnosis, treatment, doctors under whom the treatments are done, and nurse(s) assigned. Finally, based on diagnosis, treatment and condition of the patient, the patient is either discharged or referred to JDWNRH. If discharged, the information recorded includes treatments, prescribed medicines, date of discharge and follow-up advice, if any. Likewise, if referred, the additional information recorded is the date of referral, diagnosis, treatment and condition of the patient.

5. For the development of the HDBS:
(i) Provide some non-functional requirements of the system and explain them briefly. (5 marks)
(ii) Explain briefly some technologies and tools you would use to develop the HDBS. (2 marks) (7 marks)', '(i) Non-functional requirements (how well the system works):
1. Performance - registration and patient search should respond within about 2-3 seconds, even at busy OPD hours.
2. Availability and reliability - the system must run 24 x 7 (emergency) with minimal downtime, with UPS and server redundancy.
3. Security and privacy - patient records are confidential: role-based access (registration clerk, doctor, nurse, admin), strong passwords, encryption, audit logs of who viewed or changed records.
4. Usability - simple interface needing little training, usable by staff with basic computer skills; clear forms and error messages.
5. Scalability - able to handle growing numbers of patients, departments and users without redesign.
6. Backup and recovery - daily backups, off-site copies and a tested recovery plan.
7. Maintainability and interoperability - modular design, documentation, and ability to exchange data with JDWNRH for referrals.
(ii) Technologies and tools: a web-based three-tier application - front end HTML5, CSS, JavaScript (e.g. Bootstrap, React or Angular); back end PHP (Laravel), Java (Spring), Python (Django) or Node.js; database MySQL or PostgreSQL (or Oracle/ SQL Server); web server Apache/ Nginx on Linux; development tools - an IDE (VS Code, Eclipse), Git for version control, UML/ ER modelling tools (draw.io, StarUML, MySQL Workbench), and testing tools.', null, '[{"point": "(i) Any five, 1 each, explained for HDBS: performance/ response time, availability/ reliability 24x7, security and privacy of patient data (access control, encryption, audit), usability (Dzongkha/ English, minimal training), scalability, maintainability, backup and recovery, interoperability with JDWNRH/ ePIS, legal compliance (5)", "marks": 5}, {"point": "(ii) Sensible stack: front end (HTML/CSS/JavaScript, React/ Angular), back end (PHP/ Laravel, Java/ Spring, Python/ Django, Node.js), DBMS (MySQL/ PostgreSQL/ Oracle), tools (IDE, Git, UML/ ER tools, web server, testing) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Hospital Database System
The objective of this case study is to design and develop a simple Hospital Database System (HDBS) for a new regional hospital in one of the Dzongkhags. The database should maintain the records of the various departments and doctors in the hospital. It should also maintain records of patients visiting the hospital, the diagnosis and check-up of patients done by doctors, the patients admitted into hospital, and patients discharged or referred to the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) in Thimphu.
Description: The new regional hospital has many departments such as Emergency, Pathology, Gynaecology, Dental, ENT, ICU, Blood Bank, Operation Theatre, Laboratory, Anaesthetics and MRI. There is also an Out-Patient Department (OPD), where patients are registered and sent to the concerned doctor for diagnosis of their ailments. According to the ailments, doctors either prescribe medicine or admit the patients in the concerned departments for further diagnosis and treatment. After the treatment, the patients are either discharged or referred to the Thimphu hospital in serious cases.
During the initial requirements gathering, the following information and processes are documented:
- The hospital consists of various departments, with their name, location and facilities available.
- The doctors'' information is required, such as name, CID, qualification, gender, phone number and address, and the department they are associated with.
- When patients visit the hospital, at the registration counter the patient''s information such as CID, name, age, gender, address, phone number, entry date and the name of the referred doctor is recorded on the prescription form. After registration, patients are directed to the concerned doctor for check-up.
- During the check-up on a particular day, the referred doctor conducts diagnosis and provides treatment. The doctor also indicates the status of the patient, based on which the patient needs admission into hospital or goes home with medical prescriptions.
- If admitted into hospital, additional information is recorded, which includes department, room, date of admission, diagnosis, treatment, doctors under whom the treatments are done, and nurse(s) assigned. Finally, based on diagnosis, treatment and condition of the patient, the patient is either discharged or referred to JDWNRH. If discharged, the information recorded includes treatments, prescribed medicines, date of discharge and follow-up advice, if any. Likewise, if referred, the additional information recorded is the date of referral, diagnosis, treatment and condition of the patient.

6. How do the project management triple constraints of ''time, cost and scope'' of a system development project impact each other? (5 marks)', 'The triple constraint (iron triangle) says that the scope (what is delivered), time (schedule) and cost (budget) of a project are linked, with quality in the centre: a change in one forces a change in at least one of the others, or quality suffers.
- Scope vs time and cost: if the hospital adds new requirements (e.g. pharmacy and billing modules - scope creep), the project needs more time and/ or more money.
- Time vs cost and scope: if the deadline is brought forward (e.g. the hospital opens earlier), more developers or overtime are needed (higher cost - ''crashing''), or some features must be dropped or postponed.
- Cost vs time and scope: if the budget is cut, either fewer features are delivered or the work takes longer with a smaller team.
- If all three are fixed and something changes, quality falls (less testing, more defects).
So the project manager must balance them, agree priorities with stakeholders and use change control to approve scope changes together with their time and cost effects.', null, '[{"point": "Explains the triangle: the three are linked and quality sits in the middle; changing one forces a change in at least one other (1)", "marks": 1}, {"point": "Scope increase (scope creep) needs more time and/ or cost (1.5)", "marks": 1.5}, {"point": "Shorter time (deadline) needs more cost (crashing, more staff) or reduced scope; budget cut needs reduced scope or longer time (1.5)", "marks": 1.5}, {"point": "Example from HDBS and the need for change control/ trade-offs (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case1', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network design for the RCSC secretariat
The Royal Civil Service Commission (RCSC) has planned to build its new secretariat building in the 12th Five Year Plan. There are six divisions and five service sections as per the organisational structure. In the new building, they plan to segregate the sections and divisions into various logical groups to provide ease of management and better security. RCSC also provides online services such as the Civil Service Information System (CSIS), Individual Work Plan (IWP) and Managing for Excellence (MaX) system to civil servants within its purview. They also plan to use appropriate technologies as per the requirements to minimise the number of servers used to provide those online services. Furthermore, RCSC encourages sharing of common resources like printers, scanners and photocopiers. All users are authenticated with their unique employee ID to access the network and services of RCSC.

1. Design the network topology diagram for the planned secretariat building as per the requirements, adopting international best practices. You are provided with the IP block 172.33.32.0/21. (10 marks)', 'Diagram (drawn): ISP/ GovNet and internet links (two for redundancy) → edge router → firewall (with DMZ for the public-facing CSIS, IWP and MaX web front ends) → redundant core/ distribution Layer-3 switches → access switches on each floor (PoE) → PCs, IP phones, wireless access points; a server farm (virtualisation hosts with the application and database servers, AD/ LDAP + RADIUS for employee-ID authentication, DNS, DHCP, file/ print server) connected to the core; shared network printers, scanners and photocopiers in their own VLAN; WLAN controller; management/ monitoring station.
Logical groups (VLANs): one VLAN per division (6) and per service section (5), or grouped by floor/ function; plus Servers, DMZ, Printers, Staff Wi-Fi, Guest Wi-Fi and Management.
IP plan (172.33.32.0/21 = 172.33.32.0 - 172.33.39.255, 2,046 hosts), for example:
VLAN 10-15, divisions 1-6: 172.33.32.0/26, .32.64/26, .32.128/26, .32.192/26, .33.0/26, .33.64/26 (62 hosts each, gateway = first address);
VLAN 20-24, sections 1-5: 172.33.33.128/26, .33.192/26, .34.0/26, .34.64/26, .34.128/26;
Servers 172.33.35.0/27; DMZ 172.33.35.32/28; Printers/ scanners 172.33.35.64/27; Management 172.33.35.96/27;
Staff Wi-Fi 172.33.36.0/23; Guest Wi-Fi 172.33.38.0/24 (internet only); 172.33.39.0/24 spare for growth.
Inter-VLAN routing on the core switch, with ACLs/ firewall rules between groups; public services exposed only through the DMZ and NAT.', null, '[{"point": "Hierarchical design: internet/ ISP (GovNet), edge router, firewall, DMZ for public services, core/ distribution switches, access switches, wireless APs/ controller, server farm, shared printers/ scanners, authentication server (AD/ RADIUS) (4)", "marks": 4}, {"point": "VLANs/ logical groups: 6 divisions + 5 sections (or grouped), servers, printers, Wi-Fi staff, guest, management (2)", "marks": 2}, {"point": "IP plan from 172.33.32.0/21 (172.33.32.0-172.33.39.255): sensible subnets per VLAN with masks and gateways, no overlap, spare space (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network design for the RCSC secretariat
The Royal Civil Service Commission (RCSC) has planned to build its new secretariat building in the 12th Five Year Plan. There are six divisions and five service sections as per the organisational structure. In the new building, they plan to segregate the sections and divisions into various logical groups to provide ease of management and better security. RCSC also provides online services such as the Civil Service Information System (CSIS), Individual Work Plan (IWP) and Managing for Excellence (MaX) system to civil servants within its purview. They also plan to use appropriate technologies as per the requirements to minimise the number of servers used to provide those online services. Furthermore, RCSC encourages sharing of common resources like printers, scanners and photocopiers. All users are authenticated with their unique employee ID to access the network and services of RCSC.

2. Based on your judgement, which network topology is most suitable and efficient for the RCSC network? (5 marks)', 'A hierarchical (extended/ tree) star topology is most suitable: each floor''s end devices connect in a star to access switches, the access switches connect in a star to redundant distribution/ core switches, and the core switches and firewall/ routers are linked in a partial mesh for redundancy.
Reasons: it is the standard best-practice campus design; easy to install, manage and expand (add a switch or floor without disturbing others); a fault in one cable or device affects only that device or segment, and faults are easy to isolate; it supports VLAN segregation of divisions and sections and central security policies; dedicated links give good performance; and redundancy at the core removes single points of failure for the shared servers and services.', null, '[{"point": "Choice: hierarchical (extended) star - star at access layer, core/ distribution with redundant links (partial mesh at core) (2)", "marks": 2}, {"point": "Justification: easy to manage and expand, a cable/ device failure affects one node, easy troubleshooting, supports VLAN segregation, performance; redundancy at core (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network design for the RCSC secretariat
The Royal Civil Service Commission (RCSC) has planned to build its new secretariat building in the 12th Five Year Plan. There are six divisions and five service sections as per the organisational structure. In the new building, they plan to segregate the sections and divisions into various logical groups to provide ease of management and better security. RCSC also provides online services such as the Civil Service Information System (CSIS), Individual Work Plan (IWP) and Managing for Excellence (MaX) system to civil servants within its purview. They also plan to use appropriate technologies as per the requirements to minimise the number of servers used to provide those online services. Furthermore, RCSC encourages sharing of common resources like printers, scanners and photocopiers. All users are authenticated with their unique employee ID to access the network and services of RCSC.

3. In order to minimise the number of servers used to deploy the online services, what would be the appropriate choice of technology? Give reasons for your choice. (5 marks)', 'Server virtualisation (and/ or a private cloud): a few powerful physical servers run a hypervisor (e.g. VMware ESXi, Microsoft Hyper-V, KVM/ Proxmox) that hosts many virtual machines - one each for CSIS, IWP, MaX, databases, AD, DNS and so on - ideally with shared storage; containers (Docker/ Kubernetes) can consolidate further. Alternatively the services can be hosted in the government data centre/ cloud.
Reasons: many services run on a few hosts (consolidation), so less hardware, power, cooling and space; better use of CPU and memory that would otherwise sit idle; each service remains isolated in its own VM; new servers can be created in minutes from templates; snapshots and backups are easy; high availability and live migration keep services running during hardware failure or maintenance; central management lowers administration effort and total cost.', null, '[{"point": "Choice: server virtualisation (hypervisor such as VMware ESXi, Hyper-V, KVM/ Proxmox) and/ or containers; or private/ government cloud (GovNet data centre/ hosting) (2)", "marks": 2}, {"point": "Reasons: consolidation of many services on few hosts, lower hardware, power, cooling and space costs, better utilisation, isolation of services, quick provisioning, snapshots/ backup, high availability and live migration, easier management (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network design for the RCSC secretariat
The Royal Civil Service Commission (RCSC) has planned to build its new secretariat building in the 12th Five Year Plan. There are six divisions and five service sections as per the organisational structure. In the new building, they plan to segregate the sections and divisions into various logical groups to provide ease of management and better security. RCSC also provides online services such as the Civil Service Information System (CSIS), Individual Work Plan (IWP) and Managing for Excellence (MaX) system to civil servants within its purview. They also plan to use appropriate technologies as per the requirements to minimise the number of servers used to provide those online services. Furthermore, RCSC encourages sharing of common resources like printers, scanners and photocopiers. All users are authenticated with their unique employee ID to access the network and services of RCSC.

4. For the mobility of users with end devices such as mobile phones and personal digital assistants (PDAs), the secretariat plans to deploy a very efficient Wi-Fi network.
(i) Explain the primary design considerations for the wireless LAN. (5 marks)
(ii) Discuss the various types of security protocols used to provide centralised access into networks. (5 marks)
(iii) Differentiate between licensed and unlicensed wireless frequency bands. (5 marks) (15 marks)', '(i) Design considerations for the WLAN: a site survey (predictive and physical) to plan coverage of all floors, considering walls and building materials; capacity - number of users and devices per area and the applications used, so enough APs are planned (design for capacity, not just coverage); AP placement and power levels to avoid gaps and overlap; channel planning - non-overlapping channels 1, 6 and 11 in 2.4 GHz and more channels in 5 GHz, avoiding interference from other networks and devices; choice of standard (802.11ac/ ax, dual-band) and client support; seamless roaming using a wireless LAN controller or cloud management; separate SSIDs mapped to VLANs (staff, guest); PoE switches and cabling; strong security and authentication with employee IDs; bandwidth/ QoS limits; scalability and monitoring.
(ii) Centralised access (AAA - authentication, authorisation, accounting) protocols:
- IEEE 802.1X - port-based network access control on wired ports and Wi-Fi; the switch/ AP passes the user''s credentials to an authentication server.
- EAP methods (EAP-TLS with certificates, PEAP/ EAP-TTLS with username and password) carried by 802.1X.
- RADIUS - the common AAA protocol between APs/ switches/ VPN and a central server (e.g. Microsoft NPS, FreeRADIUS) which checks credentials against Active Directory/ LDAP (employee IDs); UDP-based, encrypts only the password.
- TACACS+ - Cisco AAA protocol mainly for administrator access to network devices; TCP-based, encrypts the whole payload and separates authentication, authorisation and accounting.
- Diameter - successor of RADIUS used in mobile networks; Kerberos/ LDAP for directory-based single sign-on.
- WPA2/ WPA3-Enterprise uses 802.1X/ RADIUS so each user has individual credentials instead of a shared password; NAC can also check device health.
(iii) Licensed bands are frequencies allocated by the national regulator (in Bhutan, BICMA) to one operator for exclusive use, usually for a fee - e.g. cellular 4G/ 5G bands and point-to-point microwave links; they are protected from interference, allow higher power and give predictable quality, but are costly and need permission. Unlicensed bands (ISM/ U-NII) such as 2.4 GHz and 5 GHz (also 6 GHz in some countries) can be used by anyone without a licence, provided equipment meets power and technical limits - e.g. Wi-Fi, Bluetooth, Zigbee; they are free and quick to deploy but are shared, so interference and congestion are possible and quality is not guaranteed.', null, '[{"point": "(i) Site survey and coverage, capacity/ user density, AP placement, channel planning (non-overlapping 1/6/11 in 2.4 GHz, 5 GHz), standards (802.11n/ac/ax), interference, PoE and cabling, controller/ roaming, SSIDs/ VLANs (staff, guest), security, scalability (5)", "marks": 5}, {"point": "(ii) AAA: RADIUS, TACACS+, Diameter, 802.1X/ EAP (EAP-TLS, PEAP), WPA2/ WPA3-Enterprise, Kerberos/ LDAP-AD, NAC - each briefly explained (5)", "marks": 5}, {"point": "(iii) Licensed: exclusive use assigned by regulator (BICMA in Bhutan) for a fee, protected from interference, e.g. mobile/ cellular, microwave links; unlicensed: free shared ISM bands (2.4 GHz, 5 GHz), no licence but power limits, interference possible, e.g. Wi-Fi, Bluetooth (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network design for the RCSC secretariat
The Royal Civil Service Commission (RCSC) has planned to build its new secretariat building in the 12th Five Year Plan. There are six divisions and five service sections as per the organisational structure. In the new building, they plan to segregate the sections and divisions into various logical groups to provide ease of management and better security. RCSC also provides online services such as the Civil Service Information System (CSIS), Individual Work Plan (IWP) and Managing for Excellence (MaX) system to civil servants within its purview. They also plan to use appropriate technologies as per the requirements to minimise the number of servers used to provide those online services. Furthermore, RCSC encourages sharing of common resources like printers, scanners and photocopiers. All users are authenticated with their unique employee ID to access the network and services of RCSC.

5. People visiting the RCSC office may need to access the network and online services. Should RCSC allow free access to its network? Justify your answer with relevant techniques and associated risks. (5 marks)', 'RCSC should not give visitors free, open access to its internal network, but it can offer controlled guest access. Online services such as CSIS, IWP and MaX are meant to be reached over the internet (through the DMZ) with user login, so visitors do not need to be on the internal LAN.
Techniques: a separate guest SSID mapped to an isolated guest VLAN that can reach only the internet (and public services), blocked from internal subnets by firewall ACLs; a captive portal with registration, vouchers or OTP via mobile number, and acceptance of terms of use; WPA2/ WPA3 or time-limited credentials; client isolation so guests cannot see each other; bandwidth and time limits; content filtering; logging of sessions for accountability; NAC for any wired visitor ports.
Risks of free, open access: visitors'' infected devices spreading malware; unauthorised access to confidential HR data and servers; eavesdropping on unencrypted traffic; rogue devices or access points; bandwidth misuse slowing work; and illegal activity being traced to RCSC''s public IP address.', null, '[{"point": "Position: not open access to the internal network; provide controlled guest access (1)", "marks": 1}, {"point": "Techniques: separate guest SSID/ VLAN isolated from internal network, internet only, captive portal with registration/ vouchers/ OTP, bandwidth limits, client isolation, time limits, firewall rules, logging; public services accessed over internet/ DMZ (2)", "marks": 2}, {"point": "Risks of free access: malware spread, unauthorised access to data and systems, eavesdropping, rogue devices, misuse of bandwidth, illegal activity traced to RCSC (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network design for the RCSC secretariat
The Royal Civil Service Commission (RCSC) has planned to build its new secretariat building in the 12th Five Year Plan. There are six divisions and five service sections as per the organisational structure. In the new building, they plan to segregate the sections and divisions into various logical groups to provide ease of management and better security. RCSC also provides online services such as the Civil Service Information System (CSIS), Individual Work Plan (IWP) and Managing for Excellence (MaX) system to civil servants within its purview. They also plan to use appropriate technologies as per the requirements to minimise the number of servers used to provide those online services. Furthermore, RCSC encourages sharing of common resources like printers, scanners and photocopiers. All users are authenticated with their unique employee ID to access the network and services of RCSC.

6. Describe some of the techniques used in network security testing. (5 marks)', '1. Network scanning and port scanning (e.g. Nmap) - discover live hosts, open ports and running services, and find unauthorised devices.
2. Vulnerability scanning (e.g. Nessus, OpenVAS) - automatically check systems against databases of known vulnerabilities and misconfigurations, and report missing patches.
3. Penetration testing (e.g. Metasploit, Burp Suite for web applications) - ethical hackers actively try to exploit weaknesses to show real impact; black-box, white-box or grey-box.
4. Password cracking/ auditing (e.g. John the Ripper, Hashcat) - test the strength of password policies.
5. Wireless security testing (e.g. Aircrack-ng, Kismet) - find rogue APs and weak encryption.
6. Packet sniffing and traffic analysis (Wireshark) - detect clear-text credentials and unusual traffic.
7. Log review and configuration audits of firewalls, routers and servers against benchmarks (e.g. CIS).
8. Social engineering tests (phishing simulations) and checking IDS/ IPS and incident response.
Results are documented and used to fix weaknesses, then retested.', null, '[{"point": "Any five, 1 each: network scanning/ port scanning (Nmap), vulnerability scanning (Nessus, OpenVAS), penetration testing (Metasploit; black/ white/ grey box), password cracking/ auditing, wireless security testing (Aircrack-ng), log review/ configuration audit, packet sniffing (Wireshark), social engineering/ phishing tests, file integrity checking, war dialling/ IDS testing", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case2', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network design for the RCSC secretariat
The Royal Civil Service Commission (RCSC) has planned to build its new secretariat building in the 12th Five Year Plan. There are six divisions and five service sections as per the organisational structure. In the new building, they plan to segregate the sections and divisions into various logical groups to provide ease of management and better security. RCSC also provides online services such as the Civil Service Information System (CSIS), Individual Work Plan (IWP) and Managing for Excellence (MaX) system to civil servants within its purview. They also plan to use appropriate technologies as per the requirements to minimise the number of servers used to provide those online services. Furthermore, RCSC encourages sharing of common resources like printers, scanners and photocopiers. All users are authenticated with their unique employee ID to access the network and services of RCSC.

7. With changes in technology and some system requirements, RCSC also plans to deploy IPv6 addressing along with the existing IPv4 addressing in its new network. What mechanisms are followed to deploy IPv6 along with IPv4? (5 marks)', 'Three main transition (co-existence) mechanisms:
1. Dual stack - every router, switch interface, server and host runs both IPv4 and IPv6 protocol stacks with both kinds of address; applications use IPv6 when the destination supports it (DNS AAAA records) and IPv4 otherwise. It is the simplest and most recommended method for a new network such as the RCSC building, but needs both address plans and routing for both.
2. Tunnelling - IPv6 packets are encapsulated inside IPv4 packets to cross parts of the network (or ISP) that support only IPv4: manual 6in4 and GRE tunnels, automatic 6to4, ISATAP inside organisations, Teredo through NAT; 6rd for ISPs.
3. Translation - converts between IPv6 and IPv4 so that IPv6-only hosts can reach IPv4-only services and vice versa: NAT64 with DNS64, SIIT, (older NAT-PT), and application-level proxies/ gateways.
In practice RCSC would run dual stack internally, use tunnelling only where an upstream link lacks IPv6, and translation where needed.', null, '[{"point": "Dual stack: devices run IPv4 and IPv6 at the same time; preferred, most common (2)", "marks": 2}, {"point": "Tunnelling: IPv6 packets carried inside IPv4 (6in4 manual tunnels, 6to4, Teredo, ISATAP, GRE) across IPv4-only networks (1.5)", "marks": 1.5}, {"point": "Translation: NAT64/ DNS64, NAT-PT, SIIT, proxies, so IPv6-only hosts can talk to IPv4-only hosts (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, ICT", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2018-case2', 7, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'FTP uses separate TCP connections for control and for data. Which port does the FTP control connection use by default?', null, 'FTP control uses TCP port 21; active-mode data uses port 20; 22 is SSH and 23 is Telnet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21', true, 1), ('B', '23', false, 2), ('C', '22', false, 3), ('D', '20', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How long is an IPv6 address?', null, 'An IPv6 address is 128 bits, written as eight groups of four hexadecimal digits; IPv4 is 32 bits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '256 bits', false, 1), ('B', '128 bits', true, 2), ('C', '32 bits', false, 3), ('D', '64 bits', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which HTML tag creates a hyperlink to another page?', null, 'The anchor tag <a href="..."> creates a hyperlink; <link> connects external resources such as stylesheets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '<url>', false, 1), ('B', '<href>', false, 2), ('C', '<a>', true, 3), ('D', '<link>', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;
