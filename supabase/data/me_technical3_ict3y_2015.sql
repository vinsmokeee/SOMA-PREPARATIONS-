-- ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following network devices sends data packets only to the receiving device?', null, 'A switch learns MAC addresses and forwards a frame only to the port of the destination device; a hub and repeater send to all.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bridge', false, 1), ('B', 'Repeater', false, 2), ('C', 'Switch', true, 3), ('D', 'Hub', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'EPIC in computer architecture means:', null, 'EPIC = Explicitly Parallel Instruction Computing (e.g. Intel Itanium).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Explicitly Parsed Instruction Computing', false, 1), ('B', 'Explicitly Programmed Instruction Computing', false, 2), ('C', 'Explicitly Parallel Instruction Computing', true, 3), ('D', 'Explicitly Protected Instruction Computing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'DNS is ______________', null, 'DNS is a distributed, hierarchical naming system (root, top-level domains, second-level domains...).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The horizontal naming system', false, 1), ('B', 'The distributed hierarchical naming system', true, 2), ('C', 'The vertical naming system', false, 3), ('D', 'The client server system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which layer of the TCP/IP model includes protocols such as ICMP and ARP?', null, 'ICMP and ARP are placed with IP in the Internet layer of the TCP/IP model.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transport Layer', false, 1), ('B', 'Internet Layer', true, 2), ('C', 'Network Access Layer', false, 3), ('D', 'Application Layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the C programming language, the continue statement is used to:', null, 'continue skips the rest of the current pass and goes to the next iteration of the loop.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Go to the next iteration in a loop', true, 1), ('B', 'Exit and return to the main function', false, 2), ('C', 'Restart the iteration from the beginning of a loop', false, 3), ('D', 'Come out of a loop', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The C++ exception handling mechanism mainly uses how many keywords?', null, 'C++ exception handling uses three keywords: try, throw and catch.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Three', true, 1), ('B', 'Four', false, 2), ('C', 'One', false, 3), ('D', 'Two', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A microprogram written as a string of 0''s and 1''s is a:', null, 'A microprogram written in 0s and 1s (ready for control memory) is a binary microprogram; written with symbols it is a symbolic microprogram.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Symbolic microprogram', false, 1), ('B', 'Binary microprogram', true, 2), ('C', 'Binary microinstruction', false, 3), ('D', 'Symbolic microinstruction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Only authorised parties can modify the computer system assets. In computer security, which of the following terms is related to this definition?', null, 'Integrity means only authorised parties can modify assets (data are not altered improperly).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Integrity', true, 1), ('B', 'Authenticity', false, 2), ('C', 'Confidentiality', false, 3), ('D', 'Availability', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Arrays are the best data structure for:', null, 'Arrays have a fixed size, so they suit relatively permanent (static) collections of data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Relatively permanent collections of data', true, 1), ('B', 'Data whose size and structure are constantly changing', false, 2), ('C', 'None of the above', false, 3), ('D', 'Both of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following improves a query''s processing time?', null, 'Comparing columns of compatible data types avoids conversions and lets indexes be used, speeding queries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Write complex queries', false, 1), ('B', 'Combine a table with itself', false, 2), ('C', 'Query one query within another', false, 3), ('D', 'Use compatible data types', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A function is said to be ______________ if and only if f(a) = f(b) implies that a = b for all a and b in the domain of f.', null, 'f(a) = f(b) only when a = b means no two inputs share an output: a one-to-one (injective) function.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'One-to-one', true, 1), ('B', 'One-to-many', false, 2), ('C', 'Many-to-one', false, 3), ('D', 'Many-to-many', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is used to provide integrity check, authentication and encryption to an IP datagram?', null, 'IPsec Encapsulating Security Payload (ESP) gives confidentiality, integrity and authentication to IP datagrams; SSL/TLS work above TCP.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Encapsulating Security Payload', true, 2), ('C', 'Transport Layer Security', false, 3), ('D', 'Secure Socket Layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the following Java code, what is the output produced?
public class StaticMethod {
    static int a = 0;
    static int b = ++a;
    static int c = ++a;

    public static void main(String[] args) {
        System.out.print(a + "" + b + "" + c);
    }
}', null, 'Static fields initialise in order: b = ++a gives a = 1, b = 1; c = ++a gives a = 2, c = 2; prints 2, 1, 2 = ''212''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '112', false, 1), ('B', '123', false, 2), ('C', '011', false, 3), ('D', '212', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Data transfer between the main memory and the CPU registers takes place through two registers, namely:', null, 'The memory address register (MAR) holds the address and the memory data register (MDR) the data being transferred.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'MAR and MDR', true, 1), ('B', 'General purpose register and MDR', false, 2), ('C', 'Accumulator and program counter', false, 3), ('D', 'MAR and Accumulator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Select the correct layout corresponding to the following HTML code segment (the code is not indented):
<ol type="A"> <li>Dzongkhag</li>
<ol type="a"> <li> Thimphu </li> </ol>
<li> Agency </li>
<ol> <li> RCSC </li> </ol>
</ol>', null, 'The outer list uses A, B; the first nested list is type ''a''; the second nested list has no type, so it uses 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A. Dzongkhag; 1. Thimphu; B. Agency; a. RCSC', false, 1), ('B', 'A. Dzongkhag; a. Thimphu; B. Agency; 1. RCSC', true, 2), ('C', 'A. Dzongkhag; a. Thimphu; B. Agency; b. RCSC', false, 3), ('D', 'A. Dzongkhag; a. Thimphu; B. Agency; a. RCSC', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the correct syntax to insert a JavaScript into an HTML page?', null, '<script type="text/javascript"> is the correct tag (type is optional in HTML5).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '<scripting language="text/javascript">', false, 1), ('B', '<scripting = "text/javascript">', false, 2), ('C', '<type script="text/javascript">', false, 3), ('D', '<script type="text/javascript">', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The output of the Boolean expression F(X, Y) = (X'' . Y'')'' . (X + Y)'' is: (X'' means NOT X.)', null, '(X''.Y'')'' = X + Y by De Morgan, so F = (X + Y).(X + Y)'' = 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Y', false, 1), ('B', 'X', false, 2), ('C', '1', false, 3), ('D', '0', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UML diagram shown is an example of:', null, 'Lifelines, activation bars and time-ordered messages (create, request) show a sequence diagram.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict3y-2015-sequence.png')
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sequence Diagram', true, 1), ('B', 'Class Diagram', false, 2), ('C', 'Dataflow Diagram', false, 3), ('D', 'State Diagram', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is/are functions of an operating system?
A - Scheduling resources among users
B - Allowing users to share data among themselves
C - Recovering from errors
D - Preventing users from interfering with one another', null, 'All four - scheduling resources, sharing data, error recovery and protection between users - are OS functions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A, B and D only', false, 1), ('B', 'A, B and C only', false, 2), ('C', 'All of the above', true, 3), ('D', 'B, C and D only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is/are method(s) of implementing the system?', null, 'Parallel running, direct changeover and pilot running are all system implementation (changeover) methods (also phased).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Direct changeover', false, 1), ('B', 'Parallel running', false, 2), ('C', 'Pilot running', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The hexadecimal equivalent of the octal number 75 is:', null, '75 (octal) = 7 x 8 + 5 = 61 = 3 x 16 + 13 = 3D (hex).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4A', false, 1), ('B', '2B', false, 2), ('C', '3D', true, 3), ('D', '1C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the technology used in third-generation computers?', null, 'Third-generation computers (1960s) used integrated circuits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Microprocessors', false, 1), ('B', 'Vacuum tubes', false, 2), ('C', 'Transistors', false, 3), ('D', 'Integrated circuits', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Reliability in a software system can be achieved using which of the following strategies?', null, 'Reliability comes from fault avoidance, fault detection and fault tolerance together.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fault avoidance', false, 1), ('B', 'Fault tolerance', false, 2), ('C', 'Fault detection', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The XML format has a simpler set of ______________ than HTML.', null, 'XML has simpler, stricter parsing rules than HTML (well-formed, every tag closed).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Loader rules', false, 1), ('B', 'Generator rules', false, 2), ('C', 'Parsing rules', true, 3), ('D', 'Logical rules', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The inputs/ outputs of an analog multiplexer/ demultiplexer are:', null, 'Analog multiplexers/ demultiplexers (e.g. CD4051) use analog switches, so signals can pass in either direction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Even parity', false, 1), ('B', 'Binary-coded decimal', false, 2), ('C', 'Bidirectional', true, 3), ('D', 'Unidirectional', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are the three basic sections of a microprocessor unit?', null, 'A microprocessor unit has three basic sections: control and timing, registers, and the ALU.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Operand, Register and Arithmetic/ logic unit (ALU)', false, 1), ('B', 'Control and timing, Register and Arithmetic/ logic unit (ALU)', true, 2), ('C', 'Control and timing, Register and Memory', false, 3), ('D', 'Arithmetic/ logic unit (ALU), Memory and Input/ Output', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which software is NOT correctly matched with its usage?', null, 'Outlook is an e-mail and calendar program, not a tool for filing office documents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spreadsheet = Managing personal finance', false, 1), ('B', 'Outlook = Filing office documents', true, 2), ('C', 'Database = Storing student records in a school', false, 3), ('D', 'Desktop publisher = Producing a school magazine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. In the application development process:
a) What is system analysis? (1 mark)
b) Give four methods of analysing the existing system. (4 marks)', 'a) System analysis is the stage of the system development life cycle in which the analyst studies the existing system and the business problem in detail - how the work is done now, what data and procedures are used, what problems exist - in order to define the requirements (what the new system must do) before it is designed.
b) Methods of analysing (fact-finding about) the existing system:
1. Interviews - talking face to face with users and managers to learn how the system works and what problems they have; gives detailed answers and allows follow-up questions.
2. Questionnaires - written sets of questions given to many users; quick and cheap way to collect facts and opinions from many people, possibly anonymously.
3. Observation - watching users doing their work to see the real procedures, delays and problems first-hand.
4. Document/ record inspection - studying existing forms, reports, manuals, files and records to learn what data are used, data volumes and business rules.
(Also accepted: sampling of records, joint application development workshops, prototyping.)', null, '[{"point": "a) Study of the existing system/ problem to understand how it works and to find the users'' requirements, problems and what the new system must do, before design (1)", "marks": 1}, {"point": "b) Any four, named and briefly explained (1 each): interviews; questionnaires; observation; document/ record inspection; (also sampling, JAD workshops, prototyping) (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. In file systems:
a) What do FAT32 and NTFS stand for? (2 marks)
b) Give at least 3 differences between the FAT32 and NTFS file systems. (3 marks)', 'a) FAT32 = File Allocation Table, 32-bit (the 32-bit version of the FAT file system). NTFS = New Technology File System (introduced with Windows NT).
b) Differences:
1. File size - FAT32 cannot store a single file larger than 4 GB (minus 1 byte); NTFS supports extremely large files (many terabytes).
2. Volume size - FAT32 volumes are limited (Windows formats them only up to 32 GB; the format maximum is about 2 TB); NTFS supports much larger volumes.
3. Security - NTFS supports file and folder permissions (access control lists) and encryption (EFS); FAT32 has no file-level security.
4. Reliability - NTFS is a journaling file system that logs changes, so it recovers better after crashes or power loss; FAT32 has no journal.
5. Features - NTFS supports compression, disk quotas, long-file metadata and shadow copies; FAT32 is simpler.
6. Compatibility - FAT32 is readable by almost every operating system and device (cameras, TVs, USB drives); NTFS is mainly Windows (read-only or with drivers elsewhere).', null, '[{"point": "a) FAT32 = File Allocation Table, 32-bit; NTFS = New Technology File System (1 each) (2)", "marks": 2}, {"point": "b) Any three differences (1 each): maximum file size 4 GB in FAT32 vs very large in NTFS; volume size; NTFS has file permissions/ ACL security and EFS encryption, FAT32 none; NTFS journaling/ recovery; NTFS compression, quotas; FAT32 more compatible (USB, other OS, devices) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. What are the reasons for shifting towards digital transmission despite having a large analog base? (5 marks)', 'Although much of the old telephone network was analog, networks have shifted to digital transmission because:
1. Noise immunity and signal quality - analog signals pick up noise and distortion at every amplifier, and the noise is amplified too; digital signals use regenerative repeaters that recreate clean 0s and 1s, so quality does not fall over long distances.
2. Lower error rates - errors can be detected and corrected with error-control codes and retransmission.
3. Integration (convergence) - voice, data, images and video all become bits and can be carried on one network (e.g. ISDN, IP networks).
4. Security - digital data can easily be encrypted for privacy.
5. Efficiency - compression and time-division multiplexing use the bandwidth of links efficiently.
6. Cost and technology - digital circuits (VLSI chips) are cheap, small, reliable and keep getting cheaper; digital switching and storage are easier.
7. Compatibility with computers - computers handle digital data directly, so no conversion is needed, and the network is easier to monitor and manage.', null, '[{"point": "Any five reasons (1 each): noise immunity - regenerative repeaters restore the signal, no accumulation of noise/ distortion; lower error rates and error detection/ correction; integration of voice, data, video (convergence) on one network; easier encryption/ security; compression and efficient use of bandwidth (TDM multiplexing); cheaper, reliable digital electronics (VLSI); easier processing, switching, storage and monitoring; compatible with computers (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Simplify the following Boolean expression and draw the logic circuit for it: (A'' means NOT A.)
f = [(A'' . B) . (A + C)'']'' (5 marks)', 'Simplification:
f = [(A'' . B) . (A + C)'']''
(A + C)'' = A'' . C'' (De Morgan)
so (A'' . B) . (A'' . C'') = A'' . B . C'' (since A'' . A'' = A'')
f = (A'' . B . C'')'' = A'''' + B'' + C'''' (De Morgan) = A + B'' + C.
Logic circuit (drawn): input B goes through a NOT gate to give B''; A, B'' and C go into a three-input OR gate whose output is f = A + B'' + C. (Equivalent drawing: A and C each through a NOT gate, then a three-input NAND gate of A'', B and C'' - this also gives f.)
Check: f = 0 only when A = 0, B = 1, C = 0, which matches the original expression (A''.B.C'' = 1 only then).', null, '[{"point": "(A + C)'' = A'' . C'' by De Morgan (1)", "marks": 1}, {"point": "(A'' . B) . (A'' . C'') = A'' . B . C'' (A''.A'' = A'') (1)", "marks": 1}, {"point": "f = (A'' . B . C'')'' = A + B'' + C by De Morgan (1)", "marks": 1}, {"point": "Logic circuit drawn: NOT gate on B, 3-input OR of A, B'' and C (or equivalent NAND form, e.g. NAND of A'', B, C'') with inputs and output labelled (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Assessment System for the Royal University of Bhutan
The Royal University of Bhutan (RUB) plans to introduce a common grading and assessment system for all the colleges under it, so that there are uniform grading systems focused on wholesome education. To implement the new grading system, RUB wants to develop an Assessment System (AS). To keep the system simple, the first version of AS will capture the following information:
- The database will keep track of and display student grades/ marks for several courses.
- A course is identified by course ID, department, course title, semester and year.
- For each course, the grade is determined by the marks of various assessment categories such as exams, quizzes, homework, labs, projects and fieldwork. The percentages of all the categories should add up to 100%. The marks distribution and type of assessments depend on the type of course enrolled in by the student.
- Each assessment will have the marks obtained by each student, the category of assessment, the percent distribution and the instance. The instance helps identify which quiz, exam, project, etc., e.g. quiz 1, quiz 2, project 1, project 2 and so on.
- The lecturer can add courses and list the students enrolled in the courses. The student details include student name, student number and major of each student.
- The lecturer can change the distribution of marks, add and delete any assessment categories, and update the grades/ marks of each student.
- The system should compute the average grade for each assessment and the current percentage score of each student, and be able to sort the students by name, total percentage or each assessment category.
To design the above system, answer the following questions.

1. After going through the given requirements, explain:
(i) What do you understand by an entity in the E-R model? What is the difference between a weak entity and a strong entity? (2 marks)
(ii) List all the key entities of the Assessment System and identify whether each is a weak or a strong entity. (1 mark)
(iii) Give an example of the table schemas of a weak entity and a strong entity that are related. (2 marks) (5 marks)', '(i) An entity is a real-world object or concept about which the database stores data, e.g. a student or a course; it is described by attributes (student name, student number) and drawn as a rectangle. A strong entity has its own primary key and exists independently (e.g. Student, identified by student number). A weak entity has no primary key of its own: it is identified only through its relationship with an owner (strong) entity, using a partial key plus the owner''s key, and cannot exist without the owner (drawn as a double rectangle with an identifying relationship).
(ii) Key entities: Student - strong; Course - strong; Department - strong; Lecturer - strong; Assessment_Category (exam, quiz, homework...) - strong; Assessment (quiz 1, project 2 of a course) - weak, owned by Course; Score/ Mark (a student''s mark in one assessment) - weak/ associative, depends on Student and Assessment; Enrolment (student in course) - associative.
(iii) Example:
Course (course_id PK, course_title, department, semester, year) - strong.
Assessment (course_id FK -> Course, category, instance, percent_distribution, max_marks; PRIMARY KEY (course_id, category, instance)) - weak: ''quiz 1'' only has meaning within a course, so its key includes course_id, and deleting the course deletes its assessments.', null, '[{"point": "(i) Entity: a real-world object or concept about which data are stored (e.g. Student), with attributes; strong entity has its own primary key, weak entity has no key of its own and depends on an owner (identifying) entity, identified by partial key + owner key (1 + 1) (2)", "marks": 2}, {"point": "(ii) Strong: Student, Course, Department, Lecturer, Assessment_Category; weak: Assessment (course + category + instance), Score/ Marks (student + assessment) (also Enrolment as associative) (1)", "marks": 1}, {"point": "(iii) Example: Course(course_id PK, title, department, semester, year) and Assessment(course_id FK, category, instance, percent; PK (course_id, category, instance)) with FK explained (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Assessment System for the Royal University of Bhutan
The Royal University of Bhutan (RUB) plans to introduce a common grading and assessment system for all the colleges under it, so that there are uniform grading systems focused on wholesome education. To implement the new grading system, RUB wants to develop an Assessment System (AS). To keep the system simple, the first version of AS will capture the following information:
- The database will keep track of and display student grades/ marks for several courses.
- A course is identified by course ID, department, course title, semester and year.
- For each course, the grade is determined by the marks of various assessment categories such as exams, quizzes, homework, labs, projects and fieldwork. The percentages of all the categories should add up to 100%. The marks distribution and type of assessments depend on the type of course enrolled in by the student.
- Each assessment will have the marks obtained by each student, the category of assessment, the percent distribution and the instance. The instance helps identify which quiz, exam, project, etc., e.g. quiz 1, quiz 2, project 1, project 2 and so on.
- The lecturer can add courses and list the students enrolled in the courses. The student details include student name, student number and major of each student.
- The lecturer can change the distribution of marks, add and delete any assessment categories, and update the grades/ marks of each student.
- The system should compute the average grade for each assessment and the current percentage score of each student, and be able to sort the students by name, total percentage or each assessment category.
To design the above system, answer the following questions.

2. Draw a complete entity-relationship diagram with attributes, relationships and primary keys to reflect the above database design. Some entities may require you to add your own primary keys. (10 marks)', 'E-R diagram (drawn). Entities (primary key first):
Department (dept_id PK, dept_name)
Lecturer (lecturer_id PK, name, dept_id)
Student (student_no PK, name, major)
Course (course_id PK, course_title, semester, year, dept_id)
Assessment_Category (category_id PK, category_name: exam, quiz, homework, lab, project, fieldwork)
Assessment (weak entity of Course: course_id + category_id + instance as key, e.g. Quiz 1; percent_distribution, max_marks) - or give it its own assessment_id
Relationships and cardinality:
- Department offers Course (1 : N); Department has Lecturer (1 : N).
- Lecturer teaches Course (1 : N, or M : N if courses are shared).
- Student enrols in Course (M : N) - relationship Enrolment with attributes (enrol_date); derived attribute current_percentage.
- Course has Assessment (1 : N, identifying relationship drawn with double diamond; Assessment total participation).
- Assessment_Category classifies Assessment (1 : N).
- Student obtains marks in Assessment (M : N) - relationship Score with attribute marks_obtained.
Derived values (average per assessment, current percentage of a student) are computed from Score and percent_distribution, not stored. Constraint: the percent_distribution of all assessments of a course must total 100%.', null, '[{"point": "Entities with attributes and primary keys: Student (student_no, name, major), Course (course_id, title, department, semester, year), Department, Lecturer, Assessment_Category, Assessment (weak: course + category + instance, percent), Score/ Marks (3)", "marks": 3}, {"point": "Relationships with cardinality: Student M-N Course via Enrolment; Course 1-N Assessment (identifying); Assessment_Category 1-N Assessment; Student M-N Assessment via Score (marks_obtained); Lecturer 1-N/ M-N Course; Department 1-N Course/ Student (4)", "marks": 4}, {"point": "Correct notation: keys underlined, weak entity/ identifying relationship double lines, participation, derived attributes (average, percentage) shown dashed or computed (2)", "marks": 2}, {"point": "Own keys added where needed (e.g. assessment_id or composite keys) and constraint percent total 100 noted (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Assessment System for the Royal University of Bhutan
The Royal University of Bhutan (RUB) plans to introduce a common grading and assessment system for all the colleges under it, so that there are uniform grading systems focused on wholesome education. To implement the new grading system, RUB wants to develop an Assessment System (AS). To keep the system simple, the first version of AS will capture the following information:
- The database will keep track of and display student grades/ marks for several courses.
- A course is identified by course ID, department, course title, semester and year.
- For each course, the grade is determined by the marks of various assessment categories such as exams, quizzes, homework, labs, projects and fieldwork. The percentages of all the categories should add up to 100%. The marks distribution and type of assessments depend on the type of course enrolled in by the student.
- Each assessment will have the marks obtained by each student, the category of assessment, the percent distribution and the instance. The instance helps identify which quiz, exam, project, etc., e.g. quiz 1, quiz 2, project 1, project 2 and so on.
- The lecturer can add courses and list the students enrolled in the courses. The student details include student name, student number and major of each student.
- The lecturer can change the distribution of marks, add and delete any assessment categories, and update the grades/ marks of each student.
- The system should compute the average grade for each assessment and the current percentage score of each student, and be able to sort the students by name, total percentage or each assessment category.
To design the above system, answer the following questions.

3. In your E-R model:
(i) Which entities have many-to-many relationships? With an example, explain how you implement such a relationship in database design. (5 marks)
(ii) In any database design, what is the purpose of implementing constraints? With examples, briefly explain the use of constraints. (5 marks)
(iii) Using standard SQL, create the Student and Course tables and any other intermediary table required to define the relationship between students and courses. Mention all constraint requirements, including primary and foreign keys. (10 marks) (20 marks)', '(i) Many-to-many relationships: Student - Course (a student enrols in many courses; a course has many students) and Student - Assessment (each student gets marks in many assessments; each assessment is taken by many students); Lecturer - Course may also be M : N.
A relational database cannot store M : N directly, so it is broken into two 1 : N relationships with a junction (associative) table that holds the primary keys of both tables as foreign keys; together they form the primary key, and the table can also hold attributes of the relationship. Example: Enrolment (student_no FK, course_id FK, enrol_date, PRIMARY KEY (student_no, course_id)) - rows (S101, ICT101), (S101, MAT102), (S102, ICT101). Similarly Score (student_no, assessment_id, marks_obtained).
(ii) Constraints enforce data integrity: the DBMS automatically rejects data that break the rules, so the data stay accurate, consistent and valid whichever program enters them. Examples:
- PRIMARY KEY - each student_no is unique and not null.
- FOREIGN KEY - an enrolment can only refer to an existing student and course (referential integrity).
- NOT NULL - a course must have a title.
- UNIQUE - no two courses with the same code.
- CHECK - marks_obtained BETWEEN 0 AND max_marks; percent_distribution between 0 and 100; semester IN (1, 2).
- DEFAULT - enrol_date defaults to today.
(iii) CREATE TABLE Student (
    student_no  VARCHAR(10)  PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    major       VARCHAR(50)
);
CREATE TABLE Course (
    course_id    VARCHAR(10)  PRIMARY KEY,
    course_title VARCHAR(100) NOT NULL,
    department   VARCHAR(50)  NOT NULL,
    semester     SMALLINT     NOT NULL CHECK (semester IN (1, 2)),
    year         SMALLINT     NOT NULL CHECK (year BETWEEN 2000 AND 2100)
);
CREATE TABLE Enrolment (
    student_no  VARCHAR(10) NOT NULL,
    course_id   VARCHAR(10) NOT NULL,
    enrol_date  DATE        DEFAULT CURRENT_DATE,
    PRIMARY KEY (student_no, course_id),
    FOREIGN KEY (student_no) REFERENCES Student(student_no) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES Course(course_id)   ON UPDATE CASCADE ON DELETE RESTRICT
);', null, '[{"point": "(i) M:N pairs: Student-Course (enrolment), Student-Assessment (marks), possibly Lecturer-Course (2)", "marks": 2}, {"point": "(i) Implementation: a junction/ associative table holding both primary keys as foreign keys, composite primary key, plus relationship attributes; example Enrolment(student_no, course_id) or Score(student_no, assessment_id, marks) with sample rows (3)", "marks": 3}, {"point": "(ii) Purpose: enforce data integrity/ business rules automatically, prevent invalid, duplicate or orphan data (1)", "marks": 1}, {"point": "(ii) Types with examples (1 each, any four): PRIMARY KEY/ UNIQUE, FOREIGN KEY, NOT NULL, CHECK (e.g. marks between 0 and 100, percent total), DEFAULT (4)", "marks": 4}, {"point": "(iii) CREATE TABLE Student with student_no PRIMARY KEY, name NOT NULL, major, suitable types (2)", "marks": 2}, {"point": "(iii) CREATE TABLE Course with course_id PRIMARY KEY, title NOT NULL, department, semester CHECK, year CHECK (3)", "marks": 3}, {"point": "(iii) CREATE TABLE Enrolment with student_no and course_id FOREIGN KEYs, composite PRIMARY KEY, ON DELETE/ UPDATE rules (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Assessment System for the Royal University of Bhutan
The Royal University of Bhutan (RUB) plans to introduce a common grading and assessment system for all the colleges under it, so that there are uniform grading systems focused on wholesome education. To implement the new grading system, RUB wants to develop an Assessment System (AS). To keep the system simple, the first version of AS will capture the following information:
- The database will keep track of and display student grades/ marks for several courses.
- A course is identified by course ID, department, course title, semester and year.
- For each course, the grade is determined by the marks of various assessment categories such as exams, quizzes, homework, labs, projects and fieldwork. The percentages of all the categories should add up to 100%. The marks distribution and type of assessments depend on the type of course enrolled in by the student.
- Each assessment will have the marks obtained by each student, the category of assessment, the percent distribution and the instance. The instance helps identify which quiz, exam, project, etc., e.g. quiz 1, quiz 2, project 1, project 2 and so on.
- The lecturer can add courses and list the students enrolled in the courses. The student details include student name, student number and major of each student.
- The lecturer can change the distribution of marks, add and delete any assessment categories, and update the grades/ marks of each student.
- The system should compute the average grade for each assessment and the current percentage score of each student, and be able to sort the students by name, total percentage or each assessment category.
To design the above system, answer the following questions.

4. In the context of an RDBMS:
(i) What do you understand by referential integrity? (2 marks)
(ii) With an example, explain cascading delete and cascading update. (2 marks)
(iii) What are some of the data quality requirements in developing a database? Briefly mention any 3 data quality requirements. (3 marks)
(iv) Briefly explain the technologies and tools you would use to develop the above Assessment System. (3 marks) (10 marks)', '(i) Referential integrity is a rule that every foreign key value must refer to an existing primary key value in the parent table (or be NULL, if allowed). It prevents ''orphan'' records, e.g. an enrolment for student S999 who does not exist. The DBMS enforces it through FOREIGN KEY constraints by rejecting such inserts, updates and deletes.
(ii) Cascading delete (ON DELETE CASCADE): when a parent row is deleted, all child rows that refer to it are deleted automatically - e.g. deleting student S101 from Student automatically deletes S101''s rows in Enrolment and Score. Cascading update (ON UPDATE CASCADE): when a parent''s primary key changes, the foreign keys in the child rows are updated automatically - e.g. if course ICT101 is renumbered ICT111, all its Enrolment and Assessment rows change to ICT111.
(iii) Data quality requirements:
1. Accuracy - data correctly represent real values (the right marks for the right student).
2. Completeness - all required data are present (no missing marks or student names).
3. Consistency - the same data agree everywhere (the course percentages always total 100%; a student''s major is the same in every table).
4. Validity - data follow the rules and formats (marks within 0 - maximum, valid dates).
5. Uniqueness - no duplicate records; timeliness - data are up to date.
(iv) Technologies and tools: a relational DBMS such as MySQL, PostgreSQL or Oracle to store the data with constraints; a web-based application so lecturers in all RUB colleges can use it through a browser - server side in PHP (e.g. Laravel), Java, Python (Django) or ASP.NET, front end in HTML, CSS and JavaScript; a web server (Apache/ Nginx) hosted centrally; development tools such as an IDE (VS Code, Eclipse), Git for version control, and modelling tools (ER/ UML diagrams). Reasons: central data, access from all colleges, mostly open source (low cost) and widely known by local developers.', null, '[{"point": "(i) Every foreign key value must match an existing primary key value in the referenced table (or be NULL) - no orphan rows; enforced by FOREIGN KEY constraints (2)", "marks": 2}, {"point": "(ii) Cascading delete: deleting a parent row deletes its child rows (e.g. delete a course deletes its enrolments/ assessments); cascading update: changing a parent key updates matching foreign keys (e.g. course_id renamed) (1 + 1) (2)", "marks": 2}, {"point": "(iii) Any three (1 each): accuracy; completeness; consistency; validity (correct format/ range); uniqueness (no duplicates); timeliness/ currency; integrity (3)", "marks": 3}, {"point": "(iv) Sensible stack explained: RDBMS (MySQL/ PostgreSQL/ Oracle/ SQL Server); web/ application technology (PHP, Java, Python/ Django, .NET) with HTML/ CSS/ JavaScript; web server; IDE, version control (Git), modelling/ design tools (ER, UML); reasons (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Assessment System for the Royal University of Bhutan
The Royal University of Bhutan (RUB) plans to introduce a common grading and assessment system for all the colleges under it, so that there are uniform grading systems focused on wholesome education. To implement the new grading system, RUB wants to develop an Assessment System (AS). To keep the system simple, the first version of AS will capture the following information:
- The database will keep track of and display student grades/ marks for several courses.
- A course is identified by course ID, department, course title, semester and year.
- For each course, the grade is determined by the marks of various assessment categories such as exams, quizzes, homework, labs, projects and fieldwork. The percentages of all the categories should add up to 100%. The marks distribution and type of assessments depend on the type of course enrolled in by the student.
- Each assessment will have the marks obtained by each student, the category of assessment, the percent distribution and the instance. The instance helps identify which quiz, exam, project, etc., e.g. quiz 1, quiz 2, project 1, project 2 and so on.
- The lecturer can add courses and list the students enrolled in the courses. The student details include student name, student number and major of each student.
- The lecturer can change the distribution of marks, add and delete any assessment categories, and update the grades/ marks of each student.
- The system should compute the average grade for each assessment and the current percentage score of each student, and be able to sort the students by name, total percentage or each assessment category.
To design the above system, answer the following questions.

5. For a system, what are the differences between functional and non-functional requirements? (5 marks)', 'Functional requirements describe what the system must do - its functions, services and behaviour, the inputs it accepts and the outputs it produces. Non-functional requirements describe how well the system must do it - quality attributes and constraints such as performance, security, usability, reliability, availability and scalability.
Other differences: functional requirements are tied to particular features and are checked by functional (black-box) testing; non-functional requirements apply to the whole system and are checked by performance, load, security and usability testing. If a functional requirement is missing, a feature does not work; if non-functional requirements are not met, the system may work but be too slow, insecure or hard to use to be acceptable. Functional requirements usually come from users'' business needs; non-functional ones are often technical or organisational constraints.
Examples for the Assessment System: functional - lecturers add courses and assessment categories, enter and update marks, the system computes averages and each student''s current percentage, and sorts students by name or total; non-functional - pages load in under 3 seconds, only authorised lecturers can change marks (security), the system is available during assessment periods, and it is easy to use for lecturers in all colleges.', null, '[{"point": "Functional: what the system must do - services, functions, behaviour, inputs/ outputs (1)", "marks": 1}, {"point": "Non-functional: how well/ under what constraints - quality attributes such as performance, security, usability, reliability, scalability (1)", "marks": 1}, {"point": "Further differences (any two, 1 each): functional are specific to features, tested by functional/ black-box tests vs non-functional measured by performance/ load/ security tests; failure of functional means feature missing vs non-functional makes system unusable/ unacceptable; user/ business requirements vs system qualities/ constraints (2)", "marks": 2}, {"point": "Examples from the Assessment System, e.g. compute average and percentage, sort students vs response time, only lecturers can change marks, available 24x7 (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for the Ministry of Foreign and External Affairs
The Ministry of Foreign and External Affairs is a newly established ministry with more than 150 employees. The ministry has four departments: the Department of Passport and Visa, the Department of Human Resources, the Department of Finance and the Department of Bilateral Affairs.
The ministry is planning to build a secure and robust network to host the following services:
- An online passport and visa application system for the general public
- The ministry''s website, to disseminate announcements to the public
- Secure e-mail services for all the employees in the ministry and in embassies/ consulates
- A personal information system that is accessible only by the Department of Human Resources
- A payroll system that is accessible only by the Department of Finance
You are recruited as the network administrator of the ministry and assigned the task of designing and managing the network of the ministry.

1. Draw a physical network diagram of the ministry and briefly explain your network design. (10 marks)', 'Physical diagram (drawn): Internet (two ISP links for robustness) -> edge router(s) -> next-generation firewall/ IPS. The firewall has three zones:
1. DMZ - public servers: the ministry website, the online passport and visa application web server (its database kept in the internal zone), the mail gateway/ webmail and a VPN concentrator for embassies and consulates.
2. Internal server zone - mail server, HR personal information system server, payroll server, database server, directory (AD), DNS, DHCP and backup server.
3. Internal LAN - a Layer-3 core switch (two for redundancy) connected to access switches on each floor, with VLANs: VLAN 10 Passport and Visa, VLAN 20 Human Resources, VLAN 30 Finance, VLAN 40 Bilateral Affairs, VLAN 50 management, VLAN 60 guest Wi-Fi; wireless access points; network printers; UPS in the server room.
Explanation: the public services are placed in a DMZ so that internet users can reach them while the internal network stays protected; the firewall only allows web (HTTPS) and mail traffic to the DMZ. Each department is a separate VLAN/ subnet; ACLs on the core switch and firewall rules allow only the HR VLAN to reach the personal information system and only the Finance VLAN to reach the payroll server. Embassies and consulates use site-to-site or remote-access VPNs (encrypted) and TLS webmail for secure e-mail. Redundant internet links, core switches and power, regular backups and network monitoring make the network robust; Wi-Fi uses WPA2/ WPA3-Enterprise, with guest access isolated.', null, '[{"point": "Diagram: internet link(s) -> edge router -> firewall with DMZ (web server, passport/ visa application server, mail gateway) -> core switch -> access switches/ VLANs for the four departments; internal server zone (HR system, payroll, mail, AD/ DNS/ DHCP) (4)", "marks": 4}, {"point": "Security segmentation: VLANs/ subnets per department; HR system reachable only from HR VLAN, payroll only from Finance VLAN (ACLs/ firewall rules) (2)", "marks": 2}, {"point": "Remote access: VPN for embassies/ consulates to secure e-mail; secure webmail with TLS (1)", "marks": 1}, {"point": "Robustness: redundant links/ devices, UPS, backups, wireless with WPA2-Enterprise, monitoring (1)", "marks": 1}, {"point": "Explanation of the design and component roles (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for the Ministry of Foreign and External Affairs
The Ministry of Foreign and External Affairs is a newly established ministry with more than 150 employees. The ministry has four departments: the Department of Passport and Visa, the Department of Human Resources, the Department of Finance and the Department of Bilateral Affairs.
The ministry is planning to build a secure and robust network to host the following services:
- An online passport and visa application system for the general public
- The ministry''s website, to disseminate announcements to the public
- Secure e-mail services for all the employees in the ministry and in embassies/ consulates
- A personal information system that is accessible only by the Department of Human Resources
- A payroll system that is accessible only by the Department of Finance
You are recruited as the network administrator of the ministry and assigned the task of designing and managing the network of the ministry.

2. Answer the following:
(i) What do you understand by structured and unstructured security threats? (3 marks)
(ii) Explain four countermeasures to prevent external threats and four countermeasures to prevent internal security threats. (12 marks) (15 marks)', '(i) Unstructured threats come from inexperienced individuals (e.g. ''script kiddies'') who use easily available hacking tools, scripts and password crackers, often out of curiosity or to show off; they are not well planned but can still do damage. Structured threats come from skilled, highly motivated attackers or groups who understand systems and vulnerabilities, develop their own tools and plan targeted attacks for a purpose such as fraud, theft of information or espionage - e.g. an attack to steal passport data.
(ii) Countermeasures against external threats:
1. Firewall with a DMZ - allow only the required services (HTTPS to the website and visa system, mail) from the internet and block everything else.
2. Intrusion detection/ prevention system (IDS/ IPS) - detects and blocks attacks and scans in real time.
3. Encryption - HTTPS/ TLS for the online application and webmail, IPsec VPN for embassies and remote users, so data cannot be intercepted.
4. Patch management and hardening - keep servers and applications updated, remove unused services, run vulnerability scans and penetration tests; plus anti-malware with e-mail/ web filtering and DDoS protection from the ISP.
Countermeasures against internal threats:
1. Security policy and awareness training - staff know the rules, phishing risks and their responsibilities.
2. Least privilege and segmentation - role-based access, VLANs and ACLs so only HR reaches the personal information system and only Finance the payroll.
3. Strong authentication and account management - unique accounts, strong passwords/ MFA, prompt removal of accounts of staff who leave or transfer.
4. Logging, auditing and monitoring - record and review who accessed what, with alerts for unusual activity; plus endpoint protection, USB control, network access control (802.1X) and a locked server room.', null, '[{"point": "(i) Unstructured: inexperienced individuals using readily available hacking tools/ scripts (script kiddies), curiosity, little planning (1.5)", "marks": 1.5}, {"point": "(i) Structured: skilled, motivated, organised attackers who develop their own tools and plan targeted attacks (e.g. fraud, espionage) (1.5)", "marks": 1.5}, {"point": "(ii) Four external countermeasures explained (1.5 each): firewall with DMZ and strict rules; IDS/ IPS; VPN/ encryption (TLS, IPsec); patching/ hardening and vulnerability scanning; anti-malware and e-mail/ web filtering; DDoS protection; strong authentication/ MFA for remote access (6)", "marks": 6}, {"point": "(ii) Four internal countermeasures explained (1.5 each): security policy and awareness training; least privilege/ role-based access control and VLAN/ ACL segmentation; strong passwords/ MFA and account management (remove leavers); logging, auditing and monitoring; endpoint security, USB control, NAC/ 802.1X; physical security of server room; data backup/ encryption (6)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for the Ministry of Foreign and External Affairs
The Ministry of Foreign and External Affairs is a newly established ministry with more than 150 employees. The ministry has four departments: the Department of Passport and Visa, the Department of Human Resources, the Department of Finance and the Department of Bilateral Affairs.
The ministry is planning to build a secure and robust network to host the following services:
- An online passport and visa application system for the general public
- The ministry''s website, to disseminate announcements to the public
- Secure e-mail services for all the employees in the ministry and in embassies/ consulates
- A personal information system that is accessible only by the Department of Human Resources
- A payroll system that is accessible only by the Department of Finance
You are recruited as the network administrator of the ministry and assigned the task of designing and managing the network of the ministry.

3. Answer the following:
(i) What is the Internet Protocol (IP)? (1 mark)
(ii) Give four reasons why IPv6 is better than IPv4. (4 marks) (5 marks)', '(i) The Internet Protocol (IP) is the network-layer protocol of the TCP/IP suite that gives every device a logical address (IP address) and routes data packets (datagrams) from the source to the destination across interconnected networks. It is connectionless and ''best effort'' (reliability is left to TCP).
(ii) Why IPv6 is better than IPv4:
1. Far larger address space - 128-bit addresses (about 3.4 x 10^38) instead of 32-bit (about 4.3 billion), so every device can have a public address and NAT is not needed.
2. Simpler, fixed-length header with optional extension headers - routers process packets faster; no header checksum and no fragmentation by routers.
3. Built-in security - IPsec support is part of the IPv6 design.
4. Auto-configuration - stateless address autoconfiguration (SLAAC) lets devices configure their own addresses (plug and play).
(Also: better multicast and anycast with no broadcast; flow label for QoS; more efficient hierarchical routing; better mobility support.)', null, '[{"point": "(i) Network-layer protocol of the TCP/IP suite that gives logical addresses and routes packets (datagrams) from source to destination; connectionless, best effort (1)", "marks": 1}, {"point": "(ii) Any four (1 each): much larger address space (128-bit vs 32-bit), no need for NAT; simpler, fixed header for faster processing; built-in IPsec support; auto-configuration (SLAAC); better multicast/ no broadcast, anycast; better QoS (flow label); efficient routing/ hierarchical addressing; mobility support (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case II: Network for the Ministry of Foreign and External Affairs
The Ministry of Foreign and External Affairs is a newly established ministry with more than 150 employees. The ministry has four departments: the Department of Passport and Visa, the Department of Human Resources, the Department of Finance and the Department of Bilateral Affairs.
The ministry is planning to build a secure and robust network to host the following services:
- An online passport and visa application system for the general public
- The ministry''s website, to disseminate announcements to the public
- Secure e-mail services for all the employees in the ministry and in embassies/ consulates
- A personal information system that is accessible only by the Department of Human Resources
- A payroll system that is accessible only by the Department of Finance
You are recruited as the network administrator of the ministry and assigned the task of designing and managing the network of the ministry.

4. Describe the process of hosting the website www.ministry.gov.com in your network. (5 marks)', '1. Domain and address - register the domain name with the registrar (note: a Bhutanese ministry would normally use a .gov.bt name, such as www.ministry.gov.bt, registered through the government''s domain authority) and get a public static IP address from the ISP.
2. Prepare the web server - install a server (physical or virtual) in the DMZ with an operating system, web server software (Apache, Nginx or IIS), the website content or CMS (e.g. WordPress/ Drupal) and any database it needs; harden it (remove unused services, apply patches).
3. Configure DNS - on the authoritative DNS server for the domain, create an A record for www.ministry.gov.com (and ministry.gov.com) pointing to the public IP address (AAAA for IPv6).
4. Configure the firewall/ NAT - translate the public IP to the web server''s private DMZ address and allow only HTTP (80) and HTTPS (443) from the internet.
5. Secure and launch - install an SSL/ TLS certificate for HTTPS, test from outside the network, then set up backups, monitoring, log review and regular updates.', null, '[{"point": "Register/ obtain the domain name and a public IP address (registrar/ ISP); (in Bhutan a ministry would use a .gov.bt name) (1)", "marks": 1}, {"point": "Set up a web server in the DMZ: hardware/ VM, OS, web server software (Apache/ Nginx/ IIS), content/ CMS, database (1)", "marks": 1}, {"point": "DNS: create an A record (and www) pointing to the public IP on the authoritative DNS server (1)", "marks": 1}, {"point": "Firewall/ NAT: map public IP to web server, allow only HTTP/ HTTPS (80/443) (1)", "marks": 1}, {"point": "Security and operation: SSL/ TLS certificate for HTTPS, hardening, backups, testing, monitoring and updates (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for the Ministry of Foreign and External Affairs
The Ministry of Foreign and External Affairs is a newly established ministry with more than 150 employees. The ministry has four departments: the Department of Passport and Visa, the Department of Human Resources, the Department of Finance and the Department of Bilateral Affairs.
The ministry is planning to build a secure and robust network to host the following services:
- An online passport and visa application system for the general public
- The ministry''s website, to disseminate announcements to the public
- Secure e-mail services for all the employees in the ministry and in embassies/ consulates
- A personal information system that is accessible only by the Department of Human Resources
- A payroll system that is accessible only by the Department of Finance
You are recruited as the network administrator of the ministry and assigned the task of designing and managing the network of the ministry.

5. Answer the following:
(i) Give five differences between the TCP/IP and OSI models. (5 marks)
(ii) Explain the functions of the network layer in the OSI model. (5 marks) (10 marks)', '(i) Differences between the TCP/IP and OSI models:
1. Layers - OSI has seven layers (physical, data link, network, transport, session, presentation, application); TCP/IP has four (network access/ link, internet, transport, application) - five in some books.
2. Origin and use - OSI is a generic, theoretical reference model developed by ISO; TCP/IP was developed by the US Department of Defense (ARPANET) and is the practical model on which the internet runs.
3. Protocols vs model - in OSI the model was defined first and protocols later; in TCP/IP the protocols came first and the model describes them.
4. Upper layers - OSI has separate session and presentation layers; TCP/IP combines their functions into the application layer.
5. Services - the OSI network layer supports both connection-oriented and connectionless service, while IP is connectionless only; the TCP/IP transport layer offers both connection-oriented TCP and connectionless UDP. OSI clearly separates services, interfaces and protocols.
(ii) Functions of the network layer:
1. Logical addressing - gives each device a logical (IP) address, adding source and destination addresses in the packet header.
2. Routing - finds the best path for packets across interconnected networks, using routing tables and routing protocols.
3. Forwarding/ switching - moves each packet from the incoming to the correct outgoing interface at every router.
4. Packetising and fragmentation - encapsulates transport-layer segments into packets and fragments/ reassembles them to fit different network MTUs.
5. Congestion control, error reporting and diagnostics (e.g. ICMP messages), and internetworking of different types of networks.', null, '[{"point": "(i) Any five differences (1 each): 7 layers vs 4 (or 5) layers; OSI is a generic reference model developed by ISO vs TCP/IP developed by DoD and the practical model of the internet; OSI model came before its protocols vs TCP/IP protocols came first; OSI has separate session and presentation layers vs combined in application layer; OSI transport is connection-oriented (guaranteed) vs TCP/IP transport offers TCP and UDP; OSI network layer offers both connection-oriented and connectionless vs IP connectionless only; OSI separates services, interfaces and protocols clearly (5)", "marks": 5}, {"point": "(ii) Any five functions (1 each): logical addressing (IP addresses); routing/ path determination; forwarding packets between networks; packetising/ encapsulation into packets; fragmentation and reassembly; congestion control; error handling and diagnostics (ICMP); internetworking of different networks (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for the Ministry of Foreign and External Affairs
The Ministry of Foreign and External Affairs is a newly established ministry with more than 150 employees. The ministry has four departments: the Department of Passport and Visa, the Department of Human Resources, the Department of Finance and the Department of Bilateral Affairs.
The ministry is planning to build a secure and robust network to host the following services:
- An online passport and visa application system for the general public
- The ministry''s website, to disseminate announcements to the public
- Secure e-mail services for all the employees in the ministry and in embassies/ consulates
- A personal information system that is accessible only by the Department of Human Resources
- A payroll system that is accessible only by the Department of Finance
You are recruited as the network administrator of the ministry and assigned the task of designing and managing the network of the ministry.

6. Answer the following:
(i) What are the two types of Internet Protocol (IP) traffic? (2 marks)
(ii) What type of Internet Protocol traffic is used for online games, and why? (3 marks) (5 marks)', '(i) IP traffic is carried by two main transport protocols:
1. TCP traffic - connection-oriented: a connection is set up (three-way handshake), and delivery is reliable and in order, with acknowledgements, retransmission, flow and congestion control (web pages, e-mail, file transfer).
2. UDP traffic - connectionless: datagrams are sent without setting up a connection and with no acknowledgements or retransmission; delivery is not guaranteed, but overhead and delay are low (DNS, streaming, voice over IP).
(IP traffic can also be described by destination as unicast, multicast and broadcast.)
(ii) Online games mainly use UDP. Games are real-time: player positions and actions are sent many times per second, and low latency (delay) matters more than perfect delivery. UDP has no connection set-up, acknowledgements or retransmissions, so packets arrive with the least delay and no head-of-line blocking; if one update is lost, the next update soon replaces it, so retransmitting old data would be useless. The game software itself handles any important reliability it needs (TCP may still be used for logins, chat or downloads).', null, '[{"point": "(i) TCP traffic (connection-oriented, reliable, ordered, acknowledgements/ retransmission) and UDP traffic (connectionless, no guarantee, low overhead) (1 each) (also accepted with this reasoning: unicast and multicast/ broadcast) (2)", "marks": 2}, {"point": "(ii) UDP (1)", "marks": 1}, {"point": "(ii) Why: low latency and overhead - no connection set-up, acknowledgements or retransmission delays; real-time data where a late packet is useless and the next update replaces a lost one; the game handles lost packets itself (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, IT 3 Years", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2015-case2', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At which layer of the OSI model does a standard (Layer 2) network switch forward frames using MAC addresses?', null, 'A standard switch reads MAC addresses in frames, which belong to the data link layer (layer 2); routers work at layer 3.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data link layer', true, 1), ('B', 'Transport layer', false, 2), ('C', 'Network layer', false, 3), ('D', 'Physical layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which DBMS component checks an SQL query, translates it and chooses an efficient execution plan before the query is run?', null, 'The query processor parses and translates the query and its optimiser picks the cheapest execution plan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data dictionary', false, 1), ('B', 'Query processor (optimiser)', true, 2), ('C', 'Buffer manager', false, 3), ('D', 'Transaction log', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A multimedia presentation in which the user chooses what to see next by clicking links or menus, rather than following a fixed order, is called:', null, 'Nonlinear (interactive) multimedia lets the user navigate freely; linear multimedia plays from start to end like a film.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Static', false, 1), ('B', 'Sequential', false, 2), ('C', 'Nonlinear (interactive)', true, 3), ('D', 'Linear', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;
