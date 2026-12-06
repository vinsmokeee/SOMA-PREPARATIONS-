-- Live check after phase 3 (rolled back; changes nothing): as a student-only account, the queue functions
-- are closed, the allowance still works, and the requests take the per-student lock.
begin;
create temp table r (k text, v text);
grant all on r to authenticated, anon;
select set_config('ph3.s', (select p.id::text from public.profiles p where not exists (select 1 from public.user_roles ur where ur.user_id = p.id and ur.role <> 'student') limit 1), true);
select set_config('request.jwt.claims', json_build_object('sub', current_setting('ph3.s'), 'role', 'authenticated')::text, true);
set local role authenticated;
do $$ begin perform public.ai_claim_evaluation(gen_random_uuid()); insert into r values ('student claim', 'ALLOWED'); exception when others then insert into r values ('student claim', 'blocked: ' || sqlstate); end $$;
do $$ begin perform public.ai_status(); insert into r values ('student status', 'ALLOWED'); exception when others then insert into r values ('student status', 'blocked: ' || sqlstate); end $$;
do $$ begin perform public.ai_pause('x'); insert into r values ('student pause', 'ALLOWED'); exception when others then insert into r values ('student pause', 'blocked: ' || sqlstate); end $$;
do $$ begin perform public.ai_recover_stale(); insert into r values ('student recover', 'ALLOWED'); exception when others then insert into r values ('student recover', 'blocked: ' || sqlstate); end $$;
insert into r select 'allowance', public.my_evaluation_allowance()::text;
do $$ begin perform public.request_answer_evaluation(gen_random_uuid()); exception when others then insert into r values ('request unknown answer', sqlerrm); end $$;
reset role;
set local role anon;
do $$ begin perform public.ai_due_work(1); insert into r values ('anon due work', 'ALLOWED'); exception when others then insert into r values ('anon due work', 'blocked: ' || sqlstate); end $$;
reset role;
insert into r select 'server due work', public.ai_due_work(5)::text;
insert into r select 'server pending', public.ai_work_pending()::text;
select json_agg(json_build_object(k, v)) from r;
rollback;
