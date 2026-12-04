-- ME Paper III (Technical, ICT): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'C++ introduces a new kind of variable known as the reference variable. Which operator is used to create a reference variable?', null, 'In C++ a reference is declared with &, e.g. int &r = x; r is another name for x.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '||', false, 1), ('B', '$', false, 2), ('C', '::', false, 3), ('D', '&', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An inline function is used when', null, 'inline asks the compiler to expand short, frequently called functions in place, saving call overhead; long or recursive functions are poor candidates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The function definition code is too complicated', false, 1), ('B', 'The code is small enough to be defined in one or two lines', true, 2), ('C', 'The function definition code is too long', false, 3), ('D', 'Functions are recursive', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is true regarding program memory segments?', null, 'A running C program''s memory is laid out as text (code), initialised data, bss (uninitialised data), heap and stack.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A program consists of three segments: code, data and heap', false, 1), ('B', 'A program consists of five segments: text, data, bss, heap and stack', true, 2), ('C', 'A program consists of four segments: text, code, data and heap', false, 3), ('D', 'A program consists of five segments: text, code, heap, bss and stack', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following refers to the byte order used by a 4-byte word on x86 processors?', null, 'x86 processors are little endian: the least significant byte is stored at the lowest address.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reverse order', false, 1), ('B', 'HSB first', false, 2), ('C', 'Big endian', false, 3), ('D', 'Little endian', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The type void was introduced in ANSI C. Two normal uses of void are:
1. To specify the return type of a function when it is not returning any value
2. To specify the return type of a function when it returns some value
3. To specify the return type of a function when it returns 1
4. To indicate an empty argument list to a function', null, 'void marks a function that returns no value (void f()) and an empty parameter list (int f(void)).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 and 3', false, 1), ('B', '1 and 2', false, 2), ('C', '1 and 3', false, 3), ('D', '1 and 4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which keyword in a class specification helps to hide data?', null, 'Members declared private can be used only inside the class, which hides (encapsulates) the data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Private', true, 1), ('B', 'Void', false, 2), ('C', 'Static', false, 3), ('D', 'Public', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A recursive foreign key is one that', null, 'A recursive (self-referencing) foreign key refers to the primary key of the same relation, e.g. Employee.manager_id -> Employee.emp_id.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'References a foreign key', false, 1), ('B', 'References its own relation', true, 2), ('C', 'References a relation', false, 3), ('D', 'References a table', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The difference between a flowchart and a data-flow diagram is', null, 'A flowchart shows the flow of control (sequence, decisions, loops); a DFD shows how data move between processes, stores and external entities.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'There is no difference', false, 1), ('B', 'Use in application programs and system programs', false, 2), ('C', 'Control flow and data flow', true, 3), ('D', 'Usage in high-level design and low-level design', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Runtime polymorphism can be achieved by', null, 'Runtime polymorphism in C++ needs inheritance and virtual functions called through a base-class pointer or reference.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Accessing a virtual function through the object', false, 1), ('B', 'None of the above', false, 2), ('C', 'Virtual functions and inheritance', true, 3), ('D', 'The derived class', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Problems with the waterfall model are:
1. Real projects rarely follow the sequential flow that the model proposes
2. It is often difficult for the customer to state all requirements explicitly
3. A working version is available only at the end
4. Developers are delayed unnecessarily
Which of the following is true?', null, 'Pressman lists all four: projects rarely follow the sequence, customers cannot state all requirements at the start, a working version comes late, and ''blocking states'' delay developers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 and 3 only', false, 1), ('B', 'All of 1, 2, 3 and 4', true, 2), ('C', '1, 2 and 3 only', false, 3), ('D', '1 and 4 only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A relation R = {A, B, C, D, E, F} is given with the following set of functional dependencies: F = {A -> B, AD -> C, B -> F, A -> E}. Which of the following is a candidate key?', null, '{A, D}+ = {A, B, C, D, E, F}; D is on no right-hand side so it must be in every key, and A alone does not give C or D: AD is the candidate key.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A', false, 1), ('B', 'AC', false, 2), ('C', 'AD', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a population of N graduates, 50% of the graduates have three majors, 30% of the graduates have two majors and the remaining graduates have one major. What is the probability that a randomly picked graduate has two majors?', null, '30% of the graduates have two majors, so a randomly picked graduate has two majors with probability 0.3 = 3/10.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3/5', false, 1), ('B', '3/10', true, 2), ('C', '6/23', false, 3), ('D', '3/23', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The best known example of a PAN is', null, 'Bluetooth (IEEE 802.15.1) is the best-known personal area network technology; Ethernet/ IEEE 802.3 and FDDI are LAN technologies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bluetooth', true, 1), ('B', 'FDDI', false, 2), ('C', 'Ethernet', false, 3), ('D', 'IEEE 802.3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The dual of the switching function F = x + yz is given by', null, 'The dual swaps + and . (and 0 and 1): x + yz becomes x.(y + z).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'x(y + z)', true, 1), ('B', 'x''(y'' + z'')', false, 2), ('C', 'x'' + y''z''', false, 3), ('D', 'x + yz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A small program written by a user within a software application is called', null, 'A macro is a small user-written (or recorded) program inside an application such as a spreadsheet or word processor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An applet', false, 1), ('B', 'A widget', false, 2), ('C', 'A macro', true, 3), ('D', 'A servlet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Binary data in optical storage media are usually represented by which of the following physical forms?', null, 'CDs and DVDs store bits as pits and lands on the disc surface, read by reflected laser light.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Charged and uncharged capacitors', false, 1), ('B', 'Rods and cones', false, 2), ('C', 'Pits and lands', true, 3), ('D', 'Positive and negative polarities', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Function overloading is a concept in which', null, 'Overloading gives one function name (common interface) several versions with different parameters, each doing possibly different work.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A function provides a common interface to the user to carry out possibly different functions in each call', true, 1), ('B', 'A function is used to implement multiple tasks at the same time', false, 2), ('C', 'A function is computationally too expensive for the system to handle', false, 3), ('D', 'A function is called repeatedly by another function', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In ''cleanroom'' software engineering', null, 'Cleanroom engineering verifies the correctness of the code formally (correctness verification) before it is tested, with statistical usage testing afterwards.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Correctness of code is verified before testing', true, 1), ('B', 'Only eco-friendly hardware is used', false, 2), ('C', 'Only hired facilities are used for development', false, 3), ('D', 'Implementation is done only after ensuring correctness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about normal forms is correct?', null, 'BCNF is stricter than 3NF, so every BCNF relation is also in 3NF; the reverse is not always true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A relation in 3NF is always in BCNF', false, 1), ('B', 'BCNF and 3NF are totally different', false, 2), ('C', 'A relation in BCNF is always in 3NF', true, 3), ('D', 'A relation in BCNF is in 2NF but not in 3NF', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'While designing the user interface, one should', null, 'A golden rule of interface design is to reduce the user''s memory load (demand on short-term memory), e.g. with recognition rather than recall.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Use as many defaults as possible', false, 1), ('B', 'Reduce the demand on short-term memory', true, 2), ('C', 'Use as many visual layouts as possible', false, 3), ('D', 'Use as many shortcuts as possible', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following correctly describes a static variable?', null, 'A static local variable is initialised once and keeps its value between calls for the whole life of the program.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It cannot be initialized', false, 1), ('B', 'It is initialized once at the time of execution and cannot be changed at run time', false, 2), ('C', 'None of the above', false, 3), ('D', 'It retains its value during the life of the program', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is true regarding Wireshark?', null, 'Wireshark is a free network protocol analyser (packet sniffer) that captures and decodes network traffic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is a firewall for wired networks', false, 1), ('B', 'It is an open proxy server freely available for download', false, 2), ('C', 'It is a 3-D multi-player Internet game', false, 3), ('D', 'It is a network packet sniffer application', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Answer the following on software security.
a) What do you understand by the term reverse engineering? (1 mark)
b) Describe how a software application (30-day trial version) may typically be hacked into to be used for ever. (3 marks)
c) Briefly state the relationship between phishing and identity theft. (1 mark)', 'a) Reverse engineering is analysing a finished product to discover how it was designed and how it works. For software it means studying the compiled program (with disassemblers, decompilers and debuggers) to recover its logic, data formats or protocols - used legitimately for interoperability, security analysis and maintenance of old systems, and illegitimately to crack software.
b) A trial version usually checks the date of first use and the number of days used, and unlocks only with a valid licence key. Typical ways it is defeated:
1. Clock/ counter tampering - setting back the computer''s date, or deleting/ resetting the trial information the program keeps in the registry or in hidden files, so the trial seems to start again (also by reinstalling in a virtual machine and restoring a snapshot).
2. Patching (cracking) - reverse engineering the program to find the code that checks the trial period or the licence and changing it (e.g. making the check always return ''registered''), then distributing the patched file.
3. Key generators and leaked keys - working out the algorithm that validates serial numbers and producing valid keys, or using keys shared on the Internet.
These acts break copyright and licence law, and cracked software is a common source of malware; vendors defend with online activation, code obfuscation and integrity checks.
c) Phishing is a method of identity theft: fraudsters send fake e-mails, messages or websites that look genuine to trick people into giving their user names, passwords, card numbers or personal details; those stolen details are then used to impersonate the victim (identity theft) for fraud.', null, '[{"point": "a) Analysing a finished product (compiled program) to work out its design, structure and how it works, e.g. by disassembling/ decompiling (1)", "marks": 1}, {"point": "b) Any three typical methods (1 each): setting back the system clock or resetting the trial counter/ dates stored in the registry or hidden files; patching the program (reverse engineering the trial/ licence check and changing the jump so the check always passes); key generators or stolen/ shared licence keys; reinstalling/ virtual machine snapshots; (note: illegal, breaks the licence, cracked copies often carry malware) (3)", "marks": 3}, {"point": "c) Phishing (fake e-mails/ websites that trick users into giving passwords, card or personal details) is a common method used to steal identities; the stolen details are then used for identity theft/ fraud (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. With regard to client-server computing, answer the following.
a) What do you understand by the term middleware? (1 mark)
b) Briefly describe host-based processing. (1 mark)
c) Briefly describe server-based processing. (1 mark)
d) Briefly describe client-based processing. (1 mark)
e) Briefly describe cooperative processing. (1 mark)', 'a) Middleware is the software ''glue'' between client applications and the servers, databases and operating systems they use. It hides network and platform differences and provides services such as communication (remote procedure calls, message queues), database access (ODBC/ JDBC), transactions and security - e.g. CORBA, Java RMI, message brokers and application servers.
b) Host-based processing: virtually all the work - presentation, application logic and data - is done on a central host (mainframe); the user''s terminal only sends keystrokes and displays results. It is the traditional mainframe environment, not true client-server computing.
c) Server-based processing: the server does almost all the application and data processing, while the client mainly provides the graphical user interface (a thin client).
d) Client-based processing: the application logic and most processing run on the client; the server mainly stores and manages the database and runs data validation/ queries (a fat client). It is the most common simple client-server approach.
e) Cooperative processing: the processing is split in an optimised way between client and server, each doing the tasks it does best (e.g. user interface and some logic on the client, database logic and shared rules on the server). It can give better performance and productivity but is more complex to design and maintain.', null, '[{"point": "a) Software layer between client applications and servers/ databases/ operating systems that lets them communicate and work together (e.g. RPC, message queues, ODBC/ JDBC, ORB, application servers) (1)", "marks": 1}, {"point": "b) Host-based: all processing (presentation, logic, data) on a central host; dumb terminals only display - mainframe model, not true client-server (1)", "marks": 1}, {"point": "c) Server-based: nearly all processing on the server; the client provides the graphical user interface only (thin client) (1)", "marks": 1}, {"point": "d) Client-based: all application logic (and often data validation) on the client; the server only stores/ manages the database (fat client) (1)", "marks": 1}, {"point": "e) Cooperative: processing split between client and server, each doing the part it does best (e.g. presentation and some logic on the client, database logic on the server) - optimised but complex (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. With regard to dynamic link libraries, answer the following.
a) What do you understand by the term DLL in programming? (1 mark)
b) Briefly describe the exports of a DLL. (1 mark)
c) Briefly describe the code and data of a DLL. (1 mark)
d) Briefly describe the import library. (1 mark)
e) Which of the above components may be built by using the dlltool? (1 mark)', 'a) A DLL (dynamic-link library) is a library of compiled functions, data and resources (a .dll file on Windows) that is loaded into a program''s memory when the program starts or when it is needed, rather than being copied into each executable at link time. Several programs can share one copy, which saves memory and disk space and lets the library be updated separately.
b) The exports are the table of symbols (functions and variables) that the DLL makes available to other programs, identified by name or ordinal number; they are declared in a module-definition (.def) file or with __declspec(dllexport).
c) The code and data are the compiled functions and the variables/ resources inside the DLL that do the actual work when called.
d) The import library is a small static library (.lib for Microsoft tools, .a/ .dll.a for GNU) linked into the calling program; it records which DLL and which exported names the program uses, so the loader can connect the calls to the DLL at load time.
e) The GNU dlltool builds the exports (the export table/ .exp file, from a .def file) and the import library; the code and data themselves are produced by the compiler and linker.', null, '[{"point": "a) DLL = dynamic-link library: a file of compiled code and data (Windows .dll) loaded at load/ run time and shared by several programs, instead of being linked into each executable (1)", "marks": 1}, {"point": "b) Exports: the list (table) of functions and variables the DLL makes available to other programs, by name or ordinal (from a .def file or __declspec(dllexport)) (1)", "marks": 1}, {"point": "c) Code and data: the compiled functions and the variables/ resources that actually do the work inside the DLL (1)", "marks": 1}, {"point": "d) Import library: a small static library (.lib/ .a) linked into the program that tells the linker which DLL and which exported names to call, so calls are resolved when the DLL is loaded (1)", "marks": 1}, {"point": "e) dlltool (GNU binutils) builds the exports table/ file and the import library (from a .def file); the code and data are built by the compiler and linker (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. With regard to designing system outputs, forms and reports, answer the following.
a) To which initial questions must the analyst gain answers in order to build an initial prototype of a system output? (1 mark)
b) Briefly describe lightweight graphics. (1 mark)
c) Briefly describe usability. (1 mark)
d) Briefly describe template-based HTML. (1 mark)
e) Briefly describe highlighting information. (1 mark)', 'a) Before building the first prototype of an output, the analyst must find out: who will use the form or report (users and their skills); what its purpose is and what data it must contain (why it is needed); when and how often it is needed; where it will be delivered and used (screen, paper, web, mobile); and how many people need it (how many copies/ users).
b) Lightweight graphics: using few, small and compressed images on web pages and screens so that they download and display quickly, especially on slow connections.
c) Usability: the overall quality of a form or report that lets users do their task easily - effective (accurate), efficient (fast), easy to learn and remember, and satisfying to use; it is judged by speed, accuracy and user satisfaction.
d) Template-based HTML: using a standard HTML template (page layout with placeholders) that is filled with content from a database by a program, so that all pages have a consistent look and the site is easier to build and maintain.
e) Highlighting information: making important or unusual information stand out - by bold or larger text, colour, reverse video, boxes, underlining or blinking - used sparingly and consistently so it draws attention without confusing the user.', null, '[{"point": "a) Who will use the output, what is its purpose, when and how often is it needed, where will it be delivered/ used, and how many people need it (who, what/ why, when, where, how many) (1)", "marks": 1}, {"point": "b) Small, fast-loading images (compressed, few and small graphics) so that web pages and forms display quickly (1)", "marks": 1}, {"point": "c) How easily, efficiently and satisfactorily users can use the form/ report to do their task: speed, accuracy, ease of learning, satisfaction (1)", "marks": 1}, {"point": "d) Pages generated from a standard HTML template (layout with placeholders filled from the database), giving a consistent look and easy maintenance (1)", "marks": 1}, {"point": "e) Drawing attention to important or exceptional data using bold, colour, reverse video, blinking, boxes, size, sparingly and consistently (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Drasindra Technologies Pvt. Limited
In carrying out system analysis and design, entity relationship modelling is used in the design phase. In this context, read through the following case study carefully and then answer the questions that follow.
Drasindra Technologies Pvt. Ltd. is a business specialising in supplying computers and electronic components. The success of their business depends on a rapid response to their customers'' orders, and they are considering the feasibility of updating their current computer system. As a matter of policy Drasindra Technologies have no outstanding orders. If parts cannot be delivered when ordered, the order/ part order is cancelled and customers must reorder at a later date. Their ordering procedure is as follows:
Customers place orders by post/ telephone/ fax/ mail. The orders are checked on receipt for the correct name, address and customer''s order number. This is carried out using a VDU which queries the customer file to find the customer''s number. If the order is from a new customer, their name and address are added to the customer file and a new customer number is allocated. As the items ordered are given over the telephone or read from the customer''s order form, the stock file is queried to find out whether the correct amount of stock is available. If it is, the item''s part number and description are automatically entered into the order shown on the VDU, the order is accepted and the invoice is printed together with a delivery note. When the invoice is printed, the system automatically makes an entry in the sales ledger file under the customer''s number. As there is only one invoice per order, due to the ''no partial order'' policy, the invoice number is the same as the order number. The delivery note is then sent to the dispatch unit, where the goods are picked and packed; the delivery notes are part of a multipart invoice set.
The invoice is sent to the customer by mail.

1. Create a Level 1 logical data flow diagram for the above scenario. (10 marks)', 'Level 1 logical DFD (Gane & Sarson or Yourdon symbols):
External entities: CUSTOMER; DISPATCH UNIT.
Data stores: D1 Customers; D2 Stock; D3 Orders; D4 Sales ledger.
Processes and flows:
1.0 Validate customer - input ''order details (name, address, customer order no.)'' from CUSTOMER; reads D1 Customers to find the customer number; for a new customer writes ''new customer details'' to D1 and allocates a customer number; outputs ''validated order'' to 2.0.
2.0 Check stock and record order - reads D2 Stock for the quantity of each part ordered; if any part is short, sends ''order cancelled - please reorder'' to CUSTOMER (no partial orders); if all available, writes ''accepted order (order no., customer no., part no., description, quantity)'' to D3 Orders and ''stock reduction'' to D2 Stock; passes ''accepted order'' to 3.0.
3.0 Produce invoice and delivery note - reads D3 Orders and D1 Customers; produces ''invoice'' (invoice no. = order no.) and ''delivery note''; sends ''invoice details'' to 4.0 and ''delivery note'' to DISPATCH UNIT.
4.0 Update sales ledger - writes ''invoice amount'' to D4 Sales ledger under the customer number.
5.0 Dispatch goods and send invoice - DISPATCH UNIT picks and packs using the delivery note; ''goods + delivery note'' and ''invoice'' go to CUSTOMER.
The DFD is logical: it shows what data move and are stored, not the VDU, post or fax used.', null, '[{"point": "External entities: Customer, Dispatch unit (and Supplier/ Accounts if shown) (2)", "marks": 2}, {"point": "Processes numbered and named: 1 Check/ register customer, 2 Check stock and record order (accept or cancel), 3 Produce invoice and delivery note, 4 Update sales ledger, 5 Dispatch goods/ send invoice (4)", "marks": 4}, {"point": "Data stores: D1 Customer, D2 Stock, D3 Orders, D4 Sales ledger (2)", "marks": 2}, {"point": "Correctly labelled data flows between entities, processes and stores; logical (no VDU/ physical media), DFD rules followed (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Drasindra Technologies Pvt. Limited
In carrying out system analysis and design, entity relationship modelling is used in the design phase. In this context, read through the following case study carefully and then answer the questions that follow.
Drasindra Technologies Pvt. Ltd. is a business specialising in supplying computers and electronic components. The success of their business depends on a rapid response to their customers'' orders, and they are considering the feasibility of updating their current computer system. As a matter of policy Drasindra Technologies have no outstanding orders. If parts cannot be delivered when ordered, the order/ part order is cancelled and customers must reorder at a later date. Their ordering procedure is as follows:
Customers place orders by post/ telephone/ fax/ mail. The orders are checked on receipt for the correct name, address and customer''s order number. This is carried out using a VDU which queries the customer file to find the customer''s number. If the order is from a new customer, their name and address are added to the customer file and a new customer number is allocated. As the items ordered are given over the telephone or read from the customer''s order form, the stock file is queried to find out whether the correct amount of stock is available. If it is, the item''s part number and description are automatically entered into the order shown on the VDU, the order is accepted and the invoice is printed together with a delivery note. When the invoice is printed, the system automatically makes an entry in the sales ledger file under the customer''s number. As there is only one invoice per order, due to the ''no partial order'' policy, the invoice number is the same as the order number. The delivery note is then sent to the dispatch unit, where the goods are picked and packed; the delivery notes are part of a multipart invoice set.
The invoice is sent to the customer by mail.

2. Create a Logical Data Structure (LDS)/ Entity Relationship Diagram (ERD) for Drasindra Technologies Pvt. Limited. (10 marks)', 'Entities: CUSTOMER, ORDER (the order and its invoice share one number), ORDER_LINE, PART (stock item), LEDGER_ENTRY (sales ledger), DELIVERY_NOTE.
Relationships:
- CUSTOMER places ORDER: one to many (a customer may have many orders; each order belongs to one customer).
- ORDER contains ORDER_LINE: one to many (one order has one or more lines).
- PART appears on ORDER_LINE: one to many (a part can be on many order lines) - ORDER_LINE resolves the many-to-many relationship between ORDER and PART.
- ORDER generates LEDGER_ENTRY: one to one (each accepted order/ invoice makes one sales-ledger entry); CUSTOMER has LEDGER_ENTRY: one to many.
- ORDER has DELIVERY_NOTE: one to one (no partial orders, so one delivery per order).
Drawing: boxes for entities joined by lines with crow''s feet at the ''many'' end (LDS notation), with optionality (a customer may exist with no orders; an order must have at least one line).', null, '[{"point": "Entities: Customer, Order (= Invoice), Order Line, Part/ Stock item, Sales Ledger entry (and Delivery Note/ Dispatch if shown) (4)", "marks": 4}, {"point": "Relationships with cardinalities: Customer 1:N Order; Order 1:N Order Line; Part 1:N Order Line (resolves M:N between Order and Part); Customer 1:N Ledger entry; Order 1:1 Invoice/ Ledger entry; Order 1:1 Delivery note (4)", "marks": 4}, {"point": "Correct notation (crow''s foot/ LDS boxes and lines), optionality shown, M:N resolved (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Drasindra Technologies Pvt. Limited
In carrying out system analysis and design, entity relationship modelling is used in the design phase. In this context, read through the following case study carefully and then answer the questions that follow.
Drasindra Technologies Pvt. Ltd. is a business specialising in supplying computers and electronic components. The success of their business depends on a rapid response to their customers'' orders, and they are considering the feasibility of updating their current computer system. As a matter of policy Drasindra Technologies have no outstanding orders. If parts cannot be delivered when ordered, the order/ part order is cancelled and customers must reorder at a later date. Their ordering procedure is as follows:
Customers place orders by post/ telephone/ fax/ mail. The orders are checked on receipt for the correct name, address and customer''s order number. This is carried out using a VDU which queries the customer file to find the customer''s number. If the order is from a new customer, their name and address are added to the customer file and a new customer number is allocated. As the items ordered are given over the telephone or read from the customer''s order form, the stock file is queried to find out whether the correct amount of stock is available. If it is, the item''s part number and description are automatically entered into the order shown on the VDU, the order is accepted and the invoice is printed together with a delivery note. When the invoice is printed, the system automatically makes an entry in the sales ledger file under the customer''s number. As there is only one invoice per order, due to the ''no partial order'' policy, the invoice number is the same as the order number. The delivery note is then sent to the dispatch unit, where the goods are picked and packed; the delivery notes are part of a multipart invoice set.
The invoice is sent to the customer by mail.

3. List the attributes for the entities in question 2 and show the key attributes by underlining them. (10 marks)', '(Key attributes are underlined in the answer; here they are marked ''key''.)
CUSTOMER (customer_no - key, name, address, telephone, fax, e-mail)
ORDER (order_no - key, also the invoice number; customer_no - foreign key; customer_order_ref (the customer''s own order number); order_date; order_total; status (accepted/ cancelled))
ORDER_LINE (order_no + part_no - composite key; quantity; unit_price)
PART (part_no - key; description; unit_price; quantity_in_stock; reorder_level)
LEDGER_ENTRY (entry_no - key, or order_no; customer_no - foreign key; entry_date; amount; amount_paid/ balance)
DELIVERY_NOTE (order_no - key, the same number as the invoice; dispatch_date; packed_by)', null, '[{"point": "Customer: customer_no (key), name, address, phone/ fax/ e-mail (2)", "marks": 2}, {"point": "Order: order_no (key; = invoice no.), customer_no (FK), customer_order_ref, order_date, status/ total (2)", "marks": 2}, {"point": "Order_Line: order_no + part_no (composite key), quantity, unit_price (2)", "marks": 2}, {"point": "Part: part_no (key), description, unit_price, quantity_in_stock, reorder level (2)", "marks": 2}, {"point": "Ledger_Entry: entry_no or order_no (key), customer_no, date, amount, payment status; Delivery_Note: order_no (key), dispatch date (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Drasindra Technologies Pvt. Limited
In carrying out system analysis and design, entity relationship modelling is used in the design phase. In this context, read through the following case study carefully and then answer the questions that follow.
Drasindra Technologies Pvt. Ltd. is a business specialising in supplying computers and electronic components. The success of their business depends on a rapid response to their customers'' orders, and they are considering the feasibility of updating their current computer system. As a matter of policy Drasindra Technologies have no outstanding orders. If parts cannot be delivered when ordered, the order/ part order is cancelled and customers must reorder at a later date. Their ordering procedure is as follows:
Customers place orders by post/ telephone/ fax/ mail. The orders are checked on receipt for the correct name, address and customer''s order number. This is carried out using a VDU which queries the customer file to find the customer''s number. If the order is from a new customer, their name and address are added to the customer file and a new customer number is allocated. As the items ordered are given over the telephone or read from the customer''s order form, the stock file is queried to find out whether the correct amount of stock is available. If it is, the item''s part number and description are automatically entered into the order shown on the VDU, the order is accepted and the invoice is printed together with a delivery note. When the invoice is printed, the system automatically makes an entry in the sales ledger file under the customer''s number. As there is only one invoice per order, due to the ''no partial order'' policy, the invoice number is the same as the order number. The delivery note is then sent to the dispatch unit, where the goods are picked and packed; the delivery notes are part of a multipart invoice set.
The invoice is sent to the customer by mail.

4. Design database tables and populate them with likely records. (10 marks)', 'CUSTOMER (customer_no PK, name, address, phone)
C001 | Druk Computers | Norzin Lam, Thimphu | 02-321234
C002 | Pelden Enterprise | Phuentsholing | 05-252525
PART (part_no PK, description, unit_price, qty_in_stock)
P100 | 8 GB RAM module | 2500 | 40
P200 | 500 GB hard disk | 3200 | 25
P300 | 21-inch LCD monitor | 7500 | 10
ORDERS (order_no PK (= invoice no.), customer_no FK, customer_order_ref, order_date, total)
5001 | C001 | DC/45 | 2011-10-03 | 8200
5002 | C002 | PE/12 | 2011-10-04 | 7500
ORDER_LINE (order_no FK, part_no FK, quantity, unit_price; PK (order_no, part_no))
5001 | P100 | 2 | 2500   (line value 5000)
5001 | P200 | 1 | 3200   (line value 3200) -> order 5001 total 8200
5002 | P300 | 1 | 7500   (line value 7500) -> order 5002 total 7500
SALES_LEDGER (entry_no PK, customer_no FK, order_no FK, entry_date, amount)
L001 | C001 | 5001 | 2011-10-03 | 8200
L002 | C002 | 5002 | 2011-10-04 | 7500
Keys match across the tables, the invoice number equals the order number, each order total equals the sum of its lines, and each accepted order has one sales-ledger entry.', null, '[{"point": "Tables with columns, keys and foreign keys matching the ERD (Customer, Orders, Order_Line, Part, Sales_Ledger) (5)", "marks": 5}, {"point": "Likely sample records (2-3 rows each) that are consistent across tables (keys match, invoice no. = order no., ledger amount = order total) (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Drasindra Technologies Pvt. Limited
In carrying out system analysis and design, entity relationship modelling is used in the design phase. In this context, read through the following case study carefully and then answer the questions that follow.
Drasindra Technologies Pvt. Ltd. is a business specialising in supplying computers and electronic components. The success of their business depends on a rapid response to their customers'' orders, and they are considering the feasibility of updating their current computer system. As a matter of policy Drasindra Technologies have no outstanding orders. If parts cannot be delivered when ordered, the order/ part order is cancelled and customers must reorder at a later date. Their ordering procedure is as follows:
Customers place orders by post/ telephone/ fax/ mail. The orders are checked on receipt for the correct name, address and customer''s order number. This is carried out using a VDU which queries the customer file to find the customer''s number. If the order is from a new customer, their name and address are added to the customer file and a new customer number is allocated. As the items ordered are given over the telephone or read from the customer''s order form, the stock file is queried to find out whether the correct amount of stock is available. If it is, the item''s part number and description are automatically entered into the order shown on the VDU, the order is accepted and the invoice is printed together with a delivery note. When the invoice is printed, the system automatically makes an entry in the sales ledger file under the customer''s number. As there is only one invoice per order, due to the ''no partial order'' policy, the invoice number is the same as the order number. The delivery note is then sent to the dispatch unit, where the goods are picked and packed; the delivery notes are part of a multipart invoice set.
The invoice is sent to the customer by mail.

5. Identify some reports that may be required from the system and write sample SQL queries that will be deployed for one of the reports you have identified. (10 marks)', 'Reports: (1) daily or monthly sales report (orders and value by day/ customer); (2) customer statement - sales ledger balance per customer; (3) stock level and reorder report (parts at or below the reorder level); (4) cancelled orders report (orders lost because of stock-outs, to plan purchasing); (5) best-selling parts; (6) dispatch report of orders delivered each day.
Sample SQL - monthly sales by customer for October 2011:
SELECT c.customer_no, c.name, COUNT(o.order_no) AS orders, SUM(o.total) AS sales_value
FROM Customer c
JOIN Orders o ON o.customer_no = c.customer_no
WHERE o.order_date BETWEEN ''2011-10-01'' AND ''2011-10-31''
GROUP BY c.customer_no, c.name
ORDER BY sales_value DESC;
Stock reorder report:
SELECT part_no, description, qty_in_stock, reorder_level
FROM Part
WHERE qty_in_stock <= reorder_level
ORDER BY qty_in_stock;', null, '[{"point": "Reports identified (any four): daily/ monthly sales report, customer statement/ outstanding balance (sales ledger), stock level/ reorder report, cancelled orders report, best-selling parts, dispatch report, customer list (4)", "marks": 4}, {"point": "Correct SQL for one report with joins, aggregates, grouping/ ordering and conditions (6)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Choki Handicrafts Pvt. Limited
Mr. Choki Dhendup, the CEO/ proprietor of Choki Handicrafts Pvt. Limited, has asked you to help him as he launches his company''s first e-commerce website. In college, Choki was a business major with an artistic bent. He helped to pay his way through college by decorating sneakers, T-shirts and banners with his hand-painted traditional designs. His business grew through word of mouth and through his participation in crafts fairs. By the time he earned his degree, Choki was running a successful business from his hostel room.
He expanded his sales efforts to include crafts fairs in nearby towns. He hired two college students to work for him, and he convinced several city gift shops to stock samples of his merchandise. The gift shops were not an ideal retail outlet for his products, however. Most people who want to buy traditionally decorated clothing and gift items want to choose specific designs or have special designs created just for them. Customers also want to choose the specific materials and items on which the design is placed. One of Choki''s expatriate customers suggested that he consider selling his products on the Web.
Realising that the Web would give Choki Handicrafts a chance to reach a much wider audience and would allow customers to choose design-gift combinations, Choki began gathering information and developing estimates about his planned Web activity. He bought a digital camera and took several hundred pictures of clothes (both local and foreign), shoes, designs and gift item-design combinations. He then hired a local Web designer to create sample pages for the website, including catalogue pages that contained the digital images.
When the Web designer had completed a prototype of the site, Choki worked with the designer to calculate page sizes (including the images). The average page size was 2 MB. Choki and his employees then navigated the prototype site several hundred times to develop an estimate of how many pages an average visitor would download. They concluded that an average site visitor would visit 50 pages during each visit. Choki worked with the Web designer to develop estimates of the activity they expect on the website during its first two years of operation. These estimates include:
- The database of Web page information (including the images) will require about 500 GB of disk space.
- The database management software itself will require about 100 GB of disk space.
- The shopping cart software will require about 2 GB of disk space.
- About 6000 customers will visit the site during the first month, and site traffic will grow about 20 percent each month during the first two years.
- The site should accommodate a peak traffic load of 1000 visitors at one time.
Choki wants to include features on the site that are similar to those found on competing sites (such as Amazon.com, eBay, etc.). Choki wants the site to provide a good experience for visitors. If the site is successful, it will generate sufficient revenue to allow an upgrade after two years. However, he does not want to spend more money than is necessary to get the site up and keep it running for the next two years.

1. Determine the features and capacities (RAM, disk storage, processor speed) that Choki should include in the web server computer he will need for his site. Recommend protection and security software packages such as anti-virus, anti-malware, anti-spam, etc. Summarise your purchase recommendation in a one-page memorandum to Choki. You may include information on vendors (such as Apple, Dell, Hewlett Packard, Acer, Sun, etc.). (20 marks)', 'MEMORANDUM
To: Mr. Choki Dhendup, CEO, Choki Handicrafts Pvt. Ltd.  From: IT consultant  Subject: Web server purchase recommendation
1. Expected load. Each visit downloads about 50 pages x 2 MB = 100 MB. Visits grow from 6,000 in month 1 to about 6,000 x 1.2^23 = 397,500 in month 24 - about 2.35 million visits in two years. In month 24 the site would send about 40 TB of data, and 1,000 visitors at once each pulling 100 MB in a 10-minute visit need roughly 1.3 Gbps. Page sizes must therefore be cut (compressed and thumbnail images, caching) and a content delivery network (CDN) or good hosting bandwidth used; the server itself must handle 1,000 concurrent sessions.
2. Server specification (two-year life):
- Processor: server-class multi-core CPU(s), e.g. two quad-core or one 8-core Intel Xeon/ AMD Opteron at 2 GHz or more.
- RAM: at least 16-32 GB ECC memory (more if the database runs on the same machine).
- Storage: 500 GB catalogue + 100 GB DBMS + 2 GB shopping cart = 602 GB, plus OS, logs, orders and growth: about 2 TB usable on hardware RAID (RAID 1 or 10) with hot-swap disks, plus an external backup device or online backup.
- Other: rack-mounted server with redundant power supplies, two gigabit network cards, remote management, a UPS and a 3-year next-business-day warranty. Suitable models: Dell PowerEdge, HP ProLiant, Sun/ Oracle or IBM x-series servers (Apple and Acer offer fewer server options). If the budget is tight, renting a dedicated or cloud server from a hosting company is cheaper and easier to scale.
3. Security software: server anti-virus/ anti-malware (e.g. a business endpoint security suite or ClamAV on Linux), host firewall plus a hardware firewall, anti-spam filtering for the company mail, an SSL/ TLS certificate for the shopping cart and payments (PCI DSS), intrusion detection, regular security patches, and automated daily backups.
Recommendation: buy one mid-range rack server as above (or lease an equivalent hosted server), optimise the page sizes and use a CDN, and review capacity every six months as traffic grows.', null, '[{"point": "Load worked out: 100 MB per visit (50 x 2 MB); visits month 24 = 6000 x 1.2^23 = about 397,500; about 2.35 million visits in two years; peak 1000 concurrent users -> bandwidth of the order of 1 Gbps or more; advice to compress images/ use a CDN (5)", "marks": 5}, {"point": "Storage: 500 + 100 + 2 = 602 GB plus OS, logs, orders and growth -> about 2 TB usable on RAID 1/ 5/ 10 with hot-swap disks, plus separate backup (3)", "marks": 3}, {"point": "Processor and RAM: multi-core server-class CPU (e.g. 1-2 quad/ 8-core Xeon/ Opteron, 2+ GHz) and 16-32 GB+ ECC RAM for 1000 concurrent sessions and the database (3)", "marks": 3}, {"point": "Other features: rack server with redundant power supplies, dual NICs, UPS, remote management, warranty/ support; option of hosting/ cloud instead of own server (3)", "marks": 3}, {"point": "Security software: anti-virus/ anti-malware for the server, host firewall/ hardware firewall, anti-spam for mail, SSL certificate for checkout, intrusion detection, patching and backups (3)", "marks": 3}, {"point": "Presented as a one-page memo (To/ From/ Date/ Subject, recommendation, costs/ vendors, justification) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Choki Handicrafts Pvt. Limited
Mr. Choki Dhendup, the CEO/ proprietor of Choki Handicrafts Pvt. Limited, has asked you to help him as he launches his company''s first e-commerce website. In college, Choki was a business major with an artistic bent. He helped to pay his way through college by decorating sneakers, T-shirts and banners with his hand-painted traditional designs. His business grew through word of mouth and through his participation in crafts fairs. By the time he earned his degree, Choki was running a successful business from his hostel room.
He expanded his sales efforts to include crafts fairs in nearby towns. He hired two college students to work for him, and he convinced several city gift shops to stock samples of his merchandise. The gift shops were not an ideal retail outlet for his products, however. Most people who want to buy traditionally decorated clothing and gift items want to choose specific designs or have special designs created just for them. Customers also want to choose the specific materials and items on which the design is placed. One of Choki''s expatriate customers suggested that he consider selling his products on the Web.
Realising that the Web would give Choki Handicrafts a chance to reach a much wider audience and would allow customers to choose design-gift combinations, Choki began gathering information and developing estimates about his planned Web activity. He bought a digital camera and took several hundred pictures of clothes (both local and foreign), shoes, designs and gift item-design combinations. He then hired a local Web designer to create sample pages for the website, including catalogue pages that contained the digital images.
When the Web designer had completed a prototype of the site, Choki worked with the designer to calculate page sizes (including the images). The average page size was 2 MB. Choki and his employees then navigated the prototype site several hundred times to develop an estimate of how many pages an average visitor would download. They concluded that an average site visitor would visit 50 pages during each visit. Choki worked with the Web designer to develop estimates of the activity they expect on the website during its first two years of operation. These estimates include:
- The database of Web page information (including the images) will require about 500 GB of disk space.
- The database management software itself will require about 100 GB of disk space.
- The shopping cart software will require about 2 GB of disk space.
- About 6000 customers will visit the site during the first month, and site traffic will grow about 20 percent each month during the first two years.
- The site should accommodate a peak traffic load of 1000 visitors at one time.
Choki wants to include features on the site that are similar to those found on competing sites (such as Amazon.com, eBay, etc.). Choki wants the site to provide a good experience for visitors. If the site is successful, it will generate sufficient revenue to allow an upgrade after two years. However, he does not want to spend more money than is necessary to get the site up and keep it running for the next two years.

2. Consider the advantages and disadvantages of each major operating system that Choki might use on the new web server computer. In a one-page memorandum to Choki, make a specific recommendation and support it with facts and a logical argument. If you do not believe that one operating system is clearly superior for this application, explain why. (15 marks)', 'MEMORANDUM - Operating system for the web server
Options:
1. Linux (Ubuntu Server, Red Hat Enterprise Linux/ CentOS, Debian): free or low-cost, very stable and secure, efficient on modest hardware, runs the most popular web stack (Linux, Apache/ Nginx, MySQL/ PostgreSQL, PHP - LAMP) and most open-source shopping carts. Disadvantages: needs staff or a contractor with Linux skills; paid support only with commercial versions.
2. Microsoft Windows Server: familiar graphical tools, easy administration for Windows users, integrates with IIS, ASP.NET and SQL Server, and has strong vendor support. Disadvantages: licence costs (server and client access), heavier on resources, a frequent target of malware, needs regular patching and reboots.
3. Unix and others (Oracle Solaris, FreeBSD, macOS Server): very reliable, but Solaris needs costly hardware and skills, FreeBSD has a smaller support base, and macOS Server has limited server hardware and software choice.
Recommendation: Linux (e.g. Ubuntu Server LTS or Red Hat/ CentOS). It has no or low licence cost - important because Choki does not want to spend more than necessary for two years - it is stable and secure for a public e-commerce site, and the shopping cart, database and web server software he needs are all available free for it. The local designer and a hosting company can provide support. Windows Server would be the better choice only if the chosen shopping-cart or database software runs only on Windows; in that case the choice of application should drive the choice of OS.', null, '[{"point": "Linux (e.g. Ubuntu Server, Red Hat/ CentOS): free/ low cost, stable, secure, efficient, huge open-source web stack (LAMP); needs Linux skills/ command line, support varies (4)", "marks": 4}, {"point": "Windows Server: familiar GUI, easy administration, IIS and .NET/ SQL Server integration, vendor support; licence costs, more frequent patching/ malware target, more resources (4)", "marks": 4}, {"point": "Unix/ others (Solaris, BSD, macOS Server): reliable but costly hardware/ skills or limited support (2)", "marks": 2}, {"point": "Specific, justified recommendation in memo format (e.g. Linux for low cost and the LAMP shopping-cart stack, or Windows if the cart/ DBMS needs it); notes that the choice depends on the software and skills (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Choki Handicrafts Pvt. Limited
Mr. Choki Dhendup, the CEO/ proprietor of Choki Handicrafts Pvt. Limited, has asked you to help him as he launches his company''s first e-commerce website. In college, Choki was a business major with an artistic bent. He helped to pay his way through college by decorating sneakers, T-shirts and banners with his hand-painted traditional designs. His business grew through word of mouth and through his participation in crafts fairs. By the time he earned his degree, Choki was running a successful business from his hostel room.
He expanded his sales efforts to include crafts fairs in nearby towns. He hired two college students to work for him, and he convinced several city gift shops to stock samples of his merchandise. The gift shops were not an ideal retail outlet for his products, however. Most people who want to buy traditionally decorated clothing and gift items want to choose specific designs or have special designs created just for them. Customers also want to choose the specific materials and items on which the design is placed. One of Choki''s expatriate customers suggested that he consider selling his products on the Web.
Realising that the Web would give Choki Handicrafts a chance to reach a much wider audience and would allow customers to choose design-gift combinations, Choki began gathering information and developing estimates about his planned Web activity. He bought a digital camera and took several hundred pictures of clothes (both local and foreign), shoes, designs and gift item-design combinations. He then hired a local Web designer to create sample pages for the website, including catalogue pages that contained the digital images.
When the Web designer had completed a prototype of the site, Choki worked with the designer to calculate page sizes (including the images). The average page size was 2 MB. Choki and his employees then navigated the prototype site several hundred times to develop an estimate of how many pages an average visitor would download. They concluded that an average site visitor would visit 50 pages during each visit. Choki worked with the Web designer to develop estimates of the activity they expect on the website during its first two years of operation. These estimates include:
- The database of Web page information (including the images) will require about 500 GB of disk space.
- The database management software itself will require about 100 GB of disk space.
- The shopping cart software will require about 2 GB of disk space.
- About 6000 customers will visit the site during the first month, and site traffic will grow about 20 percent each month during the first two years.
- The site should accommodate a peak traffic load of 1000 visitors at one time.
Choki wants to include features on the site that are similar to those found on competing sites (such as Amazon.com, eBay, etc.). Choki wants the site to provide a good experience for visitors. If the site is successful, it will generate sufficient revenue to allow an upgrade after two years. However, he does not want to spend more money than is necessary to get the site up and keep it running for the next two years.

3. Consider the advantages and disadvantages of each major web server software package for accomplishing Choki''s goals for this site. In a one-page memorandum to Choki, make a specific recommendation regarding which web server software package he should use, and explain your reasons. (15 marks)', 'MEMORANDUM - Web server software
Options:
1. Apache HTTP Server: free and open source, runs on Linux, Windows and Unix, the most widely used web server with a large community, many modules (PHP, SSL/ TLS, URL rewriting, caching) and support from almost all shopping-cart software. Disadvantage: with its classic process model it uses more memory per connection under very heavy concurrent load (tuning or the event module helps).
2. Microsoft Internet Information Services (IIS): included with Windows Server, easy graphical management, integrates with ASP.NET and Active Directory, good vendor support. Disadvantages: runs only on Windows, so it carries Windows licence costs, and fewer PHP-based carts are designed for it.
3. Nginx: free, very fast and light, excellent at serving large static files (images) and handling thousands of concurrent connections, and widely used as a reverse proxy/ cache in front of Apache. Disadvantages: fewer modules and a different configuration style; dynamic PHP needs a separate PHP-FPM process.
(Others such as lighttpd or Oracle iPlanet are less common and have smaller support communities.)
Recommendation: on the recommended Linux server, use Apache with PHP and SSL for the shopping cart and dynamic pages, with Nginx (or a CDN) in front to serve the many large catalogue images and handle the peak of 1,000 visitors at once. All are free, which keeps the two-year cost low, they are well supported by open-source carts, and the set-up can grow when the site is upgraded. If Windows Server is chosen instead, IIS is the natural choice.', null, '[{"point": "Apache HTTP Server: free, open source, runs on all OSs, most widely used, many modules (PHP, SSL, rewrite), large community; can use more memory under very high concurrency (4)", "marks": 4}, {"point": "Microsoft IIS: built into Windows Server, GUI management, best for ASP.NET; Windows only, licence cost via Windows (3)", "marks": 3}, {"point": "Nginx/ others (lighttpd, Sun Java System/ Oracle iPlanet): Nginx free, very fast for static files and many concurrent connections, good reverse proxy; fewer modules/ different configuration (3)", "marks": 3}, {"point": "Specific, justified recommendation in memo form consistent with the OS choice and goals (low cost, 1000 concurrent visitors, image-heavy pages, shopping cart, SSL) (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2011-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A customer''s address is stored in many rows of an orders table. When the address changes, some rows are updated and others are not, leaving inconsistent data. This problem caused by redundancy is called', null, 'Redundant (repeated) data cause update anomalies: a change must be made in every copy. Normalisation removes the redundancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Referential integrity', false, 1), ('B', 'An update anomaly', true, 2), ('C', 'A lost transaction', false, 3), ('D', 'A deadlock', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In dimensional modelling for a data warehouse, a star schema consists of', null, 'A star schema has one fact table (e.g. sales amounts) whose foreign keys point to dimension tables (date, product, customer, store) used to slice and filter the measures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tables linked in a hierarchy with no keys', false, 1), ('B', 'A central fact table of measures linked to surrounding dimension tables', true, 2), ('C', 'A single table holding all data in third normal form', false, 3), ('D', 'Several fact tables with no dimension tables', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is printed by the following C code?
int i = 0;
do {
    i++;
} while (i < 0);
printf("%d", i);', null, 'A do-while body always runs at least once: i becomes 1, the test 1 < 0 is false, the loop ends and 1 is printed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', true, 1), ('B', 'Nothing: infinite loop', false, 2), ('C', '-1', false, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An online shop that sells directly to individual consumers follows which e-commerce model?', null, 'B2C is business selling to consumers (e.g. Amazon''s retail site); B2B is between firms, C2C between consumers (e.g. eBay auctions), and G2B government to business.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'B2C (business-to-consumer)', true, 1), ('B', 'C2C (consumer-to-consumer)', false, 2), ('C', 'G2B (government-to-business)', false, 3), ('D', 'B2B (business-to-business)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a good guideline for error messages in an interactive system?', null, 'Good error messages are polite, specific and constructive: they say what went wrong in the user''s language and how to recover (Shneiderman; Nielsen''s heuristics).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Show only an error code so that the screen stays short', false, 1), ('B', 'Blame the user so that the mistake is not repeated', false, 2), ('C', 'Describe the problem in plain language and suggest how to correct it', true, 3), ('D', 'Use technical terms from the program''s source code', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does the query SELECT student_name FROM students WHERE class_name IN (SELECT class_name FROM students WHERE math_marks = 100); return?', null, 'The subquery lists the classes that have a student with 100 marks; IN then returns every student in any of those classes. (With = instead of IN the query fails if the subquery returns more than one class.)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The names and classes of students who scored 100 in mathematics', false, 1), ('B', 'Only the names of students who scored 100 in mathematics', false, 2), ('C', 'The names of students in classes where nobody scored 100 in mathematics', false, 3), ('D', 'The names of all students in every class in which at least one student scored 100 in mathematics', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an adaptive (dynamic) routing algorithm?', null, 'Distance vector (and link state) routing update their routes as the network changes; flooding and fixed/ static shortest-path routing are non-adaptive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fixed routing tables entered by the administrator', false, 1), ('B', 'Static shortest path routing', false, 2), ('C', 'Flooding', false, 3), ('D', 'Distance vector routing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which routing protocol is used to exchange routes between autonomous systems on the Internet?', null, 'BGP (Border Gateway Protocol) is the path-vector exterior gateway protocol between autonomous systems; OSPF, RIP and EIGRP are interior gateway protocols.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BGP', true, 1), ('B', 'RIP version 2', false, 2), ('C', 'OSPF', false, 3), ('D', 'EIGRP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
