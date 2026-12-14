-- Automatic marking when an examination is submitted (founder, 14 Dec 2026): start_attempt_marking puts every ready written
-- answer in the AI queue as the student, with the same checks and allowance as pressing Evaluate; the score summary says
-- which answers still need the student's check (handwritten) and which wait for the daily limit.
begin;
update public.app_settings set value = jsonb_set(value, '{free_total}', '2') where key = 'evaluation.config';
select tests.create_user('am-stu@test.bt', 'Auto Student') as s \gset
select tests.create_user('am-oth@test.bt', 'Other Student') as o \gset
select tests.create_user('am-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
insert into public.subjects (stage, slug, name, paper_id) values ('ME', 'am-governance', 'Governance', '00000000-0000-4000-8000-000000000412');

create function pg_temp.make_attempt(_q uuid, _text text) returns uuid language plpgsql as $$
declare _att uuid; _eq uuid;
begin
  _att := public.create_written_practice(_q, 30);
  _eq := (public.get_attempt_paper(_att) -> 'questions' -> 0 ->> 'exam_question_id')::uuid;
  perform public.save_answer(_att, _eq, null, false, _text);
  return _att;
end;
$$;
create temp table r (n int primary key, j jsonb);
grant all on r to authenticated;

set local role authenticated;
select tests.login(:'b');
select public.save_question(null, jsonb_build_object('stage','ME','question_type','essay','stem','Explain the importance of a constitutional monarchy and the separation of powers.',
  'model_answer','A model answer of sufficient length for the test.','marks','10','is_free_sample',true,
  'subject_id',(select id from public.subjects where slug='am-governance'),'paper_id','00000000-0000-4000-8000-000000000412'),
  '[]'::jsonb, '[{"label":"Content","description":"d","max_marks":10}]'::jsonb) as q \gset
select public.review_question(:'q', 'submit'); select public.review_question(:'q', 'verify'); select public.review_question(:'q', 'publish');

select tests.login(:'s');
update public.profiles set entry_category_id = (select id from public.exam_categories where code = 'administrative') where id = auth.uid();
select pg_temp.make_attempt(:'q', 'A typed answer about the constitution, the monarchy and the separation of powers.') as t1 \gset
-- 1. Not before the examination is submitted.
insert into r values (1, public.start_attempt_marking(:'t1'));
select public.submit_attempt(:'t1');
-- 2. After submit: the typed answer is queued; a second call adds nothing (one evaluation per answer).
insert into r values (2, public.start_attempt_marking(:'t1'));
insert into r values (3, public.start_attempt_marking(:'t1'));
insert into r values (4, public.attempt_score_summary(:'t1'));
-- 3. Another student cannot start marking on this attempt.
select tests.login(:'o');
select tests.assert_fails($$select public.start_attempt_marking('$$ || :'t1' || $$')$$, 'ATTEMPT_NOT_FOUND');
reset role;

select tests.assert((select jsonb_array_length(j -> 'queued') = 0 from r where n = 1), 'nothing is marked while the examination is still open');
select tests.assert((select jsonb_array_length(j -> 'queued') = 1 and not (j ->> 'no_allowance')::boolean from r where n = 2), 'submitted: the typed answer is queued');
select tests.assert((select count(*) = 1 from public.evaluations ev join public.attempt_answers aa on aa.id = ev.answer_id
  where aa.attempt_id = :'t1' and ev.method = 'ai_feedback' and ev.status = 'queued' and ev.requested_by = :'s'), 'one AI evaluation, requested by the student');
select tests.assert((select jsonb_array_length(j -> 'queued') = 0 from r where n = 3), 'a second call adds nothing');
select tests.assert((select j ->> 'final' = 'false' and (j ->> 'marking')::int = 1 and (j ->> 'waiting')::int = 0 from r where n = 4), 'summary: being marked');

-- 4. Held by the daily limit: shown as waiting for later, not as being marked.
update public.evaluations set queue_reason = 'daily_limit', next_attempt_at = now() + interval '1 day'
where answer_id = (select id from public.attempt_answers where attempt_id = :'t1');
set local role authenticated;
select tests.login(:'s');
insert into r values (5, public.attempt_score_summary(:'t1'));
-- 5. A handwritten answer whose text is not confirmed is left for the student; a blank answer is never queued.
select pg_temp.make_attempt(:'q', 'A handwritten answer read from pages.') as t2 \gset
select public.submit_attempt(:'t2');
reset role;
update public.attempt_answers set answer_mode = 'handwritten', transcript_status = 'needs_review' where attempt_id = :'t2';
set local role authenticated;
select tests.login(:'s');
insert into r values (6, public.start_attempt_marking(:'t2'));
insert into r values (7, public.attempt_score_summary(:'t2'));
select pg_temp.make_attempt(:'q', '   ') as t3 \gset
select public.submit_attempt(:'t3');
insert into r values (8, public.start_attempt_marking(:'t3'));
-- 6. Confirmed handwritten text is marked; then the allowance (2) is used up and the next attempt is told so.
reset role;
update public.attempt_answers set transcript_status = 'confirmed' where attempt_id = :'t2';
set local role authenticated;
select tests.login(:'s');
insert into r values (9, public.start_attempt_marking(:'t2'));
select pg_temp.make_attempt(:'q', 'Another typed answer about the constitution and the separation of powers.') as t4 \gset
select public.submit_attempt(:'t4');
insert into r values (10, public.start_attempt_marking(:'t4'));
insert into r values (11, public.attempt_score_summary(:'t4'));
reset role;

select tests.assert((select j ->> 'final' = 'false' and (j ->> 'delayed')::int = 1 and (j ->> 'marking')::int = 0 from r where n = 5), 'daily limit: waiting for later');
select tests.assert((select jsonb_array_length(j -> 'queued') = 0 from r where n = 6), 'handwritten text not confirmed: not queued');
select tests.assert((select (j ->> 'to_check')::int = 1 and (j ->> 'waiting')::int = 0 and j ->> 'final' = 'false' from r where n = 7), 'summary: the handwritten answer needs the student''s check');
select tests.assert((select jsonb_array_length(j -> 'queued') = 0 from r where n = 8), 'a blank answer is not queued');
select tests.assert((select jsonb_array_length(j -> 'queued') = 1 from r where n = 9), 'confirmed handwritten text is queued');
select tests.assert((select jsonb_array_length(j -> 'queued') = 0 and (j ->> 'no_allowance')::boolean from r where n = 10), 'no AI markings left: nothing queued, and the page is told');
select tests.assert((select (j ->> 'waiting')::int = 1 from r where n = 11), 'that answer stays "not marked" (compare with the model answer)');
rollback;
