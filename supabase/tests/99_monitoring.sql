-- Production readiness phase 5 (7 Dec 2026): error log, health check, alerts.
begin;
select tests.create_user('mon-stu@test.bt', 'Mon Student') as s \gset
select tests.create_user('mon-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');

-- 1. Closed to students and visitors.
set local role authenticated; select tests.login(:'s');
select tests.assert_fails($$select public.log_app_error('server', '/', 'GET', 'render', null, 'x')$$, 'students cannot write errors');
select tests.assert_fails($$select count(*) from public.app_errors$$, 'students cannot read errors');
select tests.assert_fails($$select public.system_health()$$, 'students cannot run the health check');
select tests.assert_fails($$select public.system_alerts_check()$$, 'students cannot run alerts');
select tests.assert_fails($$select public.app_errors_summary(7)$$, 'students cannot read the summary');
reset role; set local role anon;
select tests.assert_fails($$select public.log_app_error('csp', '/', null, null, null, 'x')$$, 'visitors cannot write errors');
select tests.assert_fails($$select public.system_health()$$, 'visitors cannot run the health check');
reset role;

-- 2. Healthy at the start.
set local role service_role;
select tests.assert((public.system_health() ->> 'ok')::boolean, 'healthy: ' || (public.system_health() ->> 'problems'));

-- 3. Recording: path only, grouped by fingerprint, bad source refused.
select tests.assert(public.log_app_error('server', '/exam/123?token=abc', 'POST', 'action', 'd1', 'TypeError: x 12345'), 'recorded');
select public.log_app_error('server', '/exam/123?token=zzz', 'POST', 'action', 'd2', 'TypeError: x 99999');
select tests.assert(not public.log_app_error('client', '/', null, null, null, 'x'), 'unknown source refused');
reset role;
select tests.assert(not exists (select 1 from public.app_errors where route like '%token%'), 'query strings never stored');
select tests.assert((select count(distinct fingerprint) from public.app_errors where route = '/exam/123') = 1, 'same error with different numbers is one group');

-- 4. Flood guard: at most 300 rows per 10 minutes.
insert into public.app_errors (source, route, message, fingerprint) select 'server', '/f', 'flood', 'f' from generate_series(1, 300);
set local role service_role;
select tests.assert(not public.log_app_error('server', '/f', 'GET', 'render', null, 'one more'), 'flood guard drops extra rows');
reset role;

-- 5. Problems are detected: many server errors, AI paused, AI failures, stuck queue, database size.
set local role service_role;
select tests.assert(public.system_health() -> 'problems' ? 'server_errors_high', 'error spike detected');
reset role;
update public.app_settings set value = value || '{"paused": true}' where key = 'ai.limits';
insert into public.ai_jobs (kind, provider, model, status, requested_by, input)
select 'answer_feedback', 'anthropic', 'm', 'failed', :'s', '{}' from generate_series(1, 5);
update public.app_settings set value = value || '{"db_size_warn_mb": 1}' where key = 'monitoring.config';
set local role service_role;
select tests.assert(public.system_health() -> 'problems' ?& array['ai_paused', 'ai_failures_high', 'database_size_high'], 'problems: ' || (public.system_health() ->> 'problems'));
select tests.assert(not (public.system_health() ->> 'ok')::boolean, 'not ok');

-- 6. Alerts: one notification per problem per day for each super admin, never to students; old errors cleaned.
select public.system_alerts_check();
select public.system_alerts_check();
reset role;
select tests.assert((select count(*) from public.notifications where user_id = :'b' and dedupe_key like 'alert-ai_paused-%') = 1, 'one alert per problem per day');
select tests.assert((select count(*) from public.notifications where user_id = :'b' and dedupe_key like 'alert-%') >= 4, 'each problem alerted');
select tests.assert(not exists (select 1 from public.notifications where user_id = :'s' and dedupe_key like 'alert-%'), 'students get no alerts');
insert into public.app_errors (source, route, message, fingerprint, created_at) values ('server', '/old', 'old', 'o', now() - interval '31 days');
set local role service_role; select public.system_alerts_check(); reset role;
select tests.assert(not exists (select 1 from public.app_errors where route = '/old'), 'errors older than 30 days removed');

-- 7. Staff summary.
set local role authenticated; select tests.login(:'b');
select tests.assert((public.app_errors_summary(7) ->> 'last_hour')::int >= 2, 'staff see counts');
select tests.assert(jsonb_array_length(public.app_errors_summary(7) -> 'groups') between 1 and 30, 'staff see groups');
reset role;

-- 8. No cron schema here: the scheduled-job checks are skipped safely; cleanup does nothing.
set local role service_role;
select tests.assert(public.monitoring_cron_problems() = '{}', 'no cron schema: no false alarm');
select tests.assert(public.monitoring_cron_cleanup() = 0, 'no cron schema: cleanup skipped');
reset role;
rollback;
