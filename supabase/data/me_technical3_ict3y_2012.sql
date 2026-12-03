-- ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Three basic characteristics that differentiate microprocessors are:', null, 'Microprocessors are compared by instruction set, bandwidth (bits processed per instruction/ bus width) and clock speed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Instruction set, bandwidth and clock speed', true, 1), ('B', 'Design, size and number of chips', false, 2), ('C', 'Number of spikes, chip and processor speed', false, 3), ('D', 'Size, look and feel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______________ is a model for determining the cost of software.', null, 'COCOMO (Constructive Cost Model, Boehm) estimates software effort and cost, usually from KLOC.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'COCOMO', true, 1), ('B', 'KLOC', false, 2), ('C', 'DFD', false, 3), ('D', 'SDLC', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The finalize method in Java programming is used for:', null, 'finalize() was meant to release non-Java resources (files, sockets) before the object is garbage collected; it is deprecated since Java 9.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Deleting objects without references', false, 2), ('C', 'Finalising the types of variables declared in a class', false, 3), ('D', 'Releasing non-Java resources held by an object before it is garbage collected', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are benefits of using stored procedures EXCEPT:', null, 'Stored procedures increase code reuse; ''code reuse is minimal'' is not a benefit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A single statement can execute multiple lines of T-SQL code', false, 1), ('B', 'Code reuse is minimal', true, 2), ('C', 'Create once, call many times and from many applications', false, 3), ('D', 'Users can be given access to execute a stored procedure without giving permission to the objects accessed by the stored procedure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Locking, a concurrency control measure in databases, cannot prevent:', null, 'Locking prevents lost updates, dirty reads and non-repeatable reads; foreign keys are enforced by integrity constraints, not by locking.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dirty reads', false, 1), ('B', 'Inconsistent analysis or non-repeatable reads', false, 2), ('C', 'Lost updates', false, 3), ('D', 'Violation of a foreign key constraint', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following are all relational database management solutions EXCEPT:', null, 'ASP.NET is a web application framework, not a database management system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ASP.NET', true, 1), ('B', 'MS SQL Server 2008', false, 2), ('C', 'Oracle Express Edition', false, 3), ('D', 'MySQL', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pair programming is a(n):', null, 'Pair programming (two programmers at one workstation) is an agile practice from Extreme Programming.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Scripting language', false, 1), ('B', 'Programming language', false, 2), ('C', 'Agile system development technique', true, 3), ('D', 'Partnership between a software and a hardware programmer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following cannot be used to determine the quality of software?', null, 'Quality is judged by conformance to requirements, fitness for purpose and user satisfaction, not by high cost.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Level of satisfaction', false, 1), ('B', 'High cost', true, 2), ('C', 'Conformance to requirements', false, 3), ('D', 'Fitness for purpose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'IIS in the Windows operating system is the equivalent of ______________ in Linux.', null, 'IIS is Microsoft''s web server; Apache HTTP Server is the common Linux equivalent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'X Window', false, 1), ('B', 'iptables', false, 2), ('C', 'Apache', true, 3), ('D', 'Sendmail', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The operations ''push'' and ''pop'' are applied on:', null, 'Push adds to and pop removes from the top of a stack (LIFO).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Arrays', false, 1), ('B', 'Binary trees', false, 2), ('C', 'Stacks', true, 3), ('D', 'Enums', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The simplest form of the Boolean expression F = BC + BC'' + BA is: (C'' means NOT C.)', null, 'BC + BC'' = B, and B + BA = B (absorption), so F = B.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'F = B + BA', false, 1), ('B', 'F = A + B', false, 2), ('C', 'F = A + BC', false, 3), ('D', 'F = B', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The result of the postfix expression 20, 30, +, 50, 40, -, * is:', null, '20 30 + gives 50; 50 40 - gives 10; 50 x 10 = 500.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '500', true, 1), ('B', '300', false, 2), ('C', '140', false, 3), ('D', '60', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______________ is not a type of software testing.', null, 'Unit, integration and beta testing are testing types; ''Boolean testing'' is not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Integration testing', false, 1), ('B', 'Beta testing', false, 2), ('C', 'Unit testing', false, 3), ('D', 'Boolean testing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Shell scripting is mostly used to:', null, 'Shell scripts automate commands of the operating system''s command-line interpreter (shell).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Program the operating system of Windows, UNIX, etc.', false, 1), ('B', 'All of the above', false, 2), ('C', 'Program the command line of an operating system', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Operator overloading in OOP is an example of:', null, 'Operator overloading gives one operator different meanings for different types: compile-time polymorphism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Encapsulation', false, 1), ('B', 'Polymorphism', true, 2), ('C', 'Garbage collection', false, 3), ('D', 'Inheritance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. On switching in networks:
a) Discuss the differences between circuit switching and packet switching. (5 marks)
b) Provide an example of each of the two modes of switching. (2 marks)', 'a) Differences:
1. Path - circuit switching sets up a dedicated physical/ logical path between the two ends before any data are sent; in packet switching there is no dedicated path, and each packet is routed through shared links (in datagram mode each packet may take a different route).
2. Phases - circuit switching has three phases (set-up, data transfer, tear-down); datagram packet switching sends at once with no set-up.
3. Use of resources - in circuit switching the bandwidth is reserved for the whole call even when nobody is talking, so it is wasted; packet switching shares links among many users on demand (statistical multiplexing), so it is efficient for bursty data.
4. Delay and quality - circuit switching gives a constant delay and guaranteed bandwidth, good for real-time voice; packet switching has variable delay (queuing at routers), and packets may be lost or arrive out of order, so protocols such as TCP must handle this.
5. Data format - circuit switching carries a continuous bit stream with no addressing per unit; packet switching splits data into packets with headers (addresses, sequence numbers) and routers store and forward them.
6. Robustness and cost - if a link fails a circuit is broken; packets can be re-routed around failures. Circuit calls are charged by time and distance; packet services are usually charged by volume or flat rate.
b) Examples: circuit switching - the traditional public switched telephone network (PSTN) and ISDN calls; packet switching - the Internet (IP networks), and X.25 and Frame Relay networks.', null, '[{"point": "a) Any five differences (1 each): dedicated path set up before transfer vs no dedicated path, packets routed independently; call set-up/ tear-down phases vs none (datagram); resources reserved for the whole call (wasted when idle) vs shared on demand (efficient, statistical multiplexing); constant delay, guaranteed bandwidth vs variable delay, queuing, possible loss/ out-of-order packets; data in a continuous stream vs packets with headers and store-and-forward; billing by time/ distance vs by volume; less robust to link failure vs re-routes around failures (5)", "marks": 5}, {"point": "b) Examples (1 each): circuit switching - traditional telephone network (PSTN), ISDN; packet switching - the Internet/ IP networks, X.25, Frame Relay, e-mail/ web traffic (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Write the Boolean expression for the circuit shown in the figure. (6 marks)', 'Reading the circuit from left to right:
- Top AND gate: inputs A and B, output A.B.
- OR gate: inputs B and C, output B + C.
- Lower AND gate: inputs C and B, output B.C.
- Middle AND gate: inputs (B + C) and B.C, output (B + C).(B.C).
- Final OR gate: Q = A.B + (B + C).(B.C).
Simplification: (B + C).BC = B.BC + C.BC = BC + BC = BC, so Q = AB + BC = B(A + C).
Check with a truth table: Q = 1 only when B = 1 and at least one of A or C is 1 (rows ABC = 011, 110, 111).', null, '[{"point": "Top AND gate output = A.B (1)", "marks": 1}, {"point": "OR gate output = B + C; lower AND gate output = B.C (1)", "marks": 1}, {"point": "Middle AND gate output = (B + C).(B.C) (1)", "marks": 1}, {"point": "Q = A.B + (B + C).(B.C) (2)", "marks": 2}, {"point": "Simplified: (B + C).BC = BC, so Q = AB + BC = B(A + C) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict3y-2012-circuit.png')
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. In Java programming:
a) What is an interface? (3 marks)
b) Explain briefly with the help of a Java code illustration. (4 marks)', 'a) An interface in Java is a reference type that declares a set of method signatures (abstract methods) and constants, without implementations, which a class promises to provide - it is a contract. An interface cannot be instantiated. A class implements an interface with the keyword implements and must give bodies for all its abstract methods (or be declared abstract). A class can extend only one class but can implement many interfaces, so interfaces give a form of multiple inheritance of type. Interface fields are implicitly public static final, and methods are implicitly public abstract (since Java 8 interfaces may also have default and static methods). Interfaces support abstraction, loose coupling and polymorphism.
b) Example:
interface Shape {
    double area();            // abstract method: no body
}
class Circle implements Shape {
    private double r;
    Circle(double r) { this.r = r; }
    public double area() { return Math.PI * r * r; }
}
class Rectangle implements Shape {
    private double w, h;
    Rectangle(double w, double h) { this.w = w; this.h = h; }
    public double area() { return w * h; }
}
public class Test {
    public static void main(String[] args) {
        Shape s1 = new Circle(2);
        Shape s2 = new Rectangle(3, 4);
        System.out.println(s1.area());   // 12.566...
        System.out.println(s2.area());   // 12.0
    }
}
Shape defines what every shape must do (area()); Circle and Rectangle decide how. Code that uses a Shape reference works with any class that implements the interface (polymorphism).', null, '[{"point": "a) Definition: a reference type that declares a set of abstract methods (and constants) that a class promises to implement - a contract; cannot be instantiated (1.5)", "marks": 1.5}, {"point": "a) Features/ uses (any two): a class can implement many interfaces (multiple inheritance of type); used for abstraction and loose coupling/ polymorphism; fields are public static final; since Java 8 default and static methods allowed (1.5)", "marks": 1.5}, {"point": "b) Correct code: interface declared with method signature(s) (1)", "marks": 1}, {"point": "b) Class(es) using ''implements'' and providing the method bodies (2)", "marks": 2}, {"point": "b) Use through an interface reference showing polymorphism, with brief explanation (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Enhancement of the Civil Service Information System (CSIS)
The RCSC would like to enhance its online information system for the civil service - the Civil Service Information System (CSIS) - to rationalise processes and include new features. Consider that you are the manager and know the following:
a. Enhancement of the existing, complex system will require experienced and expert programmers to do the work.
b. There is limited user involvement.
c. The system requires high reliability.
d. A budget is available for only this fiscal year.

1. Formulate a plan for the project "Enhancement of CSIS". (10 marks)', 'Project plan: Enhancement of CSIS
1. Objectives and scope - list the processes to be rationalised and the new features (e.g. online transfers, leave, appraisal), what is out of scope, and success measures (e.g. processing time, uptime). Get sign-off from the RCSC management.
2. Organisation - project sponsor (RCSC), project manager, a small team of experienced developers who know the existing CSIS (or contracted experts), a business analyst, a tester/ QA, a database administrator and named RCSC focal persons.
3. Schedule (must finish within the fiscal year, e.g. 12 months):
- Month 1: study of the existing system and documentation, detailed requirements for the enhancements, prioritised list (must-have first).
- Months 2-3: design of changes (architecture, database, interfaces), test plan.
- Months 3-9: development in increments, each followed by testing and a short user review.
- Months 9-10: system, integration, performance and user acceptance testing; security testing.
- Month 11: data migration, deployment with a rollback plan, training of users and administrators.
- Month 12: support, review, close-out report; documentation handed over.
Shown as a Gantt chart with milestones.
4. Budget - costs of staff/ contracts, hardware/ software and training, matched to this year''s budget, with a contingency; payments tied to milestones.
5. Quality and reliability - coding standards, code reviews, regression testing of existing functions, backups and a tested rollback.
6. Risk management - risk register (key risks: budget lapse, loss of expert staff, low user input) with owners and responses.
7. Communication - since user involvement is limited, plan fixed short review sessions, demos at the end of each increment and monthly progress reports to management; formal acceptance at the end.', null, '[{"point": "Project scope and objectives defined (enhancements, processes to rationalise) and team/ roles (project manager, expert developers, analyst, tester, RCSC focal users) (2)", "marks": 2}, {"point": "Phases/ activities with timeline fitting the single fiscal year: requirements study of existing CSIS, design, development in increments, testing, deployment/ data migration, training, review (Gantt chart/ milestones) (4)", "marks": 4}, {"point": "Budget and resource plan matched to this year''s funds; procurement/ hiring of experienced programmers (1)", "marks": 1}, {"point": "Quality/ reliability plan (reviews, testing, backup/ rollback) and risk plan (1)", "marks": 1}, {"point": "Communication/ user involvement plan despite limited involvement, monitoring and reporting, sign-off (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Enhancement of the Civil Service Information System (CSIS)
The RCSC would like to enhance its online information system for the civil service - the Civil Service Information System (CSIS) - to rationalise processes and include new features. Consider that you are the manager and know the following:
a. Enhancement of the existing, complex system will require experienced and expert programmers to do the work.
b. There is limited user involvement.
c. The system requires high reliability.
d. A budget is available for only this fiscal year.

2. Which software development life cycle (SDLC) model would you recommend, and why? Explain the model''s suitability. (10 marks)', 'Recommended model: the V-model (a waterfall-type, plan-driven model). (A waterfall or incremental model with fixed scope is also acceptable if justified in the same way.)
The V-model follows sequential phases - requirements, system design, architectural design, module design, coding - and for each development phase a matching test level is planned at the same time: unit testing (module design), integration testing (architecture), system testing (system design) and acceptance testing (requirements).
Suitability for this project:
1. Experienced, expert programmers enhancing an existing system - the system and its domain are known, so requirements can be fixed at the start and a plan-driven model works well.
2. Limited user involvement - the V-model needs users mainly at the start (requirements) and the end (acceptance), unlike agile or prototyping, which depend on frequent user feedback.
3. High reliability - every phase has a planned verification and validation step and test cases are written early, so defects are found early and the system is thoroughly tested; good documentation supports maintenance.
4. Budget for only this fiscal year - scope, cost and schedule are estimated at the start with clear milestones, which makes it easier to finish within the year and to control spending.
Why not others: agile/ Scrum and prototyping need heavy, continuous user involvement and allow scope to change, which risks the budget; the spiral model suits large, high-risk new systems and is costly and slow.
Limitations: changes late in the project are costly, so requirements must be carefully reviewed and signed off at the start.', null, '[{"point": "Model named and described (e.g. waterfall/ V-model, or incremental with a fixed plan) with its phases (3)", "marks": 3}, {"point": "Suitability linked to each condition: experienced/ expert programmers on a known existing system; limited user involvement (requirements fixed up front, little need for frequent feedback); high reliability (V-model test planning/ verification and validation at each phase); budget for one fiscal year (fixed scope, schedule and cost estimated early, clear milestones) (5)", "marks": 5}, {"point": "Why other models fit less well (e.g. prototyping, agile/ Scrum need high user involvement; spiral is costly and long), or limits of the choice and how they are handled (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Enhancement of the Civil Service Information System (CSIS)
The RCSC would like to enhance its online information system for the civil service - the Civil Service Information System (CSIS) - to rationalise processes and include new features. Consider that you are the manager and know the following:
a. Enhancement of the existing, complex system will require experienced and expert programmers to do the work.
b. There is limited user involvement.
c. The system requires high reliability.
d. A budget is available for only this fiscal year.

3. What risk management activities/ processes would you undertake? Explain risk identification methods and treatments. (10 marks)', 'Risk management activities:
1. Risk management planning - decide how risks will be handled, who is responsible, and how often they are reviewed.
2. Risk identification - list what could go wrong (e.g. budget lapses at the end of the fiscal year, expert programmers leave, users unavailable to give requirements or test, new features break existing functions, data loss during migration, security weaknesses).
3. Risk analysis - rate each risk''s probability and impact (qualitatively, e.g. high/ medium/ low, or quantitatively), compute exposure (probability x impact), and rank them in a risk register.
4. Risk response planning - choose a treatment and an owner for each important risk.
5. Monitoring and control - review the register at every progress meeting, watch triggers, add new risks and check that responses work.
Risk identification methods: brainstorming with the team and stakeholders; checklists and lessons learned from earlier projects; expert judgement and the Delphi technique; interviews; SWOT analysis; assumption and constraint analysis; reviewing the plan, WBS and documentation; cause-and-effect (fishbone) diagrams.
Risk treatments:
- Avoid - change the plan to remove the risk, e.g. leave a high-risk feature out of this year''s scope.
- Reduce/ mitigate - lower probability or impact, e.g. document the code and pair experts with in-house staff so knowledge is not lost; extensive regression testing and backups for reliability.
- Transfer - pass the risk to another party, e.g. a fixed-price contract with penalties, or warranties from vendors.
- Accept - for small risks, accept them and keep a contingency reserve of time and money.', null, '[{"point": "Risk management process: plan, identify, analyse (probability x impact, risk register), plan responses, monitor and control/ review throughout (4)", "marks": 4}, {"point": "Risk identification methods (any three): brainstorming, checklists/ past project lessons, expert judgement/ Delphi, interviews, SWOT, assumption analysis, documentation/ WBS review, cause-and-effect diagrams (3)", "marks": 3}, {"point": "Treatments (avoid, reduce/ mitigate, transfer, accept) each explained with a project example (e.g. budget lapse, key programmer leaving, low user input, reliability failures) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Enhancement of the Civil Service Information System (CSIS)
The RCSC would like to enhance its online information system for the civil service - the Civil Service Information System (CSIS) - to rationalise processes and include new features. Consider that you are the manager and know the following:
a. Enhancement of the existing, complex system will require experienced and expert programmers to do the work.
b. There is limited user involvement.
c. The system requires high reliability.
d. A budget is available for only this fiscal year.

4. What do you think is the effect of software quality and schedule on cost? Describe at least five software quality attributes. (10 marks)', 'Effect of quality and schedule on cost:
- Quality: building in quality (reviews, standards, testing) adds cost during development, but defects found late - in testing or after release - cost many times more to fix than those found in requirements or design. Poor quality causes rework, failures, support and maintenance costs and loss of users'' trust. So a moderate investment in quality lowers the total life-cycle cost; too little quality raises it.
- Schedule: cost, time, scope and quality are linked (the project management triangle). Shortening the schedule (crashing) usually raises cost - more staff, overtime, expensive experts - and adding people late can slow work further (Brooks''s law); it also tends to lower quality. Delays raise cost too (staff and overheads for longer, and for CSIS the risk that the fiscal-year budget lapses). An optimal, realistic schedule gives the lowest cost.
Software quality attributes (ISO/IEC 25010 and McCall):
1. Reliability - the system works correctly without failure for a given time under given conditions (e.g. CSIS available and accurate).
2. Usability - easy to learn and use; clear screens, help and error messages.
3. Efficiency/ performance - good response time and sensible use of CPU, memory and network.
4. Maintainability - easy to understand, change, correct and test (modular, documented code).
5. Portability - can be moved to another platform/ environment with little effort.
6. Security - protects data from unauthorised access and changes (confidentiality, integrity).
7. Functionality/ correctness - does what the requirements say. (Also scalability, availability, interoperability.)', null, '[{"point": "Quality and cost: higher quality costs more to build (reviews, testing) but lowers rework and maintenance (cost of poor quality, defects cheaper to fix early); total life-cycle cost lower (2)", "marks": 2}, {"point": "Schedule and cost: compressing the schedule raises cost (more staff, overtime, Brooks''s law) and lowers quality; delays also raise cost; the triple constraint of scope, time, cost and quality (3)", "marks": 3}, {"point": "Five quality attributes described (1 each): reliability, usability, efficiency/ performance, maintainability, portability, functionality/ correctness, security, scalability, availability (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Enhancement of the Civil Service Information System (CSIS)
The RCSC would like to enhance its online information system for the civil service - the Civil Service Information System (CSIS) - to rationalise processes and include new features. Consider that you are the manager and know the following:
a. Enhancement of the existing, complex system will require experienced and expert programmers to do the work.
b. There is limited user involvement.
c. The system requires high reliability.
d. A budget is available for only this fiscal year.

5. Explain software testing methods and the levels of testing. (10 marks)', 'Testing methods:
1. Black-box (functional) testing - the tester checks inputs and outputs against the requirements without looking at the code; techniques include equivalence partitioning, boundary value analysis, decision tables and state transition testing.
2. White-box (structural, glass-box) testing - tests are designed from the internal code and logic to exercise statements, branches, conditions and paths (coverage); usually done by developers.
3. Grey-box testing - combines both, with partial knowledge of the internals (e.g. database structure).
4. Static testing - reviewing documents and code without running them (inspections, walkthroughs, code reviews, static analysis tools); dynamic testing runs the software.
5. Manual vs automated testing - automated test scripts are valuable for repeated regression tests.
Levels of testing:
1. Unit testing - each module, class or function is tested on its own, usually by the developer, often white-box.
2. Integration testing - units are combined and the interfaces between them are tested (top-down, bottom-up, sandwich or big-bang approaches).
3. System testing - the complete, integrated system is tested against the requirements: functional testing and non-functional testing such as performance/ load, security, usability, recovery and compatibility testing.
4. Acceptance testing - users or the client (here RCSC) test the system in a realistic environment to decide whether to accept it: user acceptance testing, alpha testing (at the developer''s site) and beta testing (by real users at their sites).
Regression testing is repeated at every level after changes - very important when enhancing an existing system like CSIS, to make sure old functions still work.', null, '[{"point": "Testing methods: black-box (functional; equivalence partitioning, boundary values) and white-box (structural; statement/ branch/ path coverage) explained; grey-box; static (reviews, inspections, walkthroughs) vs dynamic; manual vs automated (5)", "marks": 5}, {"point": "Levels: unit testing; integration testing (top-down, bottom-up, big bang); system testing (functional and non-functional: performance, load, security, recovery); acceptance testing (UAT, alpha, beta); regression testing after changes (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: LAN and IT services for DrukIT
You have been recruited as a systems administrator in a newly established company named DrukIT. The company deals in the sale of electronic equipment. The company has over 100 employees in different divisions, and all the divisions are housed in the same building. The company plans to open sales counters in other districts. The organisation has no IT infrastructure. The organisation, however, intends to set up a Local Area Network and have the following IT services:
1. A fast and secure local area network with a dedicated Internet connection, available 24/7.
2. A private e-mail facility for all the employees.
3. A small in-house database to manage the personnel information of the company. The database should be able to generate information on the personal details of employees (name, address, age and qualification). The system should generate details about employee leave status. Every employee is entitled to a total of one month of leave in a year. The leave can be taken as a full month or on random days.
4. A company website to upload information about the business of the company.
5. The company will buy business solution software to manage the business, which includes sales, accounting and supplier-related work.
6. The business solution software is a client-server, distributed .NET Windows application.
7. The sales counters in the districts will use the client version of the business solution to update sales information and check stock availability.
8. These sales counters must be able to access the business solution software in a reliable and secure manner.
9. The sales people in the districts should also be able to access resources on the company LAN at the head office.

1. Answer the following:
(i) List all the network equipment, servers, power supply requirements and other items required from the ISP, such as domain name registration, that may be required in setting up the LAN and will incur cost to the company. Also describe the use of the network equipment. (5 marks)
(ii) What is a layer 3 switch? How is it different from a bridge? (5 marks) (10 marks)', '(i) Items that will cost the company:
Network equipment and its use:
- Router/ firewall (UTM) - connects the LAN to the Internet, gives NAT, firewall protection and terminates VPNs from the sales counters.
- Core layer 3 switch - the centre of the LAN; connects floor switches and servers, routes between VLANs (divisions).
- Access switches (managed, PoE) on each floor - connect PCs, printers and access points.
- Wireless access points and a controller - Wi-Fi for laptops and mobiles.
- Structured cabling (Cat 6, fibre between floors), patch panels, racks, NICs.
Servers: domain controller with DNS/ DHCP and file/ print services; mail server; database server for personnel and the business solution; .NET business application server; web server (or hosted outside); backup server/ NAS with tape or cloud backup.
Power and environment: online UPS for servers and network devices, voltage stabilisers and surge protection, a diesel generator for 24/7 operation, and air conditioning in the server room.
From the ISP: a dedicated leased line (with a backup link) for 24/7 Internet, static public IP addresses, registration of the domain name (e.g. drukit.bt or drukit.com.bt) and DNS hosting, and web/ mail hosting if not run in-house.
(ii) A layer 3 switch is a multilayer switch that does both switching and routing. It forwards frames inside a VLAN using MAC addresses (layer 2) like a normal switch, and it can also route packets between VLANs/ subnets using IP addresses (layer 3), in hardware (ASICs), so inter-VLAN routing is at wire speed. It is used as the core switch of a LAN.
Difference from a bridge: a bridge works only at layer 2, filtering and forwarding frames by MAC address between two (or a few) LAN segments; it cannot route between networks or understand IP addresses, so all connected segments remain one broadcast domain. Bridges have few ports and were often software-based and slower. A layer 3 switch has many ports, separates broadcast domains with VLANs/ subnets and routes between them, and gives much higher performance.', null, '[{"point": "(i) Network equipment listed with use (any): router/ firewall (Internet and VPN), core/ layer 3 and access switches (connect PCs, VLANs), wireless access points, structured cabling, patch panels, racks, NICs (2)", "marks": 2}, {"point": "(i) Servers: file/ domain (AD/ DHCP/ DNS), mail server, database server, business application (.NET) server, web server (or hosted), backup (1)", "marks": 1}, {"point": "(i) Power: UPS, voltage stabilisers/ surge protection, generator; air conditioning in server room (1)", "marks": 1}, {"point": "(i) From ISP: dedicated leased line with static public IP addresses, domain name registration (.bt) and DNS hosting, web hosting if outside (1)", "marks": 1}, {"point": "(ii) Layer 3 switch: a switch that also routes - forwards frames by MAC address at layer 2 within a VLAN and routes between VLANs/ subnets by IP address at layer 3 in hardware (ASICs), fast inter-VLAN routing (2.5)", "marks": 2.5}, {"point": "(ii) Difference from a bridge: bridge works only at layer 2 using MAC addresses, joins two (few) LAN segments, one broadcast domain, usually software-based and slower, few ports; layer 3 switch many ports, separates broadcast domains, routes by IP (2.5)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: LAN and IT services for DrukIT
You have been recruited as a systems administrator in a newly established company named DrukIT. The company deals in the sale of electronic equipment. The company has over 100 employees in different divisions, and all the divisions are housed in the same building. The company plans to open sales counters in other districts. The organisation has no IT infrastructure. The organisation, however, intends to set up a Local Area Network and have the following IT services:
1. A fast and secure local area network with a dedicated Internet connection, available 24/7.
2. A private e-mail facility for all the employees.
3. A small in-house database to manage the personnel information of the company. The database should be able to generate information on the personal details of employees (name, address, age and qualification). The system should generate details about employee leave status. Every employee is entitled to a total of one month of leave in a year. The leave can be taken as a full month or on random days.
4. A company website to upload information about the business of the company.
5. The company will buy business solution software to manage the business, which includes sales, accounting and supplier-related work.
6. The business solution software is a client-server, distributed .NET Windows application.
7. The sales counters in the districts will use the client version of the business solution to update sales information and check stock availability.
8. These sales counters must be able to access the business solution software in a reliable and secure manner.
9. The sales people in the districts should also be able to access resources on the company LAN at the head office.

2. Answer the following:
(i) Draw a layout of the local area network, with clear labels, that exhaustively captures the specified requirements of the company. (5 marks)
(ii) Name the protocols that function on a local area network, along with their functions. (5 marks) (10 marks)', '(i) Layout (drawn and labelled):
Internet (ISP leased line, plus backup link) -> edge router -> firewall/ UTM (also VPN gateway).
DMZ off the firewall: web server (company website) and mail gateway/ mail server.
Inside: core layer 3 switch (in the server room, on UPS) connected to:
- Server farm: domain controller with DNS/ DHCP, database server (personnel and leave database), business solution (.NET) application server, file/ print server, backup server/ NAS.
- Access switches on each floor, with a VLAN per division (e.g. Sales, Accounts, Administration/ HR, Management), connected to PCs, network printers and wireless access points (separate guest Wi-Fi VLAN).
Remote: district sales counters and travelling sales people connect over the Internet through VPN tunnels to the firewall (site-to-site VPN for counters, client VPN for sales people), reaching the business application and LAN resources.
UPS and generator supply the server room and network racks.
(ii) Protocols on a LAN and their functions:
1. Ethernet (IEEE 802.3) - frame format, MAC addressing and access to the wired medium; Wi-Fi (IEEE 802.11) for wireless access.
2. ARP - finds the MAC address that matches an IP address on the local network.
3. IP - logical addressing and routing of packets between subnets/ VLANs.
4. TCP and UDP - transport: TCP reliable, connection-oriented; UDP fast, connectionless.
5. DHCP - automatically gives IP address, mask, gateway and DNS to hosts.
6. DNS - translates names (e.g. server names, websites) into IP addresses.
7. ICMP - error reporting and diagnostics (ping).
8. STP (802.1D/ RSTP) - prevents switching loops; 802.1Q - VLAN tagging between switches.
9. SMB/ CIFS - file and printer sharing; LDAP/ Kerberos - directory look-ups and authentication; SNMP - network monitoring.', null, '[{"point": "(i) Labelled LAN diagram: Internet/ ISP leased line - router/ firewall - DMZ (web, mail) - core layer 3 switch - access switches per division/ floor with VLANs - PCs, printers, Wi-Fi APs; server farm (AD/ DNS/ DHCP, database, .NET business application, file, backup); UPS (3)", "marks": 3}, {"point": "(i) Remote access shown: VPN from district sales counters and sales people to the firewall (2)", "marks": 2}, {"point": "(ii) Any five protocols with functions (1 each): Ethernet (IEEE 802.3) and Wi-Fi (802.11); ARP; IP; TCP/ UDP; DHCP; DNS; ICMP; STP (802.1D); VLAN tagging (802.1Q); SMB/ file sharing; SNMP; LDAP/ Kerberos (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: LAN and IT services for DrukIT
You have been recruited as a systems administrator in a newly established company named DrukIT. The company deals in the sale of electronic equipment. The company has over 100 employees in different divisions, and all the divisions are housed in the same building. The company plans to open sales counters in other districts. The organisation has no IT infrastructure. The organisation, however, intends to set up a Local Area Network and have the following IT services:
1. A fast and secure local area network with a dedicated Internet connection, available 24/7.
2. A private e-mail facility for all the employees.
3. A small in-house database to manage the personnel information of the company. The database should be able to generate information on the personal details of employees (name, address, age and qualification). The system should generate details about employee leave status. Every employee is entitled to a total of one month of leave in a year. The leave can be taken as a full month or on random days.
4. A company website to upload information about the business of the company.
5. The company will buy business solution software to manage the business, which includes sales, accounting and supplier-related work.
6. The business solution software is a client-server, distributed .NET Windows application.
7. The sales counters in the districts will use the client version of the business solution to update sales information and check stock availability.
8. These sales counters must be able to access the business solution software in a reliable and secure manner.
9. The sales people in the districts should also be able to access resources on the company LAN at the head office.

3. Answer the following:
(i) How would you set up the private e-mail facility? List all the required software and connectivity requirements. (5 marks)
(ii) What is SMTP? Briefly discuss how it works. (5 marks) (10 marks)', '(i) Setting up the private e-mail facility:
1. Register the company domain (e.g. drukit.bt) and create DNS records: an MX record pointing to the mail server, an A record for it, and SPF, DKIM and DMARC records against spoofing.
2. Install a mail server - e.g. Microsoft Exchange (fits a Windows/ .NET environment and Active Directory) or open-source Postfix (SMTP) with Dovecot (IMAP/ POP3) or Zimbra - on a server behind the firewall (or a mail gateway in the DMZ).
3. Create mailboxes for all employees (linked to directory accounts), set quotas, groups and policies.
4. Configure clients (Outlook/ Thunderbird) and webmail; secure everything with TLS (an SSL certificate), antispam and antivirus filtering, and regular backups.
Software needed: server operating system; mail server software (MTA plus IMAP/ POP3 service); webmail; antivirus/ antispam; mail clients; directory service; SSL certificate.
Connectivity needed: a dedicated 24/7 Internet connection with a static public IP address; DNS hosting; firewall/ NAT rules opening SMTP (25), submission (587), IMAPS/ POP3S (993/ 995) and HTTPS (443) for webmail; the LAN for staff; VPN or webmail for staff at the sales counters.
(ii) SMTP (Simple Mail Transfer Protocol) is the application-layer protocol used to send e-mail from a client to a mail server and to relay it between mail servers. It runs over TCP, on port 25 between servers (port 587 for client submission, with authentication and STARTTLS).
How it works: the sender''s mail client (or server) opens a TCP connection to the SMTP server and they exchange text commands and numbered replies: EHLO (greeting), MAIL FROM:<sender>, RCPT TO:<recipient>, DATA, then the message headers and body ending with a line containing only ''.'', and QUIT. The server answers with codes such as 220 (ready), 250 (OK), 354 (start mail input) and 221 (closing). The sending server looks up the MX record of the recipient''s domain in DNS, connects to that server and relays the message by SMTP; the receiving server stores it in the user''s mailbox, from which the user reads it with POP3 or IMAP (SMTP only pushes mail).', null, '[{"point": "(i) Steps: register domain, DNS MX (and SPF/ DKIM/ DMARC) records; install and configure mail server (e.g. Microsoft Exchange, Postfix/ Dovecot, Zimbra) in DMZ or behind firewall; create user mailboxes; configure clients/ webmail; TLS, antispam/ antivirus, backup (2)", "marks": 2}, {"point": "(i) Software: server OS, mail server software (MTA + POP3/ IMAP), webmail, antivirus/ antispam, mail clients (Outlook/ Thunderbird), directory/ AD integration, SSL certificate (1.5)", "marks": 1.5}, {"point": "(i) Connectivity: dedicated Internet link with static public IP, firewall/ NAT rules for ports 25, 587, 993/ 995, 443; DNS; LAN connection for staff; VPN/ webmail for remote staff (1.5)", "marks": 1.5}, {"point": "(ii) SMTP: Simple Mail Transfer Protocol - application-layer protocol for sending and relaying e-mail between clients and servers and between servers; TCP port 25 (587 submission) (2)", "marks": 2}, {"point": "(ii) How it works: client/ MTA opens TCP connection, EHLO, MAIL FROM, RCPT TO, DATA, message, ''.'', QUIT; server reply codes; DNS MX look-up and relay to recipient''s server, stored in mailbox; collected by POP3/ IMAP (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: LAN and IT services for DrukIT
You have been recruited as a systems administrator in a newly established company named DrukIT. The company deals in the sale of electronic equipment. The company has over 100 employees in different divisions, and all the divisions are housed in the same building. The company plans to open sales counters in other districts. The organisation has no IT infrastructure. The organisation, however, intends to set up a Local Area Network and have the following IT services:
1. A fast and secure local area network with a dedicated Internet connection, available 24/7.
2. A private e-mail facility for all the employees.
3. A small in-house database to manage the personnel information of the company. The database should be able to generate information on the personal details of employees (name, address, age and qualification). The system should generate details about employee leave status. Every employee is entitled to a total of one month of leave in a year. The leave can be taken as a full month or on random days.
4. A company website to upload information about the business of the company.
5. The company will buy business solution software to manage the business, which includes sales, accounting and supplier-related work.
6. The business solution software is a client-server, distributed .NET Windows application.
7. The sales counters in the districts will use the client version of the business solution to update sales information and check stock availability.
8. These sales counters must be able to access the business solution software in a reliable and secure manner.
9. The sales people in the districts should also be able to access resources on the company LAN at the head office.

4. Answer the following:
(i) How would you connect the sales counter terminals securely to the company LAN? Explain your options with the help of diagrams. (5 marks)
(ii) What protocols are available for securing data transfer over the Internet? (5 marks) (10 marks)', '(i) Options:
1. Site-to-site IPsec VPN (recommended) - each sales counter has an Internet connection (broadband or 3G/ 4G) and a small router/ firewall that builds a permanent encrypted IPsec tunnel to the head-office firewall. Counter PCs then reach the .NET business application server as if they were on the LAN. A second link (e.g. mobile data) gives a backup.
Diagram 1: counter PCs - switch - counter router/ firewall - Internet - IPsec tunnel - head-office firewall/ VPN gateway - core switch - application and database servers.
2. Remote-access VPN - travelling sales people run a VPN client (IPsec or SSL VPN) on their laptops and log in with strong (two-factor) authentication, reaching LAN resources (file shares, application).
Diagram 2: laptop with VPN client - Internet - SSL/ IPsec VPN - head-office firewall - LAN.
3. Leased line or MPLS private WAN from the ISP - a private, reliable link to each counter with guaranteed bandwidth; secure but costly for many districts.
(Also: publish the application through remote desktop/ terminal services or a web front end over the VPN, so little data crosses the link.)
Recommendation: site-to-site IPsec VPN for counters and client VPN for sales people - secure (encryption, authentication), cheap and quick to set up; add firewall rules that let counters reach only the business application.
(ii) Protocols that secure data over the Internet:
1. TLS (successor of SSL) - encrypts and authenticates application traffic: HTTPS, secure SMTP/ IMAP/ POP3, FTPS.
2. IPsec (AH for authentication and integrity, ESP for encryption) - secures IP packets; used for VPNs (also L2TP over IPsec).
3. SSH - secure remote login and command execution; SFTP and SCP for secure file transfer.
4. S/MIME and PGP - end-to-end encryption and signing of e-mail.
5. VPN protocols such as OpenVPN and WireGuard; WPA2/ WPA3 for the wireless part; DNSSEC for authentic DNS answers; Kerberos for secure authentication.', null, '[{"point": "(i) Option 1: site-to-site IPsec VPN over Internet (broadband/ 3G-4G) between counter router/ firewall and head-office firewall, with diagram (2)", "marks": 2}, {"point": "(i) Option 2: remote-access (client/ SSL) VPN for individual laptops of sales people; Option 3: leased line/ MPLS private WAN (reliable, costly); or remote desktop/ terminal services over VPN; backup link (2)", "marks": 2}, {"point": "(i) Recommendation with reasons (security, reliability, cost) and diagrams labelled (1)", "marks": 1}, {"point": "(ii) Any five protocols with purpose (1 each): TLS/ SSL (HTTPS, FTPS, SMTPS); IPsec (AH/ ESP, VPNs); SSH and SFTP/ SCP; S/MIME and PGP for e-mail; WPA2/ WPA3 for Wi-Fi links; L2TP/ IPsec, OpenVPN, WireGuard; DNSSEC; Kerberos (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: LAN and IT services for DrukIT
You have been recruited as a systems administrator in a newly established company named DrukIT. The company deals in the sale of electronic equipment. The company has over 100 employees in different divisions, and all the divisions are housed in the same building. The company plans to open sales counters in other districts. The organisation has no IT infrastructure. The organisation, however, intends to set up a Local Area Network and have the following IT services:
1. A fast and secure local area network with a dedicated Internet connection, available 24/7.
2. A private e-mail facility for all the employees.
3. A small in-house database to manage the personnel information of the company. The database should be able to generate information on the personal details of employees (name, address, age and qualification). The system should generate details about employee leave status. Every employee is entitled to a total of one month of leave in a year. The leave can be taken as a full month or on random days.
4. A company website to upload information about the business of the company.
5. The company will buy business solution software to manage the business, which includes sales, accounting and supplier-related work.
6. The business solution software is a client-server, distributed .NET Windows application.
7. The sales counters in the districts will use the client version of the business solution to update sales information and check stock availability.
8. These sales counters must be able to access the business solution software in a reliable and secure manner.
9. The sales people in the districts should also be able to access resources on the company LAN at the head office.

5. Answer the following:
(i) Provide an E-R model for the in-house personnel database. Clearly label the E-R model with all the relevant properties such as cardinality, relationships, multi-valued attributes, etc. (5 marks)
(ii) What do you mean by Data Definition Language (DDL) in SQL? Write down three DDL statements in the context of your E-R model. (5 marks) (10 marks)', '(i) E-R model (drawn):
- Division (division_id, division_name).
- Employee (emp_id [key], name - composite (first, last), address, date_of_birth, age - derived from date_of_birth (dashed oval), qualification - multi-valued (double oval), e.g. Bachelor''s degree and a diploma).
- Leave (leave_id [key], start_date, end_date, no_of_days, leave_type, approved_by).
Relationships:
- Division HAS Employee: 1 to many (each employee in one division).
- Employee TAKES Leave: 1 to many (an employee may take leave as one block of a month or on many random days; each leave record belongs to one employee) - total participation of Leave.
- Derived attribute leave_balance of Employee = 30 days (one month per year) minus the days taken in the year.
In tables, the multi-valued qualification becomes a separate relation Qualification(emp_id, qualification).
(ii) Data Definition Language (DDL) is the part of SQL used to define and change the structure (schema) of the database - tables, columns, keys, constraints, indexes and views - rather than the data in them. Main DDL commands: CREATE, ALTER, DROP, TRUNCATE (and RENAME).
Examples for this model:
1. CREATE TABLE Employee (
     emp_id INT PRIMARY KEY,
     name VARCHAR(100) NOT NULL,
     address VARCHAR(200),
     date_of_birth DATE,
     division_id INT REFERENCES Division(division_id)
   );
2. CREATE TABLE Leave (
     leave_id INT PRIMARY KEY,
     emp_id INT NOT NULL REFERENCES Employee(emp_id),
     start_date DATE NOT NULL,
     end_date DATE NOT NULL,
     no_of_days INT CHECK (no_of_days BETWEEN 1 AND 30)
   );
3. ALTER TABLE Employee ADD phone VARCHAR(15);
(Also: CREATE TABLE Qualification (emp_id INT REFERENCES Employee(emp_id), qualification VARCHAR(100), PRIMARY KEY (emp_id, qualification)); DROP TABLE ...; CREATE INDEX ...)', null, '[{"point": "(i) Entities and keys: Employee (emp_id, name, address, date of birth -> derived age, qualification as multi-valued), Division/ Department, Leave (leave_id, start date, end date, days, type) (2)", "marks": 2}, {"point": "(i) Relationships and cardinality: Division 1:N Employee; Employee 1:N Leave; multi-valued qualification shown (double oval) or as Qualification entity; derived attributes age and leave balance (dashed oval); notation correct (3)", "marks": 3}, {"point": "(ii) DDL defined: SQL statements that define or change the structure (schema) of database objects - CREATE, ALTER, DROP, TRUNCATE (rename); not the data itself (2)", "marks": 2}, {"point": "(ii) Three correct DDL statements for the model, e.g. CREATE TABLE Employee/ Leave with keys, ALTER TABLE add column/ constraint, CREATE INDEX or DROP (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2012-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'mcq', 'In the NIST definition of cloud computing, which of the following is NOT one of the three service models?', null, 'NIST SP 800-145 lists three service models (IaaS, PaaS, SaaS); community cloud is one of its four deployment models (private, community, public, hybrid).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Software as a Service (SaaS)', false, 1), ('B', 'Community cloud', true, 2), ('C', 'Platform as a Service (PaaS)', false, 3), ('D', 'Infrastructure as a Service (IaaS)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
commit;
