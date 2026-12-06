-- Production readiness phase 3 (6 Dec 2026): AI work recovers from crashes and provider problems without
-- charging twice; limits (per-student daily, daily budget, concurrency, pause) make requests wait, never lose them.
-- The real parallel test (10 requests at the same moment) is scripts/db/parallel-tests.sh.
begin;
update public.app_settings set value = jsonb_set(value, '{free_total}', '1') where key = 'evaluation.config';
select tests.create_user('ai-stu@test.bt', 'Queue Student') as s \gset
select tests.create_user('ai-two@test.bt', 'Other Student') as s2 \gset
select tests.create_user('ai-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
insert into public.subjects (stage, slug, name, paper_id) values ('ME', 'ai-governance', 'Governance', '00000000-0000-4000-8000-000000000412');

-- Makes a submitted typed answer for the current student (as that student).
create function pg_temp.make_answer(_q uuid) returns uuid language plpgsql as $$
declare _att uuid; _eq uuid;
begin
  _att := public.create_written_practice(_q, 30);
  _eq := (public.get_attempt_paper(_att) -> 'questions' -> 0 ->> 'exam_question_id')::uuid;
  perform public.save_answer(_att, _eq, null, false, 'A typed answer about the constitution, the monarchy and the separation of powers.');
  perform public.submit_attempt(_att);
  return (select id from public.attempt_answers where attempt_id = _att);
end;
$$;
-- Pretends time passed for a running job (as if the server crashed while it ran).
create function pg_temp.age_ev(_id uuid) returns void language sql as $$
  update public.evaluations set started_at = now() - interval '11 minutes' where id = _id $$;

set local role authenticated;
select tests.login(:'b');
select public.save_question(null, jsonb_build_object('stage','ME','question_type','essay','stem','Draw a labelled chart of the three branches of government and explain the importance of a constitutional monarchy.',
  'model_answer','A model answer of sufficient length for the test.','marks','10','is_free_sample',true,
  'subject_id',(select id from public.subjects where slug='ai-governance'),'paper_id','00000000-0000-4000-8000-000000000412'),
  '[]'::jsonb, '[{"label":"Content","description":"d","max_marks":10}]'::jsonb) as q \gset
select public.review_question(:'q', 'submit'); select public.review_question(:'q', 'verify'); select public.review_question(:'q', 'publish');

select tests.login(:'s');
update public.profiles set entry_category_id = (select id from public.exam_categories where code = 'administrative') where id = auth.uid();
select pg_temp.make_answer(:'q') as a1 \gset
select pg_temp.make_answer(:'q') as a2 \gset

-- 1. One evaluation left: a repeated request returns the same evaluation, a second answer is refused.
select public.request_answer_evaluation(:'a1') as ev1 \gset
select tests.assert(public.request_answer_evaluation(:'a1') = :'ev1'::uuid, 'double click returns the same evaluation');
select tests.assert_fails(format($$select public.request_answer_evaluation(%L)$$, :'a2'), 'no second evaluation with one left');
select tests.assert((public.my_evaluation_allowance() ->> 'used')::int = 1, 'charged once');
-- Students cannot run the server-side queue functions.
select tests.assert_fails(format($$select public.ai_claim_evaluation(%L)$$, :'ev1'), 'students cannot claim work');
select tests.assert_fails(format($$select public.ai_release_evaluation(%L, 'x', false)$$, :'ev1'), 'students cannot release work');
select tests.assert_fails($$select public.ai_pause('x')$$, 'students cannot pause the queue');
select tests.assert_fails($$select public.ai_status()$$, 'students cannot see the queue status');
reset role;
select tests.assert(pg_get_functiondef('public.request_answer_evaluation(uuid)'::regprocedure) ilike '%pg_advisory_xact_lock%', 'evaluation request takes the per-student lock');
select tests.assert(pg_get_functiondef('public.begin_transcription(uuid)'::regprocedure) ilike '%pg_advisory_xact_lock%', 'handwriting reading takes the per-student lock');
select tests.assert(pg_get_functiondef('public.request_improved_answer(uuid)'::regprocedure) ilike '%pg_advisory_xact_lock%', 'improved answer takes the per-student lock');

-- 2. Only one claim succeeds.
set local role service_role;
select tests.assert((public.ai_claim_evaluation(:'ev1') ->> 'ok')::boolean, 'first claim starts the work');
select tests.assert(not (public.ai_claim_evaluation(:'ev1') ->> 'ok')::boolean, 'a second claim of the same work is refused');
select tests.assert(public.ai_due_work(10) = '[]'::jsonb, 'running work is not due again');

-- 3. Crash mid-job: put back in the queue after 10 minutes; after 3 tries it fails and is not counted.
reset role; select pg_temp.age_ev(:'ev1'); set local role service_role;
select tests.assert((public.ai_recover_stale() ->> 'evaluations')::int = 1, 'stuck evaluation recovered');
select tests.assert((select status from public.evaluations where id = :'ev1') = 'queued', 'back in the queue');
select tests.assert(public.ai_due_work(10) -> 0 ->> 'id' = :'ev1', 'recovered work is due');
select tests.assert((public.ai_claim_evaluation(:'ev1') ->> 'attempt')::int = 2, 'second try');
reset role; select pg_temp.age_ev(:'ev1'); set local role service_role;
select public.ai_recover_stale();
select tests.assert((public.ai_claim_evaluation(:'ev1') ->> 'attempt')::int = 3, 'third try');
reset role; select pg_temp.age_ev(:'ev1'); set local role service_role;
select public.ai_recover_stale();
select tests.assert((select status from public.evaluations where id = :'ev1') = 'failed', 'fails for good after 3 tries');
set local role authenticated; select tests.login(:'s');
select tests.assert((public.my_evaluation_allowance() ->> 'remaining')::int = 1, 'failed evaluation is given back');

-- 4. Provider error: back in the queue with a wait, then fails for good; never charged twice.
select public.request_answer_evaluation(:'a1') as ev2 \gset
select tests.assert(:'ev2' <> :'ev1', 'a new request after a failure');
set local role service_role;
select public.ai_claim_evaluation(:'ev2');
select tests.assert(public.ai_release_evaluation(:'ev2', 'busy', true) = 'queued', 'temporary error: queued again');
select tests.assert((select next_attempt_at > now() from public.evaluations where id = :'ev2'), 'waits before the next try');
select tests.assert(public.ai_claim_evaluation(:'ev2') ->> 'reason' = 'later', 'not started before the wait is over');
reset role; update public.evaluations set next_attempt_at = now() - interval '1 second' where id = :'ev2'; set local role service_role;
select public.ai_claim_evaluation(:'ev2');
select public.ai_release_evaluation(:'ev2', 'busy', true);
reset role; update public.evaluations set next_attempt_at = null where id = :'ev2'; set local role service_role;
select public.ai_claim_evaluation(:'ev2');
select tests.assert(public.ai_release_evaluation(:'ev2', 'The evaluation could not be completed. You can try again.', true) = 'failed', 'gives up after the last try');
select tests.assert(public.ai_release_evaluation(:'ev2', 'again', true) = 'ignored', 'releasing twice changes nothing');
set local role authenticated; select tests.login(:'s');
select tests.assert((public.my_evaluation_allowance() ->> 'remaining')::int = 1, 'provider failure is given back');

-- 5. Credit exhausted: the queue pauses, the try is not counted, admins are alerted; nothing runs until it is on again.
select public.request_answer_evaluation(:'a1') as ev3 \gset
set local role service_role;
select public.ai_claim_evaluation(:'ev3');
select tests.assert(public.ai_release_evaluation(:'ev3', 'no credit', false, 'the AI account has run out of credit') = 'queued', 'credit problem: request kept');
select tests.assert((select attempts from public.evaluations where id = :'ev3') = 0, 'the try is not counted');
select tests.assert((public.ai_limits() ->> 'paused')::boolean, 'queue paused');
select tests.assert((select count(*) from public.notifications where user_id = :'b' and title = 'AI marking is paused') = 1, 'super admin alerted');
select tests.assert(public.ai_claim_evaluation(:'ev3') ->> 'reason' = 'paused', 'nothing starts while paused');
select tests.assert(public.ai_due_work(10) = '[]'::jsonb, 'worker has nothing to do while paused');
set local role authenticated; select tests.login(:'s');
select tests.assert((select queue_reason from public.evaluations where id = :'ev3') = 'paused', 'student sees why it waits');
select tests.assert((public.my_evaluation_allowance() ->> 'used')::int = 1, 'waiting request holds one evaluation, once');
select tests.login(:'b');
select tests.assert((public.ai_status() -> 'limits' ->> 'paused')::boolean, 'admin sees the pause');
update public.app_settings set value = value || '{"paused": false}' where key = 'ai.limits';
set local role service_role;
select tests.assert((public.ai_claim_evaluation(:'ev3') ->> 'ok')::boolean, 'starts once switched back on');
reset role;
insert into public.ai_jobs (kind, provider, model, status, requested_by, input, input_tokens, output_tokens)
values ('answer_feedback', 'anthropic', 'm', 'succeeded', :'s', '{}', 3000, 1500) returning id as job \gset
update public.evaluations set status = 'completed', ai_job_id = :'job', completed_at = now() where id = :'ev3';

-- An improved answer is refused without charge while paused.
update public.app_settings set value = value || '{"paused": true}' where key = 'ai.limits';
update public.app_settings set value = jsonb_set(value, '{free_total}', '5') where key = 'evaluation.config';
set local role authenticated; select tests.login(:'s');
select tests.assert_fails(format($$select public.request_improved_answer(%L)$$, :'ev3'), 'improved answer refused while paused');
select tests.assert((select count(*) from public.ai_allowance_uses where evaluation_id = :'ev3') = 0, 'nothing charged for it');
reset role;
update public.app_settings set value = value || '{"paused": false}' where key = 'ai.limits';

-- 6. Per-student daily limit: the request waits until tomorrow (Bhutan time).
update public.app_settings set value = value || '{"per_student_daily": 1}' where key = 'ai.limits';
set local role authenticated; select tests.login(:'s');
select public.request_answer_evaluation(:'a2') as ev4 \gset
set local role service_role;
select tests.assert(public.ai_claim_evaluation(:'ev4') ->> 'reason' = 'daily_limit', 'second evaluation today waits');
select tests.assert((select next_attempt_at from public.evaluations where id = :'ev4') = public.ai_day_start() + interval '1 day', 'it runs after midnight');
select tests.assert((select status from public.evaluations where id = :'ev4') = 'queued', 'still saved in the queue');
reset role;
update public.app_settings set value = value || '{"per_student_daily": 15}' where key = 'ai.limits';
update public.evaluations set next_attempt_at = null where id = :'ev4';

-- 7. Daily budget for all students: requests wait once today's estimated spend reaches the cap ($5 minimum here).
select tests.assert(public.ai_daily_cap_usd() = 5, 'minimum daily budget');
insert into public.ai_jobs (kind, provider, model, status, requested_by, input, input_tokens, output_tokens)
values ('answer_transcription', 'anthropic', 'm', 'succeeded', :'s2', '{}', 0, 250000) returning id as bigjob \gset
set local role service_role;
select tests.assert(public.ai_claim_evaluation(:'ev4') ->> 'reason' = 'spend_cap', 'over budget: waits');
reset role;
delete from public.ai_jobs where id = :'bigjob';
update public.evaluations set next_attempt_at = null where id = :'ev4';

-- 8. Concurrency: with one AI call allowed at a time, a second waits a minute.
update public.app_settings set value = value || '{"max_concurrent": 1}' where key = 'ai.limits';
update public.attempt_answers set transcript_status = 'reading', transcript_started_at = now() where id = :'a1';  -- pretend another call is running
set local role service_role;
select tests.assert(public.ai_claim_evaluation(:'ev4') ->> 'reason' = 'busy', 'too many running: waits');
reset role;
update public.attempt_answers set transcript_status = null, transcript_started_at = null where id = :'a1';
update public.app_settings set value = value || '{"max_concurrent": 6}' where key = 'ai.limits';
update public.evaluations set next_attempt_at = null where id = :'ev4';
set local role service_role;
select tests.assert((public.ai_claim_evaluation(:'ev4') ->> 'ok')::boolean, 'starts when there is room');

-- 9. Handwriting: a paid re-read is refunded when reading finally fails; it cannot be started twice.
set local role authenticated; select tests.login(:'s');
select public.create_written_practice(:'q', null) as att \gset
select (public.get_attempt_paper(:'att') -> 'questions' -> 0 ->> 'exam_question_id') as eq \gset
select public.set_answer_mode(:'att', :'eq', 'handwritten') as hw \gset
select public.add_answer_page(:'hw', :'s' || '/' || :'hw' || '/p1.jpg', 1200, 1600, 300000);
select public.submit_attempt(:'att');
reset role;
insert into public.ai_jobs (kind, provider, model, status, requested_by, input)
select 'answer_transcription', 'anthropic', 'm', 'succeeded', :'s', jsonb_build_object('answer_id', :'hw') from generate_series(1, 3);
set local role authenticated; select tests.login(:'s');
select tests.assert(public.begin_transcription(:'hw') ->> 'charge_id' is not null, 'extra re-read is charged once');
select tests.assert_fails(format($$select public.begin_transcription(%L)$$, :'hw'), 'cannot start reading twice');
select tests.assert((select count(*) from public.ai_allowance_uses where answer_id = :'hw') = 1, 'one charge');
set local role service_role;
select tests.assert(jsonb_array_length(public.ai_claim_transcription(:'hw') -> 'paths') = 1, 'claim returns the pages');
select tests.assert(not (public.ai_claim_transcription(:'hw') ->> 'ok')::boolean, 'second claim refused');
reset role; update public.attempt_answers set transcript_started_at = now() - interval '11 minutes' where id = :'hw'; set local role service_role;
select tests.assert((public.ai_recover_stale() ->> 'transcriptions')::int = 1, 'stuck reading recovered');
select tests.assert((select transcript_status = 'reading' and transcript_started_at is null from public.attempt_answers where id = :'hw'), 'reading queued again');
select tests.assert(public.ai_claim_transcription(:'hw') ->> 'reason' = 'later', 'waits a little before the next try');
reset role; update public.attempt_answers set transcript_next_at = null where id = :'hw'; set local role service_role;
select tests.assert((public.ai_claim_transcription(:'hw') ->> 'attempt')::int = 2, 'second try');
select tests.assert(public.ai_release_transcription(:'hw', 'x', true) = 'queued', 'temporary error: queued again');
reset role; update public.attempt_answers set transcript_next_at = null where id = :'hw'; set local role service_role;
select tests.assert((public.ai_claim_transcription(:'hw') ->> 'attempt')::int = 3, 'third try');
select tests.assert(public.ai_release_transcription(:'hw', 'Your handwriting could not be read right now.', true) = 'failed', 'reading fails after 3 tries');
select tests.assert((select count(*) from public.ai_allowance_uses where answer_id = :'hw') = 0, 'the paid re-read is refunded');
select tests.assert((select transcript_status from public.attempt_answers where id = :'hw') = 'failed', 'student can try again');

-- 10. Old running AI job rows are closed so the budget estimate stays right.
reset role;
insert into public.ai_jobs (kind, provider, model, status, requested_by, input, created_at)
values ('answer_feedback', 'anthropic', 'm', 'running', :'s', '{}', now() - interval '20 minutes') returning id as oldjob \gset
set local role service_role;
select public.ai_recover_stale();
select tests.assert((select status from public.ai_jobs where id = :'oldjob') = 'failed', 'abandoned job closed');
rollback;
