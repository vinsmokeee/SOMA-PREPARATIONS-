-- Production readiness phase 4 (6 Dec 2026): rate limits (log mode first), cleanup, admin summary, and the
-- per-student daily AI spending limit. The 20-at-once concurrency check is in scripts/db/parallel-tests.sh.
begin;
select tests.create_user('ab-stu@test.bt', 'Rate Student') as s \gset
select tests.create_user('ab-two@test.bt', 'Other Student') as s2 \gset
select tests.create_user('ab-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');

-- 1. Closed to students and visitors; open to the server.
set local role authenticated; select tests.login(:'s');
select tests.assert_fails($$select public.rate_limit_check('x', 'k', 1, 60)$$, 'students cannot use the limiter');
select tests.assert_fails($$select public.rate_limit_record('k')$$, 'students cannot record hits');
select tests.assert_fails($$select public.abuse_cleanup()$$, 'students cannot run cleanup');
select tests.assert_fails($$select count(*) from public.rate_limit_hits$$, 'students cannot read hits');
select tests.assert_fails($$select count(*) from public.abuse_events$$, 'students cannot read events');
select tests.assert_fails($$select public.abuse_summary(7)$$, 'students cannot read the summary');
reset role; set local role anon;
select tests.assert_fails($$select public.rate_limit_check('x', 'k', 1, 60)$$, 'visitors cannot use the limiter');
reset role;

-- 2. LOG mode (the starting mode): over the limit is recorded but nothing is blocked.
select tests.assert(public.abuse_mode() = 'log', 'starts in log mode');
set local role service_role;
select tests.assert((public.rate_limit_check('login_fail', 'a', 2, 60) ->> 'allowed')::boolean, 'hit 1');
select tests.assert((public.rate_limit_check('login_fail', 'a', 2, 60) ->> 'allowed')::boolean, 'hit 2');
select tests.assert((public.rate_limit_check('login_fail', 'a', 2, 60) ->> 'over')::boolean, 'third is over the limit');
select tests.assert((public.rate_limit_check('login_fail', 'a', 2, 60) ->> 'allowed')::boolean, 'but log mode still allows it');
reset role;
select tests.assert((select count(*) from public.abuse_events where rule = 'login_fail' and not blocked) = 2, 'would-block events logged, not blocked');
select tests.assert((select count(*) from public.rate_limit_hits where key = 'a') = 2, 'over-limit attempts are not recorded');

-- 3. ENFORCE mode: the same attempts are blocked with a wait; other keys are unaffected.
update public.app_settings set value = '{"mode": "enforce"}' where key = 'abuse.config';
set local role service_role;
select tests.assert(not (public.rate_limit_check('login_fail', 'a', 2, 60) ->> 'allowed')::boolean, 'blocked in enforce mode');
select tests.assert((select (r ->> 'retry_after')::int between 1 and 60 from (select public.rate_limit_check('login_fail', 'a', 2, 60) r) x), 'a wait of at most the window is reported');
select tests.assert((public.rate_limit_check('login_fail', 'someone-else', 2, 60) ->> 'allowed')::boolean, 'another key is not affected');
reset role;
select tests.assert((select count(*) from public.abuse_events where rule = 'login_fail' and blocked) = 2, 'blocked events logged ');

-- 4. The wait always ends (sliding window): old hits stop counting.
update public.rate_limit_hits set hit_at = now() - interval '2 minutes' where key = 'a';
set local role service_role;
select tests.assert((public.rate_limit_check('login_fail', 'a', 2, 60) ->> 'allowed')::boolean, 'allowed again after the window');
-- Checking without recording (sign-in checks before the attempt, records only failures).
select public.rate_limit_check('peek', 'p', 1, 60, false);
select public.rate_limit_check('peek', 'p', 1, 60, false);
reset role;
select tests.assert((select count(*) from public.rate_limit_hits where key = 'p') = 0, 'peek records nothing');
set local role service_role;
select public.rate_limit_record('p');
select tests.assert(not (public.rate_limit_check('peek', 'p', 1, 60, false) ->> 'allowed')::boolean, 'a recorded failure counts for the next check');
-- Bad input never blocks anyone.
select tests.assert((public.rate_limit_check('x', null, 1, 60) ->> 'allowed')::boolean, 'no key: allowed');
select tests.assert((public.rate_limit_check('x', 'k', 0, 60) ->> 'allowed')::boolean, 'bad limit: allowed');
select tests.assert((public.rate_limit_check('x', repeat('k', 300), 1, 60) ->> 'allowed')::boolean, 'oversized key: allowed');
reset role;

-- 5. Cleanup: hits older than 2 days and events older than 30 days go.
insert into public.rate_limit_hits (key, hit_at) values ('old', now() - interval '3 days'), ('new', now());
insert into public.abuse_events (rule, mode, blocked, created_at) values ('old', 'log', false, now() - interval '40 days');
set local role service_role;
select tests.assert((public.abuse_cleanup() ->> 'hits')::int >= 1, 'old hits removed');
reset role;
select tests.assert(not exists (select 1 from public.rate_limit_hits where key = 'old') and exists (select 1 from public.rate_limit_hits where key = 'new'), 'only old hits removed');
select tests.assert(not exists (select 1 from public.abuse_events where rule = 'old'), 'old events removed');

-- 6. The summary is for staff.
set local role authenticated; select tests.login(:'b');
select tests.assert(public.abuse_summary(7) ->> 'mode' = 'enforce', 'staff see the mode');
select tests.assert(jsonb_array_length(public.abuse_summary(7) -> 'rules') >= 1, 'staff see the rules');
reset role;

-- 7. Per-student daily AI spending limit: one student reaching it waits; others are unaffected.
update public.app_settings set value = value || '{"per_student_daily_usd": 0.05}' where key = 'ai.limits';
insert into public.ai_jobs (kind, provider, model, status, requested_by, input, input_tokens, output_tokens)
values ('answer_feedback', 'anthropic', 'm', 'succeeded', :'s', '{}', 3000, 1500);   -- about 4 cents
select tests.assert(public.ai_gate(:'s', 'evaluation') is null, 'under the student limit: allowed');
insert into public.ai_jobs (kind, provider, model, status, requested_by, input, input_tokens, output_tokens)
values ('answer_transcription', 'anthropic', 'm', 'succeeded', :'s', '{}', 6000, 800);   -- about 4 cents more
select tests.assert(public.ai_gate(:'s', 'evaluation') ->> 'reason' = 'student_spend', 'over the student limit: waits');
select tests.assert(public.ai_gate(:'s', 'transcription') ->> 'reason' = 'student_spend', 'handwriting reading waits too');
select tests.assert(public.ai_gate(:'s', 'improved') ->> 'reason' = 'student_spend', 'improved answers wait too');
select tests.assert((public.ai_gate(:'s', 'evaluation') ->> 'next_at')::timestamptz = public.ai_day_start() + interval '1 day', 'until after midnight Bhutan time');
select tests.assert(public.ai_gate(:'s2', 'evaluation') is null, 'another student is not affected');
select tests.assert(pg_get_functiondef('public.request_improved_answer(uuid)'::regprocedure) ilike '%student_spend%', 'improved answer is refused without charge at the student limit');
-- The setting is read with a safe default when missing.
update public.app_settings set value = value - 'per_student_daily_usd' where key = 'ai.limits';
select tests.assert((public.ai_limits() ->> 'per_student_daily_usd')::numeric = 0.5, 'default 50 cents a day');
rollback;
