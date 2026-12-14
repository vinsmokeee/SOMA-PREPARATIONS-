begin;
-- One score out of the paper's full marks: multiple choice + written marks, "answer any N" counted once, states and "final".
select tests.create_user('ss-stu@test.bt', 'S') as s \gset
select tests.create_user('ss-oth@test.bt', 'O') as o \gset
select id as p from public.exam_papers where code = 'me-general-2' \gset
create temp table qs (k text primary key, id uuid not null default gen_random_uuid(), qtype public.question_type, marks numeric);
insert into qs (k, qtype, marks) values ('m1', 'mcq', 1), ('m2', 'mcq', 1), ('w1', 'essay', 10), ('e1', 'essay', 20), ('e2', 'essay', 20), ('p1', 'passage', 5), ('p2', 'passage', 5);
insert into public.questions (id, stage, question_type, stem, marks, paper_id, status, origin)
select id, 'ME', qtype, 'score summary ' || k, marks, :'p', 'draft', 'original' from qs;
insert into public.exams (id, slug, title, stage, kind, paper_id, duration_minutes, total_marks, status, owner_id)
values ('00000000-0000-4000-8000-0000000d0001', 'mock-ss', 'Paper II mock', 'ME', 'mock', :'p', 180, null, 'draft', :'s');
insert into public.exam_questions (exam_id, question_id, position, marks, section_order, choice_group, choose_any, is_optional)
select '00000000-0000-4000-8000-0000000d0001', id, row_number() over (order by k), marks,
       case when k like 'm%' then 1 when k = 'w1' then 2 when k like 'e%' then 3 else 4 end,
       case when k like 'p%' then 'gp' else 'g' || k end,
       case when k like 'e%' then 1 end, k like 'e%'
from qs;
insert into public.exam_attempts (id, exam_id, user_id, status, submitted_at, deadline_at, score, max_score, chosen_groups)
values ('00000000-0000-4000-8000-0000000d0002', '00000000-0000-4000-8000-0000000d0001', :'s', 'submitted', now(), now() + interval '1 hour', 1, 62, '{ge2}');
-- Answers: w1 marked 6; e1 answered but NOT chosen, marked 18; e2 chosen, answered, not evaluated yet; p1 being marked; p2 blank.
insert into public.attempt_answers (id, attempt_id, exam_question_id, text_answer)
select gen_random_uuid(), '00000000-0000-4000-8000-0000000d0002', eq.id, case when qs.k = 'p2' then '' else 'An answer.' end
from public.exam_questions eq join qs on qs.id = eq.question_id where qs.k in ('w1', 'e1', 'e2', 'p1', 'p2');
create temp table ans as select qs.k, aa.id from public.attempt_answers aa join public.exam_questions eq on eq.id = aa.exam_question_id join qs on qs.id = eq.question_id;
insert into public.evaluations (answer_id, method, evaluator_id, status, score, max_score, completed_at)
select id, 'expert', :'o', 'completed', case k when 'w1' then 6 else 18 end, case k when 'w1' then 10 else 20 end, now() from ans where k in ('w1', 'e1');
insert into public.evaluations (answer_id, method, status, requested_by) select id, 'ai_feedback', 'queued', :'s' from ans where k = 'p1';
create temp table r (n int primary key, s jsonb);
grant all on r to authenticated;

set local role authenticated;
select tests.login(:'s');
insert into r values (1, public.attempt_score_summary('00000000-0000-4000-8000-0000000d0002'));
reset role;
select tests.assert((select (s ->> 'mcq_max')::numeric = 2 and (s ->> 'mcq_score')::numeric = 1 from r where n = 1), 'multiple choice: 1 of 2');
select tests.assert((select (s ->> 'max')::numeric = 42 from r where n = 1), 'no printed total: 2 + 10 + one 20-mark essay + the 10-mark case = 42 (the second essay is not added)');
select tests.assert((select (s ->> 'written_score')::numeric = 6 and (s ->> 'total')::numeric = 7 from r where n = 1), 'only the chosen essay counts: the unchosen one marked 18 is left out');
select tests.assert((select not (s ->> 'final')::boolean and (s ->> 'waiting')::int = 1 and (s ->> 'marking')::int = 1 and (s ->> 'not_answered')::int = 1 from r where n = 1),
  'marks so far: one answer to evaluate, one being marked, one blank (counts 0 straight away)');
select tests.assert((select x ->> 'state' = 'not_counted' from r, jsonb_array_elements(r.s -> 'items') x
  join public.exam_questions eq on eq.id = (x ->> 'exam_question_id')::uuid join qs on qs.id = eq.question_id where r.n = 1 and qs.k = 'e1'), 'the essay not chosen is shown as not counted');

-- Everything marked: final, out of the mock's printed total.
update public.evaluations set status = 'withdrawn' where answer_id = (select id from ans where k = 'p1');
insert into public.evaluations (answer_id, method, evaluator_id, status, score, max_score, completed_at)
select id, 'expert', :'o', 'completed', case k when 'e2' then 12 else 4 end, case k when 'e2' then 20 else 5 end, now() from ans where k in ('e2', 'p1');
update public.exams set total_marks = 100 where id = '00000000-0000-4000-8000-0000000d0001';
set local role authenticated;
select tests.login(:'s');
insert into r values (2, public.attempt_score_summary('00000000-0000-4000-8000-0000000d0002'));
reset role;
select tests.assert((select (s ->> 'final')::boolean and (s ->> 'total')::numeric = 23 and (s ->> 'max')::numeric = 100 and (s ->> 'written_max')::numeric = 98 from r where n = 2),
  'final: 1 + 6 + 12 + 4 = 23 out of the printed 100');

-- An older mock with no saved choice: the best essay counts once.
update public.exam_attempts set chosen_groups = null where id = '00000000-0000-4000-8000-0000000d0002';
set local role authenticated;
select tests.login(:'s');
insert into r values (3, public.attempt_score_summary('00000000-0000-4000-8000-0000000d0002'));
select tests.assert((select total = 29 and final from public.my_attempt_totals(array['00000000-0000-4000-8000-0000000d0002'::uuid])), 'history list shows the same total');
select tests.login(:'o');
select tests.assert(public.attempt_score_summary('00000000-0000-4000-8000-0000000d0002') is null, 'another student sees nothing');
select tests.assert((select count(*) = 0 from public.my_attempt_totals(array['00000000-0000-4000-8000-0000000d0002'::uuid])), 'nor in their history');
reset role;
select tests.assert((select (s ->> 'total')::numeric = 29 from r where n = 3), 'no saved choice: the better essay (18) counts, not both: 1 + 6 + 18 + 4 = 29');
rollback;
