-- ME Paper III (Technical, ICT): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the addition of binary numbers (11111) + (11010)?', null, '11111 (31) + 11010 (26) = 57 = 111001.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '111011', false, 1), ('B', '110001', false, 2), ('C', '101100', false, 3), ('D', '111001', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Given the expression a * b + c * d, what would be its postfix notation?', null, 'Multiply before adding: (a*b) + (c*d) becomes ab* cd* + in postfix.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ab * + cd *', false, 1), ('B', 'a * bc + d *', false, 2), ('C', 'ab + cd * *', false, 3), ('D', 'ab * cd * +', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What would be the output of the following C code?
#include<stdio.h>
int main()
{
    char x = 65;
    char y = 0;
    y = x + 5;
    printf("%c, %d\n", x, y);
    return 0;
}', null, 'x holds 65 = ''A'' (printed with %c); y = 70, printed as a number with %d.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a, f', false, 1), ('B', 'a, 70', false, 2), ('C', 'A, 70', true, 3), ('D', 'A, F', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During requirement gathering for a system development, the client says that the system must support 50 concurrent users. This requirement is a', null, 'Supporting 50 concurrent users is a performance (quality, non-functional) requirement, not a function of the system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quality requirement', true, 1), ('B', 'Platform requirement', false, 2), ('C', 'Process requirement', false, 3), ('D', 'Functional requirement', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which scheduling policy is most suitable for a time-shared operating system?', null, 'Round-robin gives each process a time slice in turn - the basis of time-sharing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shortest-Job-First Scheduling', false, 1), ('B', 'Priority Scheduling', false, 2), ('C', 'Round-Robin Scheduling', true, 3), ('D', 'First-Come-First-Serve Scheduling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A technique of temporarily removing inactive programs from the memory of a computer system is called', null, 'Swapping moves inactive processes out of main memory to disk and back.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Scheduler', false, 1), ('B', 'Swapping', true, 2), ('C', 'Semaphore', false, 3), ('D', 'Spooling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a programming language has the capability to produce new data types, it is said to be', null, 'A language that lets programmers define new data types is extensible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reproducible', false, 1), ('B', 'Overloaded', false, 2), ('C', 'Encapsulated', false, 3), ('D', 'Extensible', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''LRU'' page replacement policy is', null, 'LRU = Least Recently Used: the page unused for the longest time is replaced.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Least Recently Used', true, 1), ('B', 'Last Replacement Used', false, 2), ('C', 'Least Required Unit', false, 3), ('D', 'Last Restored Unit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A digital signature is', null, 'A digital signature validates the authenticity (sender) and integrity (unchanged content) of a message.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a hashed value giving identity of correspondents.', false, 1), ('B', 'a unique identification code of a sender.', false, 2), ('C', 'an electronic signature of a sender.', false, 3), ('D', 'a technique used to validate the authenticity and integrity of a message.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a next-generation web content development language, which typically refers to a suite of technologies that allow developers to store data in a readable format?', null, 'XML (eXtensible Markup Language) stores and carries data in a human- and machine-readable form.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'PHP', false, 1), ('B', 'XSL', false, 2), ('C', 'XML', true, 3), ('D', 'HTML', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is TRUE regarding a ''procedure'' in a database?', null, 'A stored procedure is a named block that combines procedural statements (variables, IF, loops) with SQL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They include procedural and SQL statements.', true, 1), ('B', 'They are the same thing as a function.', false, 2), ('C', 'They do not need to have a unique name.', false, 3), ('D', 'They are not created with SQL.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The objective of Use Case Analysis in system design is to', null, 'Use case analysis shows how users (actors) interact with the system to achieve goals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'show perspective of how users interact with the system.', true, 1), ('B', 'show number of users.', false, 2), ('C', 'show number of system components.', false, 3), ('D', 'show overview of dataflow in the system.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the OSI model, the network layer ___________.', null, 'The network layer handles logical addressing and routing of packets to the destination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'takes care of reliable delivery of data across a physical network by packaging, addressing and transmitting.', false, 1), ('B', 'takes care of routing data to a system on the network and handles the addressing and delivery of data.', true, 2), ('C', 'takes care of electrical/light communication across the network media.', false, 3), ('D', 'takes care of reliable transmission of data and it contains protocols.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ODBC stands for _________.', null, 'ODBC = Open Database Connectivity, a standard API for accessing databases.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Optional Database Connection', false, 1), ('B', 'Online Database Connection', false, 2), ('C', 'Open Database Connectivity', true, 3), ('D', 'Offline Database Connection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A function argument is ________.', null, 'An argument is the value passed to a function by the caller; the variable that receives it is the parameter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A way that functions resist accepting the calling program''s values.', false, 1), ('B', 'A variable in the function that receives a value from the calling program.', false, 2), ('C', 'A value returned by the function to the calling program.', false, 3), ('D', 'A value sent to the function by the calling program.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What would be the output of the following Java code?
public class myCode {
    public static void main(String[] args) {
        int a = 10, b = 0;
        if (a / b == 0) {
            System.out.println("Great");
        }
        else
            System.out.println("Not bad");
    }
}', null, 'a / b with b = 0 is integer division by zero: Java throws ArithmeticException at run time.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Great', false, 1), ('B', 'Not bad', false, 2), ('C', 'Run time error', true, 3), ('D', 'Compile time error', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is CORRECT for virtual memory?', null, 'Virtual memory lets more (and larger) processes be in memory at once, increasing the degree of multiprogramming.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It extends the Physical Address.', false, 1), ('B', 'It enhances scope for multiprogramming.', true, 2), ('C', 'It allows for multiple users to use the system.', false, 3), ('D', 'It reduces Internal Fragmentation problem.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The hardware mechanism that enables a device to notify the CPU is called', null, 'A device raises an interrupt to signal the CPU; polling is the CPU checking the device.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Interrupt', true, 1), ('B', 'All of the above', false, 2), ('C', 'System Call', false, 3), ('D', 'Polling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A waiting process is never again able to change state, because other waiting processes hold the resources it has requested. This situation is called', null, 'Processes waiting forever for resources held by each other are in deadlock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Livelock', false, 1), ('B', 'Deadlock', true, 2), ('C', 'Starvation', false, 3), ('D', 'Infinite Blocking', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The number of processes completed per unit time is known as __________.', null, 'Throughput = number of processes completed per unit time.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Capacity', false, 1), ('B', 'Output', false, 2), ('C', 'Throughput', true, 3), ('D', 'Efficiency', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of De Morgan''s theorems states that (X + Y)'' = X'' . Y''. Simply stated, this means that logically there is no difference between:', null, '(X + Y)'' is a NOR gate; X''.Y'' is an AND gate with inverted inputs - they are equivalent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a NAND and an AND gate with inverted inputs', false, 1), ('B', 'a NOR and an AND gate with inverted inputs', true, 2), ('C', 'a NOR and a NAND gate with inverted inputs', false, 3), ('D', 'an AND and a NOR gate with inverted inputs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The hexadecimal equivalent of the octal number 777 is:', null, '777 (octal) = 111 111 111 (binary) = 1 1111 1111 = 1FF (hex) = 511.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FFF', false, 1), ('B', '1FF', true, 2), ('C', 'FF1', false, 3), ('D', 'F1F', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Consider the join of a relation R with relation S. If R has m tuples and S has n tuples, then the maximum size of the join is:', null, 'At most every tuple of R pairs with every tuple of S (Cartesian product): m x n tuples.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'm+n', false, 1), ('B', '(m+n)/2', false, 2), ('C', '2(m+n)', false, 3), ('D', 'mn', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the IP address class if the first two bits of the first octet are fixed at 10.', null, 'Class B addresses start with bits 10 (128-191).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class C', false, 1), ('B', 'Class B', true, 2), ('C', 'Class D', false, 3), ('D', 'Class A', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Suppose a workstation has a clock rate of 25 MHz, which means that the machine is capable of performing 25 million operations per second. Assuming the average instruction takes 2.5 clock cycles, how many instructions can be executed in 100 microseconds?', null, '25 x 10^6 cycles/s x 100 x 10^-6 s = 2500 cycles; 2500 / 2.5 = 1000 instructions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1000 instructions', true, 1), ('B', '1000000 instructions', false, 2), ('C', '100000 instructions', false, 3), ('D', '100 instructions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a star networking topology:', null, 'In a star topology every node is connected to a central hub or switch.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The node at the highest point usually controls the network.', false, 1), ('B', 'Each node is connected to a central hub.', true, 2), ('C', 'Each computer is connected to all other computers.', false, 3), ('D', 'A common cable connects all the nodes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is a zero-day vulnerability?', null, 'A zero-day vulnerability is a flaw not yet known to the vendor, so no patch exists.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A security hole that is unknown to a vendor or a user.', true, 1), ('B', 'A bug in the software that cannot be fixed by a user.', false, 2), ('C', 'A known security hole that is being exploited by the hackers.', false, 3), ('D', 'An error in the software, which is not critical.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Testing is one of the fundamental processes in the software development life cycle, and there are different types of testing. With respect to testing:
a) What do you understand by black-box testing and white-box testing? (2 marks)
b) Who conducts these two types of testing? (1 mark)
c) What is the baseline reference (test cases) for testers to conduct the above two tests? (2 marks)', 'a) Black-box testing tests the software from the outside: the tester gives inputs and checks the outputs against what the system should do, without looking at or knowing the internal code (e.g. functional, system and acceptance testing). White-box (glass-box, structural) testing tests the internal structure: the tester knows the code and designs tests to exercise its statements, branches, loops, conditions and paths (e.g. unit testing, code coverage).
b) Black-box testing is done mainly by independent testers or the quality assurance team, and by end users during acceptance testing - they need not know programming. White-box testing is done mainly by the developers/ programmers (or technically skilled testers) who know the code.
c) For black-box testing the baseline is the requirements specification (SRS), functional specifications, use cases or user stories; test cases are designed with techniques such as equivalence partitioning, boundary value analysis and decision tables. For white-box testing the baseline is the detailed design and the source code itself; test cases are designed to achieve statement, branch/ decision, condition and path coverage (e.g. from control-flow graphs).', null, '[{"point": "a) Black-box: tests functionality against inputs/ outputs without knowing the internal code; white-box: tests internal logic, paths, branches and statements with knowledge of the code (1 each) (2)", "marks": 2}, {"point": "b) Black-box by independent testers/ QA team and end users (system, acceptance testing); white-box by developers/ programmers (unit testing) (1)", "marks": 1}, {"point": "c) Black-box test cases come from the requirements/ specifications (SRS, use cases, user stories; equivalence partitioning, boundary values); white-box test cases come from the design and source code (control-flow paths, statement/ branch/ condition coverage) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. For the network address 10.10.1.0/26, answer the following questions:
a) What is the broadcast address of the network? (1 mark)
b) What is the number of usable IP addresses? (2 marks)
c) What is the subnet mask of this network? (2 marks)', 'a) /26 leaves 32 - 26 = 6 host bits, so each block has 2^6 = 64 addresses: 10.10.1.0 - 10.10.1.63. The broadcast address (all host bits 1) is 10.10.1.63.
b) Usable addresses = 2^6 - 2 = 62 (the network address 10.10.1.0 and the broadcast address 10.10.1.63 cannot be given to hosts). Usable range: 10.10.1.1 - 10.10.1.62.
c) The mask has 26 one-bits: 11111111.11111111.11111111.11000000 = 255.255.255.192.', null, '[{"point": "a) 10.10.1.63 (1)", "marks": 1}, {"point": "b) 32 - 26 = 6 host bits; 2^6 - 2 = 62 usable addresses (10.10.1.1 - 10.10.1.62) (2)", "marks": 2}, {"point": "c) 255.255.255.192 (26 ones: last octet 11000000 = 192) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. In the system analysis phase, a combination of different techniques is used to clearly understand the system requirements. Briefly explain at least five techniques used for gathering system requirements. (1 x 5 = 5 marks)', '1. Interviews - one-to-one or group discussions with users, managers and other stakeholders, using open and closed questions, to learn how work is done and what they need.
2. Questionnaires/ surveys - a set of written questions sent to many users (e.g. staff in all Dzongkhags) to collect facts and opinions quickly and cheaply.
3. Observation - the analyst watches users doing their actual work to see the real process, problems and workarounds that users may not mention.
4. Document/ record analysis - studying existing forms, reports, manuals, policies and the current system''s data to find data items, rules and volumes.
5. Joint Application Development (JAD) workshops/ brainstorming - users, managers and developers meet in structured sessions to agree on requirements together.
6. Prototyping - building a quick model or mock-up of screens so users can see and react to it, which clarifies unclear requirements.
(Also: use cases/ user stories and scenarios, focus groups, background reading/ research of similar systems.)', null, '[{"point": "Any five, each named and briefly explained (1 each): interviews; questionnaires/ surveys; observation; document/ record review; workshops/ JAD sessions; brainstorming/ focus groups; prototyping; use cases/ scenarios; study of existing system (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. In an operating system, different CPU scheduling techniques are used. For the following processes, all the processes arrive at the same time:
Process | Burst time (ms)
P1 | 6
P2 | 8
P3 | 2
P4 | 4
a) Calculate the average waiting time and average turnaround time using First-Come, First-Served (FCFS) scheduling. Assume the order as given in the table. (2 marks)
b) Calculate the average waiting time and average turnaround time using Shortest Job First (SJF) scheduling. (2 marks)
c) In performance and throughput, SJF is much better than FCFS scheduling; still, in some real situations, why would you use FCFS scheduling? (1 mark)', 'a) FCFS - Gantt chart: P1 0-6 | P2 6-14 | P3 14-16 | P4 16-20.
Waiting times: P1 = 0, P2 = 6, P3 = 14, P4 = 16; total 36; average = 36 / 4 = 9 ms.
Turnaround times (completion - arrival): P1 = 6, P2 = 14, P3 = 16, P4 = 20; total 56; average = 56 / 4 = 14 ms.
b) SJF - order P3 (2), P4 (4), P1 (6), P2 (8). Gantt chart: P3 0-2 | P4 2-6 | P1 6-12 | P2 12-20.
Waiting times: P3 = 0, P4 = 2, P1 = 6, P2 = 12; total 20; average = 20 / 4 = 5 ms.
Turnaround times: P3 = 2, P4 = 6, P1 = 12, P2 = 20; total 40; average = 40 / 4 = 10 ms.
c) In real systems the length of the next CPU burst is not known in advance, so true SJF cannot be implemented (it can only be estimated). SJF can also starve long processes if short ones keep arriving. FCFS is simple, has very low scheduling overhead, is fair in arrival order and never starves a process, so it is used where these matter, e.g. batch jobs, print queues and I/O request queues.', null, '[{"point": "a) FCFS Gantt P1 0-6, P2 6-14, P3 14-16, P4 16-20; waiting 0, 6, 14, 16 average 9 ms; turnaround 6, 14, 16, 20 average 14 ms (2)", "marks": 2}, {"point": "b) SJF order P3, P4, P1, P2: Gantt P3 0-2, P4 2-6, P1 6-12, P2 12-20; waiting P1 6, P2 12, P3 0, P4 2 average 5 ms; turnaround 12, 20, 2, 6 average 10 ms (2)", "marks": 2}, {"point": "c) FCFS: burst times are not known in advance in practice (SJF needs them), SJF can starve long jobs, FCFS is simple, fair and has low overhead (e.g. batch, print queues) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Loan Management System for REDCL
The newly established State Owned Enterprise, Rural Enterprise Development Corporation Limited (REDCL), provides financial support to stimulate the growth of cottage and small manufacturing industries in rural Bhutan. It provides micro loans, which are used to finance the start-up or development of small projects and industries in rural areas. The institution has been receiving hundreds of loan applications and it is an overwhelming task to manage, process and approve loans manually. To make loan management easier and effective, the office is looking to use information technology to develop a Loan Management System (LMS).
As a start-up, the LMS will be a small standalone system, which will capture the following information:
- The loan applicant''s information with their name, CID, phone number and address. The address information will have village, Gewog and Dzongkhag.
- The applicant can apply for and avail one or more loans, based on loan types. The loan types can be dairy, fishery, poultry, piggery, orchards, vegetables or others.
- The loan will contain information about loan amount, loan type, equated monthly instalment (EMI), payback period, date, and a brief description of the project for which the money will be used.
- Repayment details, which will record amount and date.
- If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but save the history to maintain audit trails.
In relation to the LMS requirements, design and development, answer the following questions.

1. In the given dataset, some attributes of an entity may be multi-valued attributes.
(i) Give two examples of probable multi-valued attributes from the above data. (1 mark)
(ii) What is the problem with multi-valued attributes in database design? (2 marks)
(iii) How can you solve the multi-valued attribute problem? (2 marks) (5 marks)', '(i) Examples: an applicant''s phone number (a person may have several mobile numbers); the loan deadline (repayment due date), which can have several values over time because new dates are agreed and the old ones must be kept. (Repayments of a loan and the loans of one applicant also repeat.)
(ii) A relational table cell must hold one atomic value (first normal form). Storing several values in one field (e.g. ''17111111, 77222222'') makes searching, sorting, validating and updating difficult and error-prone. Storing them in repeated columns (phone1, phone2, deadline1, deadline2 ...) sets an arbitrary limit, wastes space with NULLs and needs table changes when more values are needed. Both cause redundancy and update anomalies.
(iii) Normalise: put the multi-valued attribute in a separate table, one row per value, with the primary key of the owning entity as a foreign key. E.g. Applicant_Phone (CID FK, phone_no, PRIMARY KEY (CID, phone_no)); Loan_Deadline (loan_id FK, deadline_date, agreed_date, reason, PRIMARY KEY (loan_id, deadline_date)). In the E-R model this is a weak entity or a double-ellipse attribute mapped to its own relation.', null, '[{"point": "(i) Any two: applicant phone number(s); loan deadline (original and re-agreed dates); repayments (amount/ date) of a loan; loans/ loan types of an applicant (0.5 each) (1)", "marks": 1}, {"point": "(ii) Violates 1NF (non-atomic values); either several values in one cell (hard to search, update, validate) or repeated columns phone1, phone2 (fixed limit, many NULLs); redundancy and update anomalies (2)", "marks": 2}, {"point": "(iii) Move the multi-valued attribute to a separate table with the parent''s primary key as foreign key, one row per value, composite key, e.g. Applicant_Phone(CID, phone_no); Loan_Deadline(loan_id, deadline_date, agreed_on) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Loan Management System for REDCL
The newly established State Owned Enterprise, Rural Enterprise Development Corporation Limited (REDCL), provides financial support to stimulate the growth of cottage and small manufacturing industries in rural Bhutan. It provides micro loans, which are used to finance the start-up or development of small projects and industries in rural areas. The institution has been receiving hundreds of loan applications and it is an overwhelming task to manage, process and approve loans manually. To make loan management easier and effective, the office is looking to use information technology to develop a Loan Management System (LMS).
As a start-up, the LMS will be a small standalone system, which will capture the following information:
- The loan applicant''s information with their name, CID, phone number and address. The address information will have village, Gewog and Dzongkhag.
- The applicant can apply for and avail one or more loans, based on loan types. The loan types can be dairy, fishery, poultry, piggery, orchards, vegetables or others.
- The loan will contain information about loan amount, loan type, equated monthly instalment (EMI), payback period, date, and a brief description of the project for which the money will be used.
- Repayment details, which will record amount and date.
- If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but save the history to maintain audit trails.
In relation to the LMS requirements, design and development, answer the following questions.

2. To design a database for the LMS:
(i) Create an E-R model for the data described above. State any assumptions you make and indicate all the constraints and relationships in your model. (10 marks)
(ii) Using SQL DDL, create the Loan and Applicant tables. Make reasonable assumptions about data types and the necessary data integrity constraints and the relationship required between the two tables. (4 + 6 = 10 marks) (20 marks)', '(i) E-R model (drawn). Assumptions: CID (11 digits) uniquely identifies an applicant; each loan belongs to exactly one applicant; an applicant may have zero or more loans; the address is a composite attribute (village, gewog, dzongkhag); phone may be multi-valued; every loan has one type; the deadline history is kept as a separate entity and the latest row is the current deadline.
Entities and attributes (PK underlined in the drawing):
Applicant (CID PK, name, phone {multi-valued}, address (village, gewog, dzongkhag))
Loan_Type (type_id PK, type_name: dairy, fishery, poultry, piggery, orchards, vegetables, others)
Loan (loan_id PK, amount, EMI, payback_period_months, loan_date, project_description)
Repayment (repayment_id PK, amount, repayment_date) - or weak entity of Loan
Loan_Deadline (loan_id + deadline_date as key, agreed_on, remarks) - weak entity keeping deadline history
Relationships: Applicant 1 - N Loan (applies/ avails; a loan must have an applicant - total participation); Loan_Type 1 - N Loan (is of type); Loan 1 - N Repayment (repaid by); Loan 1 - N Loan_Deadline (has deadline). Constraints: primary keys unique and not null; foreign keys for referential integrity; amount, EMI and repayment amount > 0; payback period > 0; loan type from the list; a new deadline must be later than the previous one; deadline rows are never deleted (audit trail).
(ii) SQL DDL:
CREATE TABLE Applicant (
    cid         CHAR(11)     PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    phone       VARCHAR(15),
    village     VARCHAR(50),
    gewog       VARCHAR(50)  NOT NULL,
    dzongkhag   VARCHAR(50)  NOT NULL
);
CREATE TABLE Loan (
    loan_id        INT           PRIMARY KEY,
    cid            CHAR(11)      NOT NULL,
    loan_type      VARCHAR(20)   NOT NULL
        CHECK (loan_type IN (''Dairy'',''Fishery'',''Poultry'',''Piggery'',''Orchards'',''Vegetables'',''Others'')),
    amount         DECIMAL(12,2) NOT NULL CHECK (amount > 0),
    emi            DECIMAL(10,2) NOT NULL CHECK (emi > 0),
    payback_months INT           NOT NULL CHECK (payback_months > 0),
    loan_date      DATE          NOT NULL DEFAULT CURRENT_DATE,
    description    VARCHAR(500),
    CONSTRAINT fk_loan_applicant FOREIGN KEY (cid) REFERENCES Applicant(cid)
        ON UPDATE CASCADE ON DELETE RESTRICT
);
The foreign key makes the one-to-many relationship (one applicant, many loans) and stops a loan being recorded for a non-existent applicant or an applicant with loans being deleted.', null, '[{"point": "(i) Entities with attributes and keys: Applicant (CID PK, name, village, gewog, dzongkhag), Applicant_Phone, Loan_Type, Loan (loan_id PK, amount, EMI, period, date, description), Repayment, Loan_Deadline (history) (4)", "marks": 4}, {"point": "(i) Relationships and cardinality: Applicant 1-N Loan; Loan_Type 1-N Loan; Loan 1-N Repayment; Loan 1-N Deadline; total participation of Loan in Applicant; constraints (PK, FK, NOT NULL, amount > 0, loan type in list); composite address shown (4)", "marks": 4}, {"point": "(i) Assumptions stated (e.g. CID unique 11 digits, one applicant per loan, EMI fixed, deadline history kept, current deadline = latest) and correct E-R notation (2)", "marks": 2}, {"point": "(ii) Applicant table: CID CHAR(11) PRIMARY KEY, name NOT NULL, phone, village, gewog, dzongkhag NOT NULL with suitable types (4)", "marks": 4}, {"point": "(ii) Loan table: loan_id PK, CID FOREIGN KEY REFERENCES Applicant, loan_type with CHECK list, amount DECIMAL CHECK > 0, emi, payback period, loan_date, description, NOT NULLs, ON DELETE RESTRICT (6)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Loan Management System for REDCL
The newly established State Owned Enterprise, Rural Enterprise Development Corporation Limited (REDCL), provides financial support to stimulate the growth of cottage and small manufacturing industries in rural Bhutan. It provides micro loans, which are used to finance the start-up or development of small projects and industries in rural areas. The institution has been receiving hundreds of loan applications and it is an overwhelming task to manage, process and approve loans manually. To make loan management easier and effective, the office is looking to use information technology to develop a Loan Management System (LMS).
As a start-up, the LMS will be a small standalone system, which will capture the following information:
- The loan applicant''s information with their name, CID, phone number and address. The address information will have village, Gewog and Dzongkhag.
- The applicant can apply for and avail one or more loans, based on loan types. The loan types can be dairy, fishery, poultry, piggery, orchards, vegetables or others.
- The loan will contain information about loan amount, loan type, equated monthly instalment (EMI), payback period, date, and a brief description of the project for which the money will be used.
- Repayment details, which will record amount and date.
- If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but save the history to maintain audit trails.
In relation to the LMS requirements, design and development, answer the following questions.

3. It is mentioned that any changes made to the loan deadline date must maintain audit trails. Explain the importance of maintaining an audit trail in any system. (5 marks)', 'An audit trail is a secure, chronological record of activities in a system - who did what, when, from where, and the old and new values - which ordinary users cannot change or delete.
Importance:
1. Accountability - every change (e.g. extending a loan deadline) can be traced to the officer who made and approved it.
2. Fraud detection and security - unauthorised or suspicious changes (e.g. repeatedly extending deadlines for a relative) can be detected and investigated.
3. Compliance and auditing - internal and external auditors (e.g. the Royal Audit Authority) and regulators need evidence of how decisions were made; financial institutions must keep such records.
4. History and recovery - the full history of a loan (original and revised deadlines, repayments) can be reconstructed, and mistaken changes can be corrected.
5. Dispute resolution - if a borrower disputes a deadline or penalty, the record shows what was agreed and when.
6. Deterrence and trust - knowing actions are logged discourages misuse and builds trust in the system and the institution.', null, '[{"point": "Definition: chronological record of who did what, when (old/ new values) that cannot be altered (1)", "marks": 1}, {"point": "Any four, 1 each: accountability of users; detect and investigate fraud/ unauthorised changes; legal/ regulatory and audit compliance (e.g. auditors, RAA); reconstruct history/ recover data; dispute resolution with borrowers; deterrent; supports trust and transparency (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Loan Management System for REDCL
The newly established State Owned Enterprise, Rural Enterprise Development Corporation Limited (REDCL), provides financial support to stimulate the growth of cottage and small manufacturing industries in rural Bhutan. It provides micro loans, which are used to finance the start-up or development of small projects and industries in rural areas. The institution has been receiving hundreds of loan applications and it is an overwhelming task to manage, process and approve loans manually. To make loan management easier and effective, the office is looking to use information technology to develop a Loan Management System (LMS).
As a start-up, the LMS will be a small standalone system, which will capture the following information:
- The loan applicant''s information with their name, CID, phone number and address. The address information will have village, Gewog and Dzongkhag.
- The applicant can apply for and avail one or more loans, based on loan types. The loan types can be dairy, fishery, poultry, piggery, orchards, vegetables or others.
- The loan will contain information about loan amount, loan type, equated monthly instalment (EMI), payback period, date, and a brief description of the project for which the money will be used.
- Repayment details, which will record amount and date.
- If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but save the history to maintain audit trails.
In relation to the LMS requirements, design and development, answer the following questions.

4. The initial requirement of the LMS is to develop a standalone system, even though organisations use different types of information systems based on their business/ operational needs.
(i) What are the advantages and disadvantages of using a standalone system? (5 marks)
(ii) Briefly explain at least three other types of information systems used by an organisation. (5 marks) (10 marks)', '(i) A standalone system runs on a single computer, not connected to other systems or a network.
Advantages: simple and quick to develop, install and maintain; low cost (no servers or network); works without a network or internet connection; less exposure to network attacks (hacking, malware spreading over the network); easy to control who uses it.
Disadvantages: only one user at one place at a time; branch offices and other staff cannot share or access the data; data are isolated (silos) and must be re-entered in other systems, causing duplication and errors; difficult to scale as applications grow and to integrate with other systems (e.g. banks, online application); the computer is a single point of failure - data can be lost through theft or disk failure unless backups are made manually; no online services for applicants.
(ii) Other types of information systems:
1. Transaction Processing System (TPS) - records day-to-day transactions such as loan disbursements and repayments, payroll, sales (operational level).
2. Management Information System (MIS) - summarises TPS data into regular reports for middle managers, e.g. monthly loans issued per Dzongkhag, overdue loans.
3. Decision Support System (DSS) - interactive system with models and analysis tools to help managers make semi-structured decisions, e.g. assessing loan risk or setting interest rates.
4. Executive Information/ Support System (EIS/ ESS) - dashboards with key indicators for top management (CEO, Board).
5. Enterprise Resource Planning (ERP) - integrates finance, HR, procurement and operations in one database; also CRM, office automation and knowledge management systems.', null, '[{"point": "(i) Advantages (any 2-3): simple, cheap, quick to build, no network needed, fewer network security threats, easy to control (2.5)", "marks": 2.5}, {"point": "(i) Disadvantages (any 2-3): single user/ one location, no sharing or remote access, data silo/ duplication, hard to scale and integrate, single point of failure, backups manual (2.5)", "marks": 2.5}, {"point": "(ii) Any three explained (5/3 each): TPS, MIS, DSS, EIS/ ESS, ERP, CRM, office automation, knowledge management, expert systems, web-based/ client-server systems (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Loan Management System for REDCL
The newly established State Owned Enterprise, Rural Enterprise Development Corporation Limited (REDCL), provides financial support to stimulate the growth of cottage and small manufacturing industries in rural Bhutan. It provides micro loans, which are used to finance the start-up or development of small projects and industries in rural areas. The institution has been receiving hundreds of loan applications and it is an overwhelming task to manage, process and approve loans manually. To make loan management easier and effective, the office is looking to use information technology to develop a Loan Management System (LMS).
As a start-up, the LMS will be a small standalone system, which will capture the following information:
- The loan applicant''s information with their name, CID, phone number and address. The address information will have village, Gewog and Dzongkhag.
- The applicant can apply for and avail one or more loans, based on loan types. The loan types can be dairy, fishery, poultry, piggery, orchards, vegetables or others.
- The loan will contain information about loan amount, loan type, equated monthly instalment (EMI), payback period, date, and a brief description of the project for which the money will be used.
- Repayment details, which will record amount and date.
- If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but save the history to maintain audit trails.
In relation to the LMS requirements, design and development, answer the following questions.

5. If you were the IT Project Manager of the LMS project, what would be your envisaged key roles and responsibilities? (5 marks)', '1. Initiate and plan the project - agree objectives and scope with REDCL management, prepare the project charter, work breakdown structure, schedule (Gantt chart) and budget.
2. Manage the team and resources - assign roles to analysts, developers, testers; coordinate any vendor or contractor; ensure hardware and software are available.
3. Manage stakeholders and communication - work with users (loan officers, finance), report progress to the CEO, and make sure requirements are properly gathered and signed off.
4. Manage risks, issues and changes - identify risks (delays, unclear requirements, staff turnover), plan responses, and control scope changes through a change-control process.
5. Ensure quality - see that standards are followed, testing (unit, system, user acceptance) is done, and data security and audit trail requirements are met.
6. Monitor and control - track time, cost and quality against the plan and take corrective action.
7. Deployment and closure - plan data migration, user training, documentation and go-live support, hand over to operations, and hold a lessons-learnt review.', null, '[{"point": "Any five, 1 each: define scope, objectives and plan (schedule, WBS); manage budget and resources/ team; requirement gathering and stakeholder communication; risk and issue management; quality assurance and testing/ UAT; monitor and control progress, change control; vendor/ procurement management; deployment, training, documentation and handover/ closure (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Loan Management System for REDCL
The newly established State Owned Enterprise, Rural Enterprise Development Corporation Limited (REDCL), provides financial support to stimulate the growth of cottage and small manufacturing industries in rural Bhutan. It provides micro loans, which are used to finance the start-up or development of small projects and industries in rural areas. The institution has been receiving hundreds of loan applications and it is an overwhelming task to manage, process and approve loans manually. To make loan management easier and effective, the office is looking to use information technology to develop a Loan Management System (LMS).
As a start-up, the LMS will be a small standalone system, which will capture the following information:
- The loan applicant''s information with their name, CID, phone number and address. The address information will have village, Gewog and Dzongkhag.
- The applicant can apply for and avail one or more loans, based on loan types. The loan types can be dairy, fishery, poultry, piggery, orchards, vegetables or others.
- The loan will contain information about loan amount, loan type, equated monthly instalment (EMI), payback period, date, and a brief description of the project for which the money will be used.
- Repayment details, which will record amount and date.
- If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but save the history to maintain audit trails.
In relation to the LMS requirements, design and development, answer the following questions.

6. The implementation of the above solution will only partially improve the service delivery and administrative functions of REDCL. Assuming you are an ICT officer of the institution, what would be your recommendations to the CEO in adopting IT systems? (5 marks)', '1. Prepare an ICT strategy/ master plan aligned with REDCL''s business goals, with priorities, budget and a phased road map.
2. Upgrade the LMS from a standalone system to a networked, web-based (client-server or cloud) system so that head office and Dzongkhag/ regional offices share one database, with online loan applications, status tracking and SMS/ mobile alerts for repayments.
3. Integrate systems - link the LMS with an accounting/ ERP system and banks for disbursement and repayments (e.g. mobile banking), and with national data (citizen ID) and credit information to verify applicants and reduce paperwork.
4. Build reliable infrastructure - LAN/ WAN, servers or government data centre/ cloud hosting, regular automated backups and a disaster recovery plan.
5. Put information security in place - security policy, user access control, strong authentication, audit trails, antivirus and updates.
6. Use MIS and dashboards for management decisions (loans by sector/ Dzongkhag, overdue loans, portfolio risk).
7. Build capacity - train staff, recruit/ retain ICT staff, manage change, and follow government ICT standards and guidelines.', null, '[{"point": "Any five, 1 each: ICT strategy/ master plan aligned with business goals; move from standalone to networked/ web-based LMS with online applications and mobile/ SMS services; integrate with other systems (accounting/ ERP, banks, CID/ census data, credit information); ICT infrastructure (network, servers/ cloud, backups, DR); information security policy; capacity building/ training and ICT staff; MIS dashboards/ reports; phased implementation, budget, change management, follow government ICT standards (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case1', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Campus network for the College of Natural Resources
The College of Natural Resources has initiated a project to harness the power of ICT in enhancing the quality of teaching and learning. The main objective is to create an effective teaching and learning environment in the college. The first phase of the project is to build a robust ICT infrastructure to provide reliable and faster Internet connectivity. The college is also building a centralised research repository system that will help lecturers and students to access research databases within their network.

1. It is recommended to build the campus network using the three-layer hierarchical network design model to provide a reliable and secure network. Draw a schematic network diagram of a three-layer hierarchical network and explain each layer of the network. (10 marks)', 'Drawing: at the top, the Internet/ ISP link → edge router and firewall → CORE layer: two high-speed core (Layer-3) switches linked to each other; the data centre/ server farm (research repository, DNS, DHCP, authentication) connects to the core. Below, the DISTRIBUTION layer: a pair of distribution switches for each building or block (academic block, library, hostels, staff quarters), each with links to both core switches. Bottom, the ACCESS layer: access switches in each floor/ lab and wireless access points, each connected (preferably to both) distribution switches, with PCs, laptops, printers, IP phones attached.
Core layer - the high-speed backbone of the campus. It switches traffic between distribution blocks and to the internet and server farm as fast as possible, is fully redundant (two switches, multiple links) and avoids slow functions like heavy filtering.
Distribution layer - aggregates the access switches of a building; it is where policy is applied: inter-VLAN routing, access control lists, QoS, route summarisation and filtering; it is the boundary between broadcast domains and provides redundant uplinks to the core.
Access layer - the edge where end devices connect to the network (switch ports and Wi-Fi access points). It assigns users to VLANs and provides port security, 802.1X authentication, PoE for phones and access points, and QoS marking.', null, '[{"point": "Diagram: core layer (two redundant core/ L3 switches) connected to internet router/ firewall and server farm; distribution layer switches (per building/ block) dual-linked to core; access layer switches/ APs connecting end devices (4)", "marks": 4}, {"point": "Core layer explained: high-speed backbone, fast switching between distribution blocks, redundancy, no packet manipulation/ heavy filtering (2)", "marks": 2}, {"point": "Distribution layer explained: aggregates access switches, inter-VLAN routing, policy/ ACLs, QoS, route summarisation, boundary of broadcast domains, redundancy (2)", "marks": 2}, {"point": "Access layer explained: connects users/ devices (PCs, APs, printers), port security, VLAN membership, PoE, 802.1X (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Campus network for the College of Natural Resources
The College of Natural Resources has initiated a project to harness the power of ICT in enhancing the quality of teaching and learning. The main objective is to create an effective teaching and learning environment in the college. The first phase of the project is to build a robust ICT infrastructure to provide reliable and faster Internet connectivity. The college is also building a centralised research repository system that will help lecturers and students to access research databases within their network.

2. Describe the advantages of the three-layer hierarchical network design. (5 marks)', '1. Scalability - the design is modular; a new building or department is added as another access/ distribution block without redesigning the whole network.
2. Redundancy and availability - duplicate core and distribution switches and links remove single points of failure.
3. Performance - each layer has a clear role; the core only forwards fast, traffic is aggregated at distribution, and broadcasts are contained within VLANs.
4. Security - access control, port security and policies can be applied at the access and distribution layers.
5. Easier management and troubleshooting - consistent, predictable structure; problems are isolated to one block or layer.
6. Cost-effectiveness - expensive high-end switches are needed only in the core, cheaper switches at the access layer.', null, '[{"point": "Any five, 1 each: scalability (add blocks without redesign); redundancy/ high availability; performance (traffic aggregated, fast core); security (policies at distribution/ access); easier management, troubleshooting and fault isolation; manageability through modular/ consistent design; lower cost via right-sized devices per layer (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Campus network for the College of Natural Resources
The College of Natural Resources has initiated a project to harness the power of ICT in enhancing the quality of teaching and learning. The main objective is to create an effective teaching and learning environment in the college. The first phase of the project is to build a robust ICT infrastructure to provide reliable and faster Internet connectivity. The college is also building a centralised research repository system that will help lecturers and students to access research databases within their network.

3. How is the OSI model different from the three-layer hierarchical network design model? (5 marks)', 'The OSI (Open Systems Interconnection) model is a conceptual, seven-layer reference model (physical, data link, network, transport, session, presentation, application) that describes the functions needed for communication between two systems and how data are encapsulated as they pass down and up the layers. It is used to standardise protocols and to understand and troubleshoot communication; every device implements some or all of its layers.
The three-layer hierarchical model (core, distribution, access) is a network design (topology) model, from Cisco, for building enterprise and campus networks. Its layers are groups of physical devices (switches, routers) arranged by role and location in the network, not protocol functions.
So the OSI model explains how communication works (protocol layers within a device), while the hierarchical model explains how to arrange devices to build a scalable, reliable network. They are related only in that the hierarchical layers use OSI Layer 2 and 3 devices (e.g. access switches at Layer 2, distribution and core at Layer 3).', null, '[{"point": "OSI: conceptual 7-layer reference model of communication functions/ protocols (physical to application), vendor-neutral, describes how data move between systems (2)", "marks": 2}, {"point": "Hierarchical: physical/ topological design model for building networks with core, distribution and access layers of devices (2)", "marks": 2}, {"point": "Difference stated: OSI layers are protocol/ function layers inside every device; hierarchical layers are groups of devices by role in the topology; one is for understanding/ standardising communication, the other for designing scalable networks (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Campus network for the College of Natural Resources
The College of Natural Resources has initiated a project to harness the power of ICT in enhancing the quality of teaching and learning. The main objective is to create an effective teaching and learning environment in the college. The first phase of the project is to build a robust ICT infrastructure to provide reliable and faster Internet connectivity. The college is also building a centralised research repository system that will help lecturers and students to access research databases within their network.

4. Explain different data backup techniques. Which backup technique would you use to back up the research repository, and why? (10 marks)', 'Backup techniques:
1. Full backup - every file is copied each time. Restoring is simplest and fastest (one set), but it takes the longest time and the most storage.
2. Incremental backup - copies only data changed since the last backup of any kind. Backups are fast and small, but a restore needs the last full backup plus every incremental since then, so restoring is slower and a missing set breaks the chain.
3. Differential backup - copies all data changed since the last full backup. Each differential grows until the next full backup; a restore needs only the last full plus the last differential.
4. Mirror backup/ replication - an exact copy kept in sync with the source (fast recovery, but deletions and corruption are copied too). Snapshots capture the state of a volume at a point in time. Off-site and cloud backups protect against fire, flood or theft; the 3-2-1 rule keeps 3 copies on 2 types of media with 1 off-site.
Choice for the research repository: a weekly full backup with daily incremental backups (or differential if fast restores matter more), plus storage snapshots, with one copy kept off-site or in the cloud (3-2-1 rule). Reasons: the repository is large and changes a little each day, so daily incrementals save time, network bandwidth and storage, while the weekly full backup limits the restore chain; research data are valuable and often irreplaceable, so off-site copies protect against disasters and ransomware; backups should be scheduled out of hours, encrypted, and restores tested regularly.', null, '[{"point": "Full backup: copies all data each time; simple fast restore, but slow and needs most storage (2)", "marks": 2}, {"point": "Incremental: copies changes since the last backup of any type; fastest, least storage; restore needs full + all incrementals (2)", "marks": 2}, {"point": "Differential: copies changes since the last full backup; restore needs full + last differential; grows over time (2)", "marks": 2}, {"point": "Other: mirror/ replication, snapshots, cloud/ off-site, 3-2-1 rule, continuous data protection (1)", "marks": 1}, {"point": "Choice with justification: e.g. weekly full + daily incremental (or differential), with off-site/ cloud copy and snapshots; repository large and grows slowly, important research data, balance storage/ time and restore, test restores (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Campus network for the College of Natural Resources
The College of Natural Resources has initiated a project to harness the power of ICT in enhancing the quality of teaching and learning. The main objective is to create an effective teaching and learning environment in the college. The first phase of the project is to build a robust ICT infrastructure to provide reliable and faster Internet connectivity. The college is also building a centralised research repository system that will help lecturers and students to access research databases within their network.

5. The college wants wireless coverage across the campus to provide in-building and outdoor Wi-Fi coverage, Wi-Fi service with good capacity in the lecture rooms, and Wi-Fi access in student accommodation and lecturer residences. What are the key components that need to be considered in the design phase to meet the requirements? (10 marks)', '1. Requirements and site survey - map the areas to be covered (academic buildings, lecture rooms, library, hostels, staff residences, open grounds); estimate the number of users and devices per area, the applications (e-learning, video) and bandwidth per user; do a physical/ RF site survey to find wall materials, distances and interference sources.
2. Access points - choose suitable models: high-density indoor APs (802.11ac/ ax, dual-band, MU-MIMO) for lecture rooms, ceiling APs in hostels and residences, weatherproof outdoor APs with suitable antennas for open areas. Plan the number and placement of APs for coverage and capacity (more APs at lower power in lecture rooms), channel plan (non-overlapping channels, use 5 GHz) and seamless roaming.
3. Wired backbone and power - PoE switches at the access layer, structured cabling and fibre between buildings; point-to-point wireless or mesh links where cabling to distant residences is not possible; enough internet bandwidth.
4. Management - a wireless LAN controller or cloud-managed system for central configuration, firmware, monitoring and troubleshooting.
5. Security and access control - separate SSIDs mapped to VLANs (staff, students, residences, guests); WPA2/ WPA3-Enterprise (802.1X with RADIUS linked to the user directory) for staff and students, captive portal for guests; firewall rules, rogue AP detection.
6. Capacity and fair use - QoS and per-user bandwidth limits, content filtering, client load balancing.
7. Others - scalability for future growth, power backup (UPS), budget and maintenance.', null, '[{"point": "Requirements and site survey: coverage areas, number/ density of users and devices, applications/ bandwidth per user, building materials, interference (2)", "marks": 2}, {"point": "Access points: indoor high-density APs for lecture rooms, outdoor weatherproof APs, standards (802.11ac/ ax), dual-band, placement, channel and power planning, roaming (3)", "marks": 3}, {"point": "Infrastructure: wireless LAN controller/ cloud management, PoE switches, cabling/ fibre or mesh/ point-to-point links to residences, internet bandwidth (2)", "marks": 2}, {"point": "Security and management: separate SSIDs/ VLANs for staff, students, residents, guests; WPA2/3-Enterprise 802.1X with RADIUS/ directory, captive portal, bandwidth limits/ QoS, monitoring; scalability and budget (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Campus network for the College of Natural Resources
The College of Natural Resources has initiated a project to harness the power of ICT in enhancing the quality of teaching and learning. The main objective is to create an effective teaching and learning environment in the college. The first phase of the project is to build a robust ICT infrastructure to provide reliable and faster Internet connectivity. The college is also building a centralised research repository system that will help lecturers and students to access research databases within their network.

6. The college has three departments with 50 active users in each department. There are a total of 350 active users in the college, including the students. Draw a logical network diagram. Which IP address class will you use, and how are you going to segment each department into a different collision domain? (10 marks)', 'Drawing (logical diagram): Internet → router/ firewall (NAT) → Layer-3 core switch → VLAN 10 Department A (50 users), VLAN 20 Department B (50 users), VLAN 30 Department C (50 users), VLAN 40 Students (200 users), VLAN 50 Servers (research repository, DHCP, DNS), each served by its own access switches.
IP addressing: use private IPv4 addresses with NAT for internet access. Private Class C networks are enough, one /24 per segment: Department A 192.168.10.0/24, Department B 192.168.20.0/24, Department C 192.168.30.0/24, Students 192.168.40.0/24 (254 hosts each, enough for 50 or 200 users plus growth), Servers 192.168.50.0/24. (Alternatively one private Class B block 172.16.0.0/16 subnetted, e.g. /26 for each department (62 hosts) and /24 for students.) DHCP gives addresses per VLAN.
Segmentation: collision domains are separated by using switches instead of hubs - each switch port is its own collision domain, and with full-duplex links there are no collisions at all. Each department is also placed in its own VLAN and IP subnet, which makes it a separate broadcast domain; traffic between departments passes through the Layer-3 switch or router, where access control lists can control what each department and the students may reach.', null, '[{"point": "Logical diagram: router/ firewall to internet, core/ L3 switch, separate switches or VLANs for Dept 1, Dept 2, Dept 3, students and servers (repository) (4)", "marks": 4}, {"point": "IP class: private class C networks (e.g. 192.168.10.0/24 per segment - 254 hosts > 50 and > 200 students) or class B 172.16.0.0/16 subnetted; addressing table; NAT for internet (3)", "marks": 3}, {"point": "Segmentation: switches - every switch port is its own collision domain (hubs share one); VLANs/ subnets separate broadcast domains for each department, routed by the L3 switch/ router with ACLs (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, ICT", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2016-case2', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which device connects two LAN segments into one extended LAN and forwards or filters frames using MAC addresses?', null, 'A bridge (a layer-2 device, like a switch) extends a LAN and filters frames by MAC address; a router joins different networks at layer 3.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Modem', false, 1), ('B', 'Network interface card', false, 2), ('C', 'Bridge', true, 3), ('D', 'Router', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the output of the following C code?
int A = 5;
printf("%d ", A);
printf("%d ", A--);
printf("%d\n", --A);', null, 'A prints 5; A-- prints 5 and then makes A 4; --A makes A 3 and prints 3. Output: 5 5 3.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 4 4', false, 1), ('B', '5 4 3', false, 2), ('C', '5 5 4', false, 3), ('D', '5 5 3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which single type of gate is ''universal'', so that any logic gate, including XOR, can be built from it alone?', null, 'NAND (and also NOR) is a universal gate: NOT, AND, OR and XOR can all be built using only NAND gates (XOR needs four).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NAND', true, 1), ('B', 'OR', false, 2), ('C', 'AND', false, 3), ('D', 'XOR', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;
