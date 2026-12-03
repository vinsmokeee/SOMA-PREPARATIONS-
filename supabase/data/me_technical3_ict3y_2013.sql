-- ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are TRUE about First Come First Served (FCFS) scheduling EXCEPT:', null, 'Internal or external priorities belong to priority scheduling; FCFS serves processes in arrival order from a FIFO queue, often with long average waits (convoy effect).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Average waiting time is generally long', false, 1), ('B', 'It is managed by a FIFO queue', false, 2), ('C', 'The process that requests the CPU first is allocated the CPU first', false, 3), ('D', 'Priority can be defined internally or externally', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which technique was introduced because a single job could not keep both the CPU and I/O devices busy?', null, 'Multiprogramming keeps several jobs in memory so the CPU switches to another job when one waits for I/O, keeping the CPU and devices busy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Multitasking', false, 1), ('B', 'Multiprocessing', false, 2), ('C', 'Multithreading', false, 3), ('D', 'Multiprogramming', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The minimum expression of AB''D + ABD'' + B''D'' is: (B'' means NOT B.)', null, 'The terms cover minterms 0, 2, 8, 9, 10, 11, 12 and 14; the K-map groups are B''D'' (corners), AD'' and AB'', so f = B''D'' + AD'' + AB''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'B''D + AD + AB''', false, 1), ('B', 'B''D'' + AD'' + AB''', true, 2), ('C', 'B''D'' + AD'' + A''B''', false, 3), ('D', 'BD + AD'' + A''B''', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What will be the output of the following C code? (Assume an int takes 2 bytes, as in Turbo C.)
#include <stdio.h>
void main()
{
    int arr[][3] = { {1, 2}, {3, 4, 5}, {5} };
    printf("%d %d %d", sizeof(arr), arr[0][2], arr[1][2]);
}', null, 'arr has 3 rows of 3 ints = 9 x 2 bytes = 18; arr[0][2] is not initialised in the list, so it is 0; arr[1][2] = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 0 5', true, 1), ('B', '6 1 5', false, 2), ('C', '18 1 5', false, 3), ('D', '6 0 4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The equivalent postfix expression of the following expression is:
(A - B) / ((D + E) * F)', null, '(A - B) -> AB-; (D + E) * F -> DE+F*; dividing gives AB-DE+F*/.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AB+D+F*/', false, 1), ('B', 'AB-DE-F*/', false, 2), ('C', 'AB-DE+F*/', true, 3), ('D', 'AB+DE+F*/', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Recursive procedures are implemented by which of the following data structures?', null, 'Each recursive call pushes its return address and local variables on the (call) stack, popped in reverse order.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Linked lists', false, 1), ('B', 'Stacks', true, 2), ('C', 'Strings', false, 3), ('D', 'Queues', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Digital signalling, bidirectional transmission and bus topologies are the characteristics of which transmission technique used in coaxial cable?', null, 'Baseband coaxial cable carries digital signals in both directions on a bus (as in classic Ethernet); broadband uses analog signals and is one-way per channel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Broadband', false, 1), ('B', 'Baseband', true, 2), ('C', 'Split broadband', false, 3), ('D', 'Dual cable broadband', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Convert the IP address whose hexadecimal representation is C0A8000D:', null, 'C0 = 192, A8 = 168, 00 = 0, 0D = 13, so the address is 192.168.0.13.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '192.168.0.13', true, 1), ('B', '192.168.0.14', false, 2), ('C', '192.168.0.16', false, 3), ('D', '192.168.0.15', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Convert 1011011011110001 to hexadecimal:', null, 'Group in 4 bits: 1011 = B, 0110 = 6, 1111 = F, 0001 = 1 -> B6F1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BF61', false, 1), ('B', 'B66F', false, 2), ('C', 'BB6F', false, 3), ('D', 'B6F1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which layer of the TCP/IP model processes requests from hosts to make sure a connection is made to the appropriate port?', null, 'The transport layer uses port numbers to deliver data to the correct process (application) on the host.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Application layer', false, 1), ('B', 'Presentation layer', false, 2), ('C', 'Transport layer', true, 3), ('D', 'Physical layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which transport layer protocol is used for real-time multimedia transmission?', null, 'Real-time audio and video use UDP (often with RTP): low delay matters more than retransmitting lost packets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UDP', true, 1), ('B', 'ICMP', false, 2), ('C', 'TCP/IP', false, 3), ('D', 'TCP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Modem stands for:', null, 'Modem = modulator-demodulator: it converts digital data to an analog signal and back.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Modulator Demodulator', true, 1), ('B', 'Multiplexer Demodulator', false, 2), ('C', 'Multiplexer De-multiplexer', false, 3), ('D', 'Modulator De-multiplexer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The three-schema architecture of a DBMS is:', null, 'The ANSI/SPARC three-schema architecture has internal (physical), conceptual (logical) and external (view) levels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Single, end or multiple schema', false, 1), ('B', 'Internal, conceptual and external schema', true, 2), ('C', 'Relational, network or hierarchical schema', false, 3), ('D', 'Presentation, business and data schema', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Java, which keyword is used to inherit a class?', null, 'Java uses ''extends'' for class inheritance (class B extends A); ''implements'' is used for interfaces.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'inherit', false, 1), ('B', 'extends', true, 2), ('C', 'extend', false, 3), ('D', 'inherits', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The type of testing that does not execute the code is called:', null, 'Static testing (reviews, walkthroughs, inspections, static analysis) checks code and documents without running the program.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Static testing', true, 1), ('B', 'Referential testing', false, 2), ('C', 'Dynamic testing', false, 3), ('D', 'Manual testing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A technique used in testing modules, especially where modules are written and tested in a top-down fashion, where a few lines of code are used to substitute for subordinate modules, describes:', null, 'In top-down testing, stubs (a few lines of dummy code) stand in for subordinate modules not yet written: stub testing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Module testing', false, 1), ('B', 'Top-down testing', false, 2), ('C', 'Black box testing', false, 3), ('D', 'Stub testing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Light bends as it enters a different medium - this process is known as:', null, 'Refraction is the bending of light when it passes from one medium into another, because its speed changes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Interference', false, 1), ('B', 'Diffraction', false, 2), ('C', 'Refraction', true, 3), ('D', 'Reflection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Intensity of sound at a point is _______________ its distance from the source.', null, 'Sound spreads over a sphere of area 4 pi r squared, so intensity follows the inverse square law.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Directly proportional to', false, 1), ('B', 'Inversely proportional to', false, 2), ('C', 'Inversely proportional to the square of', true, 3), ('D', 'Directly proportional to the square of', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The circuit used to store one bit of data is known as:', null, 'A flip-flop is a bistable circuit that stores one bit (0 or 1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Flip-flop', true, 1), ('B', 'Encoder', false, 2), ('C', 'Decoder', false, 3), ('D', 'Series circuit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cache memory of 1K words uses direct mapping with a block size of 4 words. How many blocks can the cache accommodate?', null, 'Number of blocks (lines) = cache size / block size = 1024 / 4 = 256.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1024 blocks', false, 1), ('B', '256 blocks', true, 2), ('C', '128 blocks', false, 3), ('D', '512 blocks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Block or buffer caches are used to:', null, 'A block (buffer) cache keeps recently used disk blocks in main memory, reducing slow disk accesses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase the capacity of main memory', false, 1), ('B', 'Improve disk performance', true, 2), ('C', 'Handle interrupts', false, 3), ('D', 'Speed up main memory read operations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum number of points that can be displayed without overlap on a CRT is referred to as:', null, 'Resolution is the maximum number of points (pixels) a CRT can show without overlap.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Refraction', false, 1), ('B', 'Refractive index', false, 2), ('C', 'Resolution', true, 3), ('D', 'Index of refraction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the difference between XML and HTML?', null, 'XML was designed to store and exchange data with user-defined tags; HTML displays data with predefined tags.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'XML is used for exchanging data, HTML is not', true, 1), ('B', 'All of the above', false, 2), ('C', 'HTML can have user-defined tags, XML cannot', false, 3), ('D', 'HTML is used for exchanging data, XML is not', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the equation of the line which goes through the point (1, 2) and is parallel to the line through the points (0, 1) and (-2, 7).', null, 'Slope = (7 - 1)/(-2 - 0) = -3; through (1, 2): y - 2 = -3(x - 1), so y = -3x + 5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'y = -3x - 5', false, 1), ('B', 'y = 3x - 5', false, 2), ('C', 'y = 3x + 5', false, 3), ('D', 'y = -3x + 5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. In Java:
a) What does the final keyword mean in front of (i) a variable, (ii) a method and (iii) a class? (3 marks)
b) Give any two differences between an applet and an application. (2 marks)', 'a) The final keyword:
(i) final variable - the variable can be assigned only once; after that its value cannot change, so it acts as a constant (e.g. final double PI = 3.14159;). A final reference cannot be made to point to another object.
(ii) final method - the method cannot be overridden in a subclass, so its behaviour is fixed for all subclasses.
(iii) final class - the class cannot be extended (no subclass can inherit from it), e.g. java.lang.String.
b) Differences between an applet and an application:
1. Running - an applet is a small program embedded in a web page and run by a browser or the appletviewer; an application is a stand-alone program run directly on the JVM (java MyApp).
2. Entry point - an application starts at public static void main(String[] args); an applet has no main() and is controlled by its life-cycle methods init(), start(), paint(), stop() and destroy().
3. Structure - an applet must extend java.applet.Applet (or javax.swing.JApplet); an application need not extend any special class.
4. Security - an applet runs in a sandbox and cannot normally read or write local files or start programs; an application has full access to the system.
(Note: applets are deprecated and modern browsers no longer run them.)', null, '[{"point": "a) Variable: its value cannot be changed once assigned - a constant (1)", "marks": 1}, {"point": "a) Method: it cannot be overridden by a subclass (1)", "marks": 1}, {"point": "a) Class: it cannot be extended/ inherited, e.g. String (1)", "marks": 1}, {"point": "b) Any two (1 each): applet runs inside a web browser/ applet viewer, application runs on its own on the JVM; applet has no main() and uses the life-cycle methods init(), start(), stop(), destroy(), application starts at main(); applet extends Applet/ JApplet; applet runs in a security sandbox (no local file access), application has full access (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. For the following table named EMPLOYEE, write SQL queries to get the desired results.
employee_id | last_name | salary | department_id
123 | Dorji | 13,000 | 4
124 | Lhamo | 12,250 | 23
125 | Choden | 17,000 | 34
126 | Lhamo | 12,670 | 22
a) Display the employee ID, last name, salary and salary increased by 15.5% (expressed as a whole number) for each employee. Label the column New Salary. Also write another SQL query to get the maximum salary. (2 marks)
b) Create a query to display the unique last names from the EMPLOYEE table. (1 mark)
c) Display the last name and department ID of all employees in departments 23 and 22 in alphabetical order. Write another SQL query to delete the employees whose department_id is less than 27 and greater than 20. (2 marks)', 'a) SELECT employee_id, last_name, salary, ROUND(salary * 1.155, 0) AS "New Salary"
FROM employee;
(15.5% more = salary x 1.155; ROUND(..., 0) gives a whole number: 15015, 14149, 19635, 14634.)
SELECT MAX(salary) AS max_salary FROM employee;   -- returns 17000
b) SELECT DISTINCT last_name FROM employee;   -- Dorji, Lhamo, Choden (Lhamo shown once)
c) SELECT last_name, department_id
FROM employee
WHERE department_id IN (22, 23)    -- or department_id = 22 OR department_id = 23
ORDER BY last_name ASC;
DELETE FROM employee
WHERE department_id > 20 AND department_id < 27;   -- removes employees 124 (dept 23) and 126 (dept 22)', null, '[{"point": "a) SELECT employee_id, last_name, salary, ROUND(salary * 1.155, 0) AS \"New Salary\" FROM employee; (1)", "marks": 1}, {"point": "a) SELECT MAX(salary) FROM employee; (1)", "marks": 1}, {"point": "b) SELECT DISTINCT last_name FROM employee; (1)", "marks": 1}, {"point": "c) SELECT last_name, department_id FROM employee WHERE department_id IN (22, 23) ORDER BY last_name; (1)", "marks": 1}, {"point": "c) DELETE FROM employee WHERE department_id > 20 AND department_id < 27; (or BETWEEN 21 AND 26) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. In searching:
a) Briefly explain the concept of linear search and binary search. (2 marks)
b) Specify what type of search will be used to search (i) a sorted array (1/2 mark) and (ii) an unsorted array (1/2 mark). (1 mark)
c) For linear search, if there are n elements in the array, what is the time complexity for the best, worst and average case? Also write down the time complexity of binary search for n elements. (2 marks)', 'a) Linear (sequential) search starts at the first element and compares each element with the key, one after another, until the key is found or the end of the list is reached. It needs no ordering of the data.
Binary search works only on a sorted list. It compares the key with the middle element: if equal, the search ends; if the key is smaller, it searches the left half, otherwise the right half. Each step halves the remaining list until the key is found or no elements remain.
b) (i) Sorted array - binary search (much faster). (ii) Unsorted array - linear search (binary search needs sorted data).
c) Linear search with n elements: best case O(1) (key is the first element); worst case O(n) (key is last or absent, n comparisons); average case O(n) (about n/2 comparisons).
Binary search with n elements: O(log2 n) in the worst and average case (best case O(1) when the key is the middle element).', null, '[{"point": "a) Linear search: checks each element in turn from the start until the key is found or the list ends; works on any list (1)", "marks": 1}, {"point": "a) Binary search: on a sorted list, compares the key with the middle element and discards the half that cannot contain it, repeating until found or empty (1)", "marks": 1}, {"point": "b) (i) Sorted array: binary search (0.5)", "marks": 0.5}, {"point": "b) (ii) Unsorted array: linear search (0.5)", "marks": 0.5}, {"point": "c) Linear search: best O(1), worst O(n), average O(n) (about n/2 comparisons) (1.5)", "marks": 1.5}, {"point": "c) Binary search: O(log n) (worst and average; best O(1)) (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. In networking:
a) What is the size of an IP address and a MAC address in bits? Which protocol uses CSMA/CD? What is the purpose of ARP? (3 marks)
b) State the class of address (A, B or C) of the following IP addresses: (i) 46.39.42.05 (1 mark) (ii) 128.64.32.16 (1 mark) (2 marks)', 'a) An IPv4 address is 32 bits long (four octets); an IPv6 address is 128 bits. A MAC (hardware) address is 48 bits (six bytes, e.g. 00-1A-2B-3C-4D-5E).
CSMA/CD (Carrier Sense Multiple Access with Collision Detection) is the access method of Ethernet (IEEE 802.3) on shared, half-duplex LANs.
ARP (Address Resolution Protocol) maps a known IP address to the MAC address of a device on the same local network: the sender broadcasts an ARP request ''who has this IP?'' and the owner replies with its MAC address, which is stored in the ARP cache so frames can be delivered.
b) (i) 46.39.42.05 - the first octet 46 lies in 1-126 (first bit 0), so it is a Class A address.
(ii) 128.64.32.16 - the first octet 128 lies in 128-191 (first bits 10), so it is a Class B address.', null, '[{"point": "a) IPv4 address 32 bits (IPv6 128 bits); MAC address 48 bits (1)", "marks": 1}, {"point": "a) CSMA/CD is used by Ethernet (IEEE 802.3, wired/ half-duplex LAN) (1)", "marks": 1}, {"point": "a) ARP (Address Resolution Protocol) finds the MAC (physical) address of a host from its known IP address on the local network (1)", "marks": 1}, {"point": "b) (i) 46.39.42.05: first octet 46 is in 1-126, so Class A (1)", "marks": 1}, {"point": "b) (ii) 128.64.32.16: first octet 128 is in 128-191, so Class B (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Passenger Reservation System
Assume that ABC Bus Company has approached you for computerising their bus reservation system for various destinations originating from Thimphu. The Company currently has about 50 buses spread over 15 routes operating from Thimphu to various places. Of them, 25 are standard, 15 are semi-luxury, and the remaining are super deluxe buses. The seating capacities are 40, 30 and 20 respectively.
The Company would like to have at least one week advance reservation. The details required to be provided by the passenger would be date of journey, starting point, destination, number of seats (half or full), concession required, if any, route number, and departure time of the service. If seats are available, your system should be able to provide enquiry services in a variety of ways to help the passenger take a decision. The following are some of the questions that could be asked by the customer:
- What are the route numbers? Which buses halt at the place requested by the passenger either as a final destination or as an intermediate point?
- Whether seats are available by the same route number but at a different departure time.
- Whether seats are available by a different route number on the same day.
- The earliest date on which seats are available for a place by a given route number.
- The cost of travel by various categories of buses (namely standard, deluxe, etc.) to a destination by various routes.
Two seats are reserved for VIPs and/or emergency quota. However, if nobody turns up for them up to half an hour before the departure, the seats are allotted to those in the waiting list according to priority. Concessions are given to students during the winter vacation: they need to pay only 50% of the actual fare. Employees of ABC Company and their eligible family members may travel free once a year by producing the appropriate identity cards. Your system must verify that the total distance travelled by such a person does not exceed 3000 km. Seats are not allowed for half ticket but a seat may be allotted for half tickets issued.
Your system should provide a facility for cancellation. 10% of the fare shall be forfeited if the cancellation is done at least two days prior to the journey. 20% shall be forfeited if the cancellation is done one day prior to the journey but not more than two days, 25% if cancelled 8 hours before and 40% for less than half an hour and up to half an hour after departure of the bus. In all other cases the full amount is forfeited. The reservation fee of Nu. 5 is always non-refundable. A journey can be postponed or advanced, subject to availability of seats by the same route, at most once at no extra cost.
Your system would have to maintain a database of the various routes originating from Thimphu and the fare by each of them for various categories of buses to various destinations. Frequently the Corporation revises the fares and your system should accommodate this. Assume that more than one counter is simultaneously active for reservation/ cancellation.

1. Create a Level 1 logical data flow diagram for the above reservation system. (10 marks)', 'Level 1 logical DFD (drawn with Gane and Sarson or Yourdon symbols). It explodes the single process of the context diagram into the main logical processes; it shows what is done, not who or how.
External entities: Passenger; Company employee/ family member (free travel); Booking counter (clerk acting for the passenger); Management (fare revision, reports).
Data stores: D1 Routes and stops; D2 Buses and schedules (bus number, category, capacity, departure times); D3 Fares (route, destination, category, fare, effective date); D4 Reservations (ticket, seats, status); D5 Passengers/ employee travel record (km used this year, free trip used); D6 Waiting list; D7 Payments and refunds.
Processes and flows:
1.0 Handle enquiry - Passenger -> enquiry (destination, date, route, time) -> 1.0; 1.0 reads D1, D2, D3, D4 -> availability, alternative times/ routes, earliest date, fares -> Passenger.
2.0 Make reservation - booking request (date, start, destination, seats full/ half, concession, route, time) -> 2.0; checks seat availability in D4 and the 7-day advance limit; applies concession (student 50% in winter vacation; employee free travel - checks D5: once a year and total distance not over 3000 km); writes reservation to D4, payment to D7, updates D5 -> ticket/ receipt -> Passenger; if full -> entry to D6 waiting list.
3.0 Cancel reservation - cancellation request (ticket number) -> 3.0; reads D4 and departure time; computes forfeit (10%/ 20%/ 25%/ 40%/ 100% + Nu. 5 fee) -> refund -> Passenger; updates D4 and D7; freed seat -> 5.0.
4.0 Change journey - postpone/ advance request -> 4.0; checks availability on the same route and that it was not changed before; updates D4 -> amended ticket.
5.0 Allocate quota and waiting-list seats - at departure time minus 30 minutes reads unused VIP/ emergency seats from D4 and the waiting list D6 by priority -> allotment notice -> Passenger; updates D4, D6.
6.0 Maintain routes and fares - Management -> fare revision/ new route -> 6.0 -> updates D1, D2, D3 (with effective date).
7.0 Produce reports - reads D4, D7, D3 -> occupancy, collection, cancellation reports -> Management.
The level 1 diagram must balance with the context diagram (same external flows) and every process has at least one input and one output.', null, '[{"point": "External entities: Passenger/ customer, Counter clerk (or booking staff), Company employee/ family member, Management (fare revision, reports); VIP/ emergency authority optional (2)", "marks": 2}, {"point": "Processes (about 5-7, numbered 1.0, 2.0...): Handle enquiry; Make reservation (check availability, apply concession/ quota/ waiting list); Cancel reservation (refund); Postpone/ advance journey; Allot quota/ waiting-list seats; Maintain routes and fares; Produce reports (3)", "marks": 3}, {"point": "Data stores: D1 Routes/ stops, D2 Buses and schedules, D3 Fares, D4 Reservations/ seat bookings, D5 Passengers/ employees (free travel km), D6 Waiting list, D7 Cancellations/ payments (2)", "marks": 2}, {"point": "Data flows correctly named and connected (enquiry, availability, booking details, ticket, cancellation request, refund, fare changes); logical (no physical devices), balanced with the context diagram, correct Gane-Sarson/ Yourdon symbols (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Passenger Reservation System
Assume that ABC Bus Company has approached you for computerising their bus reservation system for various destinations originating from Thimphu. The Company currently has about 50 buses spread over 15 routes operating from Thimphu to various places. Of them, 25 are standard, 15 are semi-luxury, and the remaining are super deluxe buses. The seating capacities are 40, 30 and 20 respectively.
The Company would like to have at least one week advance reservation. The details required to be provided by the passenger would be date of journey, starting point, destination, number of seats (half or full), concession required, if any, route number, and departure time of the service. If seats are available, your system should be able to provide enquiry services in a variety of ways to help the passenger take a decision. The following are some of the questions that could be asked by the customer:
- What are the route numbers? Which buses halt at the place requested by the passenger either as a final destination or as an intermediate point?
- Whether seats are available by the same route number but at a different departure time.
- Whether seats are available by a different route number on the same day.
- The earliest date on which seats are available for a place by a given route number.
- The cost of travel by various categories of buses (namely standard, deluxe, etc.) to a destination by various routes.
Two seats are reserved for VIPs and/or emergency quota. However, if nobody turns up for them up to half an hour before the departure, the seats are allotted to those in the waiting list according to priority. Concessions are given to students during the winter vacation: they need to pay only 50% of the actual fare. Employees of ABC Company and their eligible family members may travel free once a year by producing the appropriate identity cards. Your system must verify that the total distance travelled by such a person does not exceed 3000 km. Seats are not allowed for half ticket but a seat may be allotted for half tickets issued.
Your system should provide a facility for cancellation. 10% of the fare shall be forfeited if the cancellation is done at least two days prior to the journey. 20% shall be forfeited if the cancellation is done one day prior to the journey but not more than two days, 25% if cancelled 8 hours before and 40% for less than half an hour and up to half an hour after departure of the bus. In all other cases the full amount is forfeited. The reservation fee of Nu. 5 is always non-refundable. A journey can be postponed or advanced, subject to availability of seats by the same route, at most once at no extra cost.
Your system would have to maintain a database of the various routes originating from Thimphu and the fare by each of them for various categories of buses to various destinations. Frequently the Corporation revises the fares and your system should accommodate this. Assume that more than one counter is simultaneously active for reservation/ cancellation.

2. Describe how logic modelling may be conducted for a process that handles cancellation of reservation. (5 marks)', 'Logic modelling shows the internal logic of a single DFD process - the conditions it tests and the actions it takes - so that programmers know exactly what the process must do. It is done with structured English, decision tables and/ or decision trees, after the process is identified on the DFD.
Steps for process 3.0 Cancel reservation:
1. Identify the inputs (ticket number, time of cancellation), the data used (fare paid, departure date/ time from Reservations) and outputs (refund, updated booking, freed seat).
2. List the conditions: hours left before departure (h) - h >= 48; 24 <= h < 48; 8 <= h < 24 (taken as the ''8 hours before'' band); -0.5 <= h < 0.5; other.
3. List the actions: forfeit 10%, 20%, 25%, 40% or 100% of the fare; always keep the Nu. 5 reservation fee; release the seat; record refund.
4. Write the logic, e.g. structured English:
READ ticket; COMPUTE h = departure time - now
IF h >= 48 hours THEN forfeit = 10% of fare
ELSE IF h >= 24 hours THEN forfeit = 20%
ELSE IF h >= 8 hours THEN forfeit = 25%
ELSE IF h >= -0.5 AND h < 0.5 THEN forfeit = 40%
ELSE forfeit = 100%
refund = fare - forfeit (the Nu. 5 reservation fee is never refunded)
MARK reservation cancelled; RELEASE seat to the waiting list; WRITE refund to Payments; PRINT refund slip.
5. Check the logic with users (it should be complete and non-overlapping - a decision table with one rule per time band makes this easy to verify) and note unclear rules, e.g. cancellations between 0.5 and 8 hours before departure, which the policy leaves to the ''all other cases'' rule.', null, '[{"point": "Logic modelling describes the internal logic (decisions and actions) of a DFD process, using structured English, decision tables and/or decision trees (1)", "marks": 1}, {"point": "Identify conditions (time of cancellation before departure: at least 2 days, 1-2 days, 8 hours, within half an hour before/ after departure, other) and actions (forfeit 10%, 20%, 25%, 40%, 100%; Nu. 5 fee non-refundable; release seat) (2)", "marks": 2}, {"point": "Shows a correct structured English or decision table/ tree for the refund rule (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Passenger Reservation System
Assume that ABC Bus Company has approached you for computerising their bus reservation system for various destinations originating from Thimphu. The Company currently has about 50 buses spread over 15 routes operating from Thimphu to various places. Of them, 25 are standard, 15 are semi-luxury, and the remaining are super deluxe buses. The seating capacities are 40, 30 and 20 respectively.
The Company would like to have at least one week advance reservation. The details required to be provided by the passenger would be date of journey, starting point, destination, number of seats (half or full), concession required, if any, route number, and departure time of the service. If seats are available, your system should be able to provide enquiry services in a variety of ways to help the passenger take a decision. The following are some of the questions that could be asked by the customer:
- What are the route numbers? Which buses halt at the place requested by the passenger either as a final destination or as an intermediate point?
- Whether seats are available by the same route number but at a different departure time.
- Whether seats are available by a different route number on the same day.
- The earliest date on which seats are available for a place by a given route number.
- The cost of travel by various categories of buses (namely standard, deluxe, etc.) to a destination by various routes.
Two seats are reserved for VIPs and/or emergency quota. However, if nobody turns up for them up to half an hour before the departure, the seats are allotted to those in the waiting list according to priority. Concessions are given to students during the winter vacation: they need to pay only 50% of the actual fare. Employees of ABC Company and their eligible family members may travel free once a year by producing the appropriate identity cards. Your system must verify that the total distance travelled by such a person does not exceed 3000 km. Seats are not allowed for half ticket but a seat may be allotted for half tickets issued.
Your system should provide a facility for cancellation. 10% of the fare shall be forfeited if the cancellation is done at least two days prior to the journey. 20% shall be forfeited if the cancellation is done one day prior to the journey but not more than two days, 25% if cancelled 8 hours before and 40% for less than half an hour and up to half an hour after departure of the bus. In all other cases the full amount is forfeited. The reservation fee of Nu. 5 is always non-refundable. A journey can be postponed or advanced, subject to availability of seats by the same route, at most once at no extra cost.
Your system would have to maintain a database of the various routes originating from Thimphu and the fare by each of them for various categories of buses to various destinations. Frequently the Corporation revises the fares and your system should accommodate this. Assume that more than one counter is simultaneously active for reservation/ cancellation.

3. Create an entity relationship diagram (ERD) for the Bus Reservation System, listing the attributes of the entities. (10 marks)', 'ERD (drawn, Chen or crow''s-foot notation). Entities and attributes (PK underlined/ marked):
- Place (place_id PK, place_name)
- Route (route_no PK, origin_place_id FK, destination_place_id FK, total_distance_km)
- Route_Stop (route_no FK, place_id FK, stop_sequence, distance_from_Thimphu_km) - resolves Route M:N Place (intermediate halts)
- Bus_Category (category_id PK, name: standard/ semi-luxury/ super deluxe, seating_capacity 40/30/20)
- Bus (bus_no PK, registration_no, category_id FK)
- Service/ Schedule (service_id PK, route_no FK, bus_no FK, departure_time)
- Fare (route_no FK, place_id FK, category_id FK, effective_from, amount; PK (route_no, place_id, category_id, effective_from)) - keeps fare history for revisions
- Passenger (passenger_id PK, name, phone, passenger_type: general/ student/ employee/ family/ VIP)
- Employee (emp_id PK, name, id_card_no, free_trip_year_used, km_travelled_this_year); Family_Member (member_id PK, emp_id FK, name, relation)
- Reservation/ Ticket (ticket_no PK, passenger_id FK, service_id FK, journey_date, from_place, to_place, seats_full, seats_half, concession_type, quota_flag, fare_amount, reservation_fee = 5, status: booked/ cancelled/ changed, changed_once, booked_at, counter_id)
- Seat_Allocation (ticket_no FK, seat_no)
- Waiting_List (wait_id PK, service_id FK, journey_date, passenger_id FK, priority)
- Cancellation (cancel_id PK, ticket_no FK, cancel_time, forfeit_percent, refund_amount)
- Counter (counter_id PK, location)
Relationships: Route 1:N Service; Bus 1:N Service; Bus_Category 1:N Bus; Route M:N Place via Route_Stop; Service 1:N Reservation; Passenger 1:N Reservation; Reservation 1:0..1 Cancellation; Service 1:N Waiting_List; Route/ Place/ Category 1:N Fare; Employee 1:N Family_Member; Counter 1:N Reservation. Derived: seats available = capacity - seats booked for a service and date.', null, '[{"point": "Main entities with key attributes: Route (route_no, origin, destination, distance), Stop/ Place (place_id, name), Bus (bus_no, category, capacity), Bus_Category, Schedule/ Service (service_id, route_no, bus_no, departure_time), Fare (route, destination, category, amount, effective_date), Passenger (passenger_id, name, type), Reservation/ Ticket (ticket_no, date of journey, seats, status, amount), Employee (emp_id, family members, km used), Cancellation/ Payment, Waiting list (5)", "marks": 5}, {"point": "Relationships with cardinality: Route 1-N Service; Bus 1-N Service; Route M-N Stop (intermediate halts with sequence/ distance); Service 1-N Reservation; Passenger 1-N Reservation; Reservation 1-0..1 Cancellation; Route/ Category 1-N Fare; Employee 1-N Family member (3)", "marks": 3}, {"point": "Correct notation: primary keys underlined, foreign keys, cardinality and participation shown (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Passenger Reservation System
Assume that ABC Bus Company has approached you for computerising their bus reservation system for various destinations originating from Thimphu. The Company currently has about 50 buses spread over 15 routes operating from Thimphu to various places. Of them, 25 are standard, 15 are semi-luxury, and the remaining are super deluxe buses. The seating capacities are 40, 30 and 20 respectively.
The Company would like to have at least one week advance reservation. The details required to be provided by the passenger would be date of journey, starting point, destination, number of seats (half or full), concession required, if any, route number, and departure time of the service. If seats are available, your system should be able to provide enquiry services in a variety of ways to help the passenger take a decision. The following are some of the questions that could be asked by the customer:
- What are the route numbers? Which buses halt at the place requested by the passenger either as a final destination or as an intermediate point?
- Whether seats are available by the same route number but at a different departure time.
- Whether seats are available by a different route number on the same day.
- The earliest date on which seats are available for a place by a given route number.
- The cost of travel by various categories of buses (namely standard, deluxe, etc.) to a destination by various routes.
Two seats are reserved for VIPs and/or emergency quota. However, if nobody turns up for them up to half an hour before the departure, the seats are allotted to those in the waiting list according to priority. Concessions are given to students during the winter vacation: they need to pay only 50% of the actual fare. Employees of ABC Company and their eligible family members may travel free once a year by producing the appropriate identity cards. Your system must verify that the total distance travelled by such a person does not exceed 3000 km. Seats are not allowed for half ticket but a seat may be allotted for half tickets issued.
Your system should provide a facility for cancellation. 10% of the fare shall be forfeited if the cancellation is done at least two days prior to the journey. 20% shall be forfeited if the cancellation is done one day prior to the journey but not more than two days, 25% if cancelled 8 hours before and 40% for less than half an hour and up to half an hour after departure of the bus. In all other cases the full amount is forfeited. The reservation fee of Nu. 5 is always non-refundable. A journey can be postponed or advanced, subject to availability of seats by the same route, at most once at no extra cost.
Your system would have to maintain a database of the various routes originating from Thimphu and the fare by each of them for various categories of buses to various destinations. Frequently the Corporation revises the fares and your system should accommodate this. Assume that more than one counter is simultaneously active for reservation/ cancellation.

4. Design database tables and populate them with likely records. (10 marks)', 'Tables (PK first, FK marked) with sample rows:
BUS_CATEGORY (category_id CHAR(2) PK, name VARCHAR(20), capacity INT)
ST | Standard | 40;  SL | Semi-luxury | 30;  SD | Super deluxe | 20
BUS (bus_no VARCHAR(10) PK, category_id FK -> BUS_CATEGORY)
BP-2-A1234 | ST;  BP-2-A5678 | SL;  BP-2-A9012 | SD
ROUTE (route_no VARCHAR(5) PK, origin VARCHAR(30), destination VARCHAR(30), distance_km INT)
R01 | Thimphu | Phuentsholing | 150;  R02 | Thimphu | Punakha | 75;  R03 | Thimphu | Trongsa | 200
ROUTE_STOP (route_no FK, stop_name, seq, km_from_origin; PK (route_no, seq))
R01 | Chhukha | 1 | 115;  R01 | Phuentsholing | 2 | 150;  R03 | Wangdue Phodrang | 1 | 70;  R03 | Trongsa | 2 | 200
SERVICE (service_id INT PK, route_no FK, bus_no FK, departure_time TIME)
101 | R01 | BP-2-A1234 | 07:00;  102 | R01 | BP-2-A9012 | 13:00;  201 | R02 | BP-2-A5678 | 08:30
FARE (route_no FK, stop_name, category_id FK, effective_from DATE, amount DECIMAL(8,2); PK (route_no, stop_name, category_id, effective_from))
R01 | Phuentsholing | ST | 2013-07-01 | 250.00;  R01 | Phuentsholing | SD | 2013-07-01 | 400.00;  R02 | Punakha | SL | 2013-07-01 | 150.00
PASSENGER (passenger_id INT PK, name, phone, type CHECK IN (''GEN'',''STU'',''EMP'',''FAM'',''VIP''))
1 | Karma Wangdi | 17xxxxxx | GEN;  2 | Sonam Yangzom | 77xxxxxx | STU;  3 | Pema Dorji (ABC staff) | 17xxxxxx | EMP
EMPLOYEE_TRAVEL (passenger_id FK PK, year, free_trip_used CHAR(1), km_used INT CHECK (km_used <= 3000))
3 | 2013 | Y | 300
RESERVATION (ticket_no INT PK, passenger_id FK, service_id FK, journey_date DATE, to_stop, seats_full INT, seats_half INT, concession, fare DECIMAL, reservation_fee DECIMAL DEFAULT 5, status CHECK IN (''BOOKED'',''CANCELLED'',''CHANGED''), changed_once CHAR(1), counter_id)
5001 | 1 | 101 | 2013-10-20 | Phuentsholing | 2 | 0 | NONE | 500.00 | 5 | BOOKED | N | C1
5002 | 2 | 101 | 2013-12-28 | Phuentsholing | 1 | 0 | STUDENT50 | 125.00 | 5 | BOOKED | N | C2
5003 | 3 | 102 | 2013-10-21 | Phuentsholing | 1 | 0 | EMP_FREE | 0.00 | 5 | BOOKED | N | C1
WAITING_LIST (wait_id PK, service_id FK, journey_date, passenger_id FK, priority INT)
CANCELLATION (cancel_id PK, ticket_no FK UNIQUE, cancel_time, forfeit_percent, refund DECIMAL)
9001 | 5001 | 2013-10-17 10:00 | 10 | 445.00   (500 - 10% = 450, less the Nu. 5 fee kept)
The design is normalised (3NF): fares are kept separately with an effective date so revisions keep history; stops are in their own table; seat availability is computed from SERVICE capacity minus booked seats, not stored.', null, '[{"point": "Tables with columns, data types, primary and foreign keys for at least Route, Bus, Service, Fare, Passenger, Reservation, Cancellation (4)", "marks": 4}, {"point": "Normalised design (no repeating groups; fares separate with effective date; stops in their own table) and constraints (capacity, status values, fee 5) (2)", "marks": 2}, {"point": "Sample records consistent with the case (Thimphu routes, bus categories 40/30/20 seats, student 50% fare, free employee trip, cancellation with forfeit) and with each other (FK values match) (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Passenger Reservation System
Assume that ABC Bus Company has approached you for computerising their bus reservation system for various destinations originating from Thimphu. The Company currently has about 50 buses spread over 15 routes operating from Thimphu to various places. Of them, 25 are standard, 15 are semi-luxury, and the remaining are super deluxe buses. The seating capacities are 40, 30 and 20 respectively.
The Company would like to have at least one week advance reservation. The details required to be provided by the passenger would be date of journey, starting point, destination, number of seats (half or full), concession required, if any, route number, and departure time of the service. If seats are available, your system should be able to provide enquiry services in a variety of ways to help the passenger take a decision. The following are some of the questions that could be asked by the customer:
- What are the route numbers? Which buses halt at the place requested by the passenger either as a final destination or as an intermediate point?
- Whether seats are available by the same route number but at a different departure time.
- Whether seats are available by a different route number on the same day.
- The earliest date on which seats are available for a place by a given route number.
- The cost of travel by various categories of buses (namely standard, deluxe, etc.) to a destination by various routes.
Two seats are reserved for VIPs and/or emergency quota. However, if nobody turns up for them up to half an hour before the departure, the seats are allotted to those in the waiting list according to priority. Concessions are given to students during the winter vacation: they need to pay only 50% of the actual fare. Employees of ABC Company and their eligible family members may travel free once a year by producing the appropriate identity cards. Your system must verify that the total distance travelled by such a person does not exceed 3000 km. Seats are not allowed for half ticket but a seat may be allotted for half tickets issued.
Your system should provide a facility for cancellation. 10% of the fare shall be forfeited if the cancellation is done at least two days prior to the journey. 20% shall be forfeited if the cancellation is done one day prior to the journey but not more than two days, 25% if cancelled 8 hours before and 40% for less than half an hour and up to half an hour after departure of the bus. In all other cases the full amount is forfeited. The reservation fee of Nu. 5 is always non-refundable. A journey can be postponed or advanced, subject to availability of seats by the same route, at most once at no extra cost.
Your system would have to maintain a database of the various routes originating from Thimphu and the fare by each of them for various categories of buses to various destinations. Frequently the Corporation revises the fares and your system should accommodate this. Assume that more than one counter is simultaneously active for reservation/ cancellation.

5. Design a user interface form that may be used by employees or their eligible family members to make a reservation. (5 marks)', 'Form (drawn) - ''ABC Bus Company: Employee Free Travel Reservation''
Section 1 Traveller: Employee ID [____] (button Verify ID card); Employee name (shown); Traveller: (o) Self ( ) Family member [drop-down of eligible family members]; Relation (shown).
Section 2 Eligibility (read-only, filled by the system): Free trip this year: Not used/ Used; Distance travelled this year: 300 km; Remaining allowance: 2700 km. If the trip is used or the distance would exceed 3000 km, a red message ''Not eligible for free travel - normal fare applies'' appears.
Section 3 Journey: Date of journey [date picker, only today to +7 days]; From [Thimphu]; To [drop-down of places]; Route no. [drop-down filtered by destination]; Departure time [drop-down]; Bus category [Standard/ Semi-luxury/ Super deluxe]; Number of seats [1]; Distance of this trip (shown).
Section 4 Availability and charges: [Check availability] button -> seats available: 12, seat no. [__]; Fare: Nu. 0.00 (free travel); Reservation fee: Nu. 5 (non-refundable).
Buttons: [Reserve] [Clear] [Print ticket] [Close]. Validation messages next to fields; required fields marked *; tab order top to bottom; the ticket number is shown after saving.', null, '[{"point": "Form fields: employee ID/ ID card number, traveller (self or family member picked from a list), date of journey (within 7 days), from/ to (drop-down by route), route number and departure time, bus category, number of seats (2)", "marks": 2}, {"point": "Displays/ validation: free-trip eligibility (once a year), km used and remaining against 3000 km, seat availability, fare shown as Nu. 0 + Nu. 5 fee; error messages (2)", "marks": 2}, {"point": "Layout and controls: title, grouped sections, buttons Check availability/ Reserve/ Cancel/ Print ticket, clear labels (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Passenger Reservation System
Assume that ABC Bus Company has approached you for computerising their bus reservation system for various destinations originating from Thimphu. The Company currently has about 50 buses spread over 15 routes operating from Thimphu to various places. Of them, 25 are standard, 15 are semi-luxury, and the remaining are super deluxe buses. The seating capacities are 40, 30 and 20 respectively.
The Company would like to have at least one week advance reservation. The details required to be provided by the passenger would be date of journey, starting point, destination, number of seats (half or full), concession required, if any, route number, and departure time of the service. If seats are available, your system should be able to provide enquiry services in a variety of ways to help the passenger take a decision. The following are some of the questions that could be asked by the customer:
- What are the route numbers? Which buses halt at the place requested by the passenger either as a final destination or as an intermediate point?
- Whether seats are available by the same route number but at a different departure time.
- Whether seats are available by a different route number on the same day.
- The earliest date on which seats are available for a place by a given route number.
- The cost of travel by various categories of buses (namely standard, deluxe, etc.) to a destination by various routes.
Two seats are reserved for VIPs and/or emergency quota. However, if nobody turns up for them up to half an hour before the departure, the seats are allotted to those in the waiting list according to priority. Concessions are given to students during the winter vacation: they need to pay only 50% of the actual fare. Employees of ABC Company and their eligible family members may travel free once a year by producing the appropriate identity cards. Your system must verify that the total distance travelled by such a person does not exceed 3000 km. Seats are not allowed for half ticket but a seat may be allotted for half tickets issued.
Your system should provide a facility for cancellation. 10% of the fare shall be forfeited if the cancellation is done at least two days prior to the journey. 20% shall be forfeited if the cancellation is done one day prior to the journey but not more than two days, 25% if cancelled 8 hours before and 40% for less than half an hour and up to half an hour after departure of the bus. In all other cases the full amount is forfeited. The reservation fee of Nu. 5 is always non-refundable. A journey can be postponed or advanced, subject to availability of seats by the same route, at most once at no extra cost.
Your system would have to maintain a database of the various routes originating from Thimphu and the fare by each of them for various categories of buses to various destinations. Frequently the Corporation revises the fares and your system should accommodate this. Assume that more than one counter is simultaneously active for reservation/ cancellation.

6. Identify some reports that may be required from the system and write sample SQL queries for one of the reports you have identified. (10 marks)', 'Reports that may be required:
1. Passenger list/ seat chart for each service and date (given to the driver/ conductor).
2. Daily and monthly collection report by counter (fares, reservation fees, cancellation forfeits).
3. Seat occupancy report by route and bus category (to plan buses and routes).
4. Cancellation and refund report.
5. Concession report - student 50% tickets in winter vacation and employee free trips with km used.
6. Waiting list and VIP/ emergency quota allotment report.
7. Current fare list by route, destination and category (after each revision).
Sample SQL - daily collection by counter for a given date:
SELECT r.counter_id,
       COUNT(*) AS tickets,
       SUM(r.fare + r.reservation_fee) AS amount_collected
FROM reservation r
WHERE CAST(r.booked_at AS DATE) = DATE ''2013-10-14''
GROUP BY r.counter_id
ORDER BY amount_collected DESC;
Sample SQL - occupancy of each service on a journey date:
SELECT s.service_id, s.route_no, s.departure_time, c.capacity,
       COALESCE(SUM(r.seats_full + r.seats_half), 0) AS seats_booked,
       c.capacity - COALESCE(SUM(r.seats_full + r.seats_half), 0) AS seats_free
FROM service s
JOIN bus b ON b.bus_no = s.bus_no
JOIN bus_category c ON c.category_id = b.category_id
LEFT JOIN reservation r ON r.service_id = s.service_id AND r.journey_date = DATE ''2013-10-20'' AND r.status = ''BOOKED''
GROUP BY s.service_id, s.route_no, s.departure_time, c.capacity
ORDER BY s.route_no, s.departure_time;', null, '[{"point": "Reports identified (any 4-5): daily passenger list/ seat chart per service; seat occupancy by route/ bus category; daily/ monthly collection (fares, fees) by counter; cancellation and refund report; concession report (students, employees free travel and km used); waiting list/ quota allotment; fare list by route and category; route-wise demand (5)", "marks": 5}, {"point": "Correct, working SQL for one report using joins, WHERE conditions, GROUP BY/ aggregate functions and ORDER BY matching the table design (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case1', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Use cases for Fitness First Health Club
Create a set of use cases for the Fitness First Health Club membership system, which is described in this case. When members join the health club, they pay a fee for a certain length of time. Most memberships are for one year, but memberships as short as two months are available. Throughout the year, the health club offers a variety of discounts on its regular membership prices (e.g. two memberships for the price of one for Valentine''s Day).
It is common for members to pay different amounts for the same length of membership. The club wants to mail out reminder letters to members asking them to renew their memberships one month before their memberships expire. Some members have become angry when asked to renew at a much higher rate than their original membership contract, so the club wants to track the price paid so that the manager can override the regular prices with special prices when members are asked to renew. The system must track these new prices so that the renewals can be processed accurately.
One of the problems in the health club industry is the high turnover rate of members. While some members remain active for many years, about half of the members do not renew their memberships. This is a major problem because the health club spends a lot on advertising to attract each new member. The manager wants the system to track each time a member comes into the club. The system will then identify the heavy users and generate a report so that the manager can ask them to renew their memberships early, perhaps offering them a reduced rate for early renewal. Likewise, the system should identify members who have not visited the club in more than a month so that the manager can call them and attempt to regenerate their interest in the club.

1. Identify the major use cases for the health club system described above, reporting the name, description, trigger and easily identified major inputs and outputs of each. (15 marks)', 'Major use cases:
1. Create membership - Description: register a new member and sell a membership for a chosen length (two months to one year) at the regular or promotional price. Trigger: a new member wants to join. Inputs: member details, membership length, promotion code (e.g. Valentine''s two-for-one), payment. Outputs: new member record, membership record with start/ end date and price paid, receipt and member card.
2. Send renewal reminders - Description: find memberships that expire in one month and mail reminder letters showing the renewal price. Trigger: time - daily/ weekly run (one month before expiry). Inputs: membership file (end dates, price paid, special price). Outputs: reminder letters, list of reminders sent.
3. Set special renewal price - Description: the manager overrides the regular price with a special price for a member (e.g. close to the original price, or a reduced early-renewal rate for heavy users). Trigger: manager decision when reviewing reminders or heavy-user report. Inputs: member, special price, valid-until date. Outputs: special price recorded on the membership.
4. Renew membership - Description: process a member''s renewal at the special price if one is recorded, otherwise the regular/ promotional price. Trigger: member arrives (or replies) to renew. Inputs: member ID, length, payment. Outputs: new membership period, receipt, updated price history.
5. Record visit - Description: log each time a member enters the club. Trigger: member arrives and swipes card/ shows ID. Inputs: member ID, date/ time. Outputs: visit record; warning if the membership has expired.
6. Produce heavy-user report - Description: list members with the most visits so the manager can offer early renewal. Trigger: end of month (or manager request). Inputs: visit log, memberships. Outputs: heavy-user report.
7. Produce inactive-member report - Description: list members with no visit in more than a month so the manager can call them. Trigger: weekly/ monthly. Inputs: visit log. Outputs: inactive-member call list.
(Also accepted: Manage promotions/ price list, as a separate use case.)', null, '[{"point": "At least five major use cases identified (about 2 marks each): Create (join) membership; Renew membership; Send renewal reminders; Record member visit (check-in); Set special/ override renewal price (and manage promotional discounts); Produce heavy-user report; Produce inactive-member (no visit for a month) report (10)", "marks": 10}, {"point": "For each: a clear description, a correct trigger (new member arrives; one month before expiry; member enters the club; end of week/ month; manager decision) and major inputs/ outputs (member details, payment, membership record, letters, visit log, reports) (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Use cases for Fitness First Health Club
Create a set of use cases for the Fitness First Health Club membership system, which is described in this case. When members join the health club, they pay a fee for a certain length of time. Most memberships are for one year, but memberships as short as two months are available. Throughout the year, the health club offers a variety of discounts on its regular membership prices (e.g. two memberships for the price of one for Valentine''s Day).
It is common for members to pay different amounts for the same length of membership. The club wants to mail out reminder letters to members asking them to renew their memberships one month before their memberships expire. Some members have become angry when asked to renew at a much higher rate than their original membership contract, so the club wants to track the price paid so that the manager can override the regular prices with special prices when members are asked to renew. The system must track these new prices so that the renewals can be processed accurately.
One of the problems in the health club industry is the high turnover rate of members. While some members remain active for many years, about half of the members do not renew their memberships. This is a major problem because the health club spends a lot on advertising to attract each new member. The manager wants the system to track each time a member comes into the club. The system will then identify the heavy users and generate a report so that the manager can ask them to renew their memberships early, perhaps offering them a reduced rate for early renewal. Likewise, the system should identify members who have not visited the club in more than a month so that the manager can call them and attempt to regenerate their interest in the club.

2. Identify the major steps within each use case by describing the major steps needed to process the inputs and produce the outputs. (15 marks)', '1. Create membership: (1) receive member details and check the member is not already registered; (2) member chooses membership length; (3) look up the regular price and any current promotion; apply the discount; (4) take payment; (5) create the member record and a membership record with start date, end date and price paid; (6) issue membership card and receipt.
2. Send renewal reminders: (1) each day/ week select memberships whose end date is one month away; (2) for each, retrieve the price paid and any special renewal price set by the manager (else the regular price); (3) produce a reminder letter with the renewal price and deadline; (4) mail the letters and record that a reminder was sent.
3. Set special renewal price: (1) manager selects the member/ membership; (2) system shows the price history and regular price; (3) manager enters the special price and how long it is valid; (4) system stores it on the membership so renewals use it.
4. Renew membership: (1) find the member; (2) system retrieves the price to charge - special price if valid, otherwise promotion or regular price; (3) member confirms the length; (4) take payment; (5) create the new membership period starting at the old end date and record the price paid; (6) print receipt.
5. Record visit: (1) member swipes card/ gives ID at the desk; (2) system finds the member and checks the membership is active; (3) records date and time of the visit; (4) if expired, shows a message so the staff can ask the member to renew.
6. Heavy-user report: (1) manager or schedule starts the report for a period; (2) count visits per member from the visit log; (3) select members above a set number of visits (e.g. 12 a month); (4) add contact details, expiry date and price paid; (5) sort by visits and print/ display.
7. Inactive-member report: (1) for each active member find the last visit date; (2) select those with no visit in more than 30 days; (3) add phone number and expiry date; (4) print the call list for the manager; (5) optionally record the outcome of the call.', null, '[{"point": "Create membership steps: get member details, check if existing, choose length and price/ promotion, take payment, create member and membership records (price paid), issue card/ receipt (3)", "marks": 3}, {"point": "Renewal reminders and special price steps: select memberships expiring in one month, look up price paid and any special price, print/ mail letters, record reminder; manager reviews and enters override price stored for renewal (3)", "marks": 3}, {"point": "Renew membership steps: find member, retrieve applicable price (special > promotion > regular), confirm length, take payment, extend end date, store new price (3)", "marks": 3}, {"point": "Record visit steps: identify member (card), check membership is active, record date/ time, alert if expired (3)", "marks": 3}, {"point": "Report steps: choose period, count visits per member, select heavy users (above threshold) or no visit in 30 days, sort, add contact details and renewal date, print/ show to manager (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Use cases for Fitness First Health Club
Create a set of use cases for the Fitness First Health Club membership system, which is described in this case. When members join the health club, they pay a fee for a certain length of time. Most memberships are for one year, but memberships as short as two months are available. Throughout the year, the health club offers a variety of discounts on its regular membership prices (e.g. two memberships for the price of one for Valentine''s Day).
It is common for members to pay different amounts for the same length of membership. The club wants to mail out reminder letters to members asking them to renew their memberships one month before their memberships expire. Some members have become angry when asked to renew at a much higher rate than their original membership contract, so the club wants to track the price paid so that the manager can override the regular prices with special prices when members are asked to renew. The system must track these new prices so that the renewals can be processed accurately.
One of the problems in the health club industry is the high turnover rate of members. While some members remain active for many years, about half of the members do not renew their memberships. This is a major problem because the health club spends a lot on advertising to attract each new member. The manager wants the system to track each time a member comes into the club. The system will then identify the heavy users and generate a report so that the manager can ask them to renew their memberships early, perhaps offering them a reduced rate for early renewal. Likewise, the system should identify members who have not visited the club in more than a month so that the manager can call them and attempt to regenerate their interest in the club.

3. Identify the elements within each step by asking how the manager knows when to do what in each step. What forms/ reports/ data are needed or produced in each step, and what happens in the absence of these forms/ reports/ data? (15 marks)', 'Elements of each step (how the manager/ staff know when to act; forms, reports and data; what happens if they are missing):
1. Create membership - Known when a prospective member comes to the desk. Needed: membership application form (name, address, phone, date of birth), current price list and promotion list, payment. Produced: member record, membership record (start, end, price paid), receipt, card. Missing: an incomplete application -> the member cannot be created (staff ask for the missing data); no promotion list -> regular price charged and the member may complain; price paid not recorded -> later renewals cannot be priced fairly.
2. Send renewal reminders - Known from the calendar: membership end dates; the system runs daily/ weekly. Needed: membership file with end dates, price paid and special prices; letter template; mailing addresses. Produced: reminder letters and a ''reminders sent'' list. Missing: no end dates -> reminders not sent and members lapse (turnover rises); no price history -> letter shows only the regular higher rate and members get angry; wrong address -> letter returned (staff update contact details).
3. Set special renewal price - Known when the manager reviews the reminder list or the heavy-user report. Needed: price history of the member, regular price list, the report. Produced: special-price record. Missing: without the report the manager does not know whom to offer special prices; if the special price is not stored, the renewal desk charges the regular price.
4. Renew membership - Known when the member comes to renew (after the letter) or is called early. Needed: member ID/ card, membership record, special price, payment. Produced: new membership period, receipt, updated price history. Missing: no special price data -> wrong price, member upset; no payment -> renewal not processed and membership expires on its end date.
5. Record visit - Known each time a member enters (card swipe at the desk). Needed: member card/ ID, membership status. Produced: visit record (member, date, time). Missing: if visits are not logged (no card, system down), the heavy-user and inactive reports are wrong; staff should log visits manually and enter them later; an expired membership is flagged for renewal.
6. Heavy-user report - Known at the end of each month (scheduled) or on request. Needed: visit log, memberships, threshold for ''heavy use''. Produced: heavy-user report. Missing: without visit data the manager cannot target loyal members for early renewal and may lose them.
7. Inactive-member report - Known weekly/ monthly. Needed: last visit date of each active member, phone numbers. Produced: call list and record of calls made. Missing: inactive members are not contacted and are likely not to renew; missing phone numbers -> a letter or e-mail is used instead.', null, '[{"point": "For each use case, how each step is known/ triggered (new member at desk, calendar date one month before expiry, card swipe, end of month schedule, report on desk) (4)", "marks": 4}, {"point": "Forms/ data needed or produced in each step named: membership application form, price list and promotion list, payment/ receipt, member and membership records with price paid, special price record, reminder letter, visit log, heavy-user and inactive-member reports (6)", "marks": 6}, {"point": "What happens when they are missing: e.g. no price paid -> renewal at wrong (high) price, angry members; no visit log -> cannot find heavy/ inactive users; no expiry data -> reminders not sent, members lost; incomplete application -> membership not created; error/ exception handling (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Use cases for Fitness First Health Club
Create a set of use cases for the Fitness First Health Club membership system, which is described in this case. When members join the health club, they pay a fee for a certain length of time. Most memberships are for one year, but memberships as short as two months are available. Throughout the year, the health club offers a variety of discounts on its regular membership prices (e.g. two memberships for the price of one for Valentine''s Day).
It is common for members to pay different amounts for the same length of membership. The club wants to mail out reminder letters to members asking them to renew their memberships one month before their memberships expire. Some members have become angry when asked to renew at a much higher rate than their original membership contract, so the club wants to track the price paid so that the manager can override the regular prices with special prices when members are asked to renew. The system must track these new prices so that the renewals can be processed accurately.
One of the problems in the health club industry is the high turnover rate of members. While some members remain active for many years, about half of the members do not renew their memberships. This is a major problem because the health club spends a lot on advertising to attract each new member. The manager wants the system to track each time a member comes into the club. The system will then identify the heavy users and generate a report so that the manager can ask them to renew their memberships early, perhaps offering them a reduced rate for early renewal. Likewise, the system should identify members who have not visited the club in more than a month so that the manager can call them and attempt to regenerate their interest in the club.

4. Generate at least one complete sample use case that can be used for confirmation. (5 marks)', 'Use case: Renew membership    ID: UC-4    Priority: High
Primary actor: Member; secondary actor: Front-desk staff (and Manager for special prices).
Description: A member renews the membership at the correct price - the special price set by the manager if one is recorded, otherwise the regular or promotional price.
Trigger: Member comes to the desk to renew (usually after the reminder letter). Type: external.
Preconditions: the member and the current membership exist in the system.
Normal flow:
1. Staff enters the member ID or swipes the card.
2. System shows the member, current membership end date, price paid before and any special renewal price.
3. Member chooses the length of the new membership (2 months to 1 year).
4. System calculates the price: valid special price, else current promotion, else regular price.
5. Member pays; staff records the payment.
6. System creates the new membership period starting from the old end date, records the price paid and closes the special price.
7. System prints the receipt and updated card details.
Alternate/ exception flows: 2a membership already expired - new period starts today; 4a special price has expired - regular price used and the manager may be asked to override; 5a payment fails - renewal is not saved.
Postconditions: membership extended; price history updated; member removed from reminder and inactive lists.
Major inputs: member ID, membership length, payment (from member); special price (from membership record). Major outputs: new membership record, receipt.', null, '[{"point": "Uses a standard use-case template: name, ID, actor(s), description, trigger and type, preconditions, normal flow of steps, alternate/ exception flows, postconditions, inputs and outputs (2)", "marks": 2}, {"point": "Content correct and complete for one use case from the case (e.g. Renew membership with special price, or Record visit), with steps matching the inputs and outputs (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, IT 3 Years", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2013-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'mcq', 'A real-time operating system (RTOS) is mainly designed to:', null, 'An RTOS guarantees that tasks finish within deadlines (deterministic response), as in industrial control, medical devices and avionics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Use the least possible main memory', false, 1), ('B', 'Give every user a graphical desktop', false, 2), ('C', 'Respond to events within a fixed, guaranteed time limit (deadline)', true, 3), ('D', 'Run as many batch jobs as possible overnight', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A table is in second normal form, but a non-key attribute depends on another non-key attribute (a transitive dependency). To which normal form must the table be taken to remove this dependency?', null, 'Third normal form (3NF) removes transitive dependencies: every non-key attribute must depend only on the key.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Unnormalised form', false, 1), ('B', 'First normal form', false, 2), ('C', 'Second normal form', false, 3), ('D', 'Third normal form', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of these SQL commands belongs to the Data Manipulation Language (DML)?', null, 'DELETE changes the rows (data) in a table, so it is DML; CREATE, DROP and ALTER define the structure (DDL).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ALTER TABLE', false, 1), ('B', 'DROP TABLE', false, 2), ('C', 'CREATE TABLE', false, 3), ('D', 'DELETE', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Java, a method that does not handle a checked exception itself must declare it in its method header using which keyword?', null, '''throws'' in the method header passes the exception to the caller; ''throw'' raises an exception and ''catch'' handles one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'catch', false, 1), ('B', 'throws', true, 2), ('C', 'finally', false, 3), ('D', 'throw', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In structured design, which diagram shows the hierarchy of the modules of a program and the data and control passed between them?', null, 'A structure chart shows modules in a top-down hierarchy, with arrows for the data couples and control flags passed between them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Use case diagram', false, 1), ('B', 'Class diagram', false, 2), ('C', 'Structure chart', true, 3), ('D', 'Gantt chart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which phase of the system development life cycle are the users'' needs studied and written down in a requirements specification?', null, 'System (requirements) analysis gathers and documents what the new system must do before it is designed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'System analysis', true, 1), ('B', 'Testing', false, 2), ('C', 'Implementation', false, 3), ('D', 'Maintenance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
