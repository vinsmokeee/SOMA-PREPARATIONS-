-- Phase 4 live check (rolled back, nothing is kept): closed to students, works for the server, per-student limit.
begin;
create temp table r (step text, ok boolean);
grant all on r to authenticated, anon, service_role;
do $$
declare _s uuid; _ok boolean; _g jsonb;
begin
  select ur.user_id into _s from public.user_roles ur where ur.role = 'student'
    and not exists (select 1 from public.user_roles x where x.user_id = ur.user_id and x.role <> 'student') limit 1;
  perform set_config('request.jwt.claims', json_build_object('sub', _s, 'role', 'authenticated')::text, true);
  set local role authenticated;
  begin perform public.rate_limit_check('x', 'k', 1, 60); _ok := false; exception when others then _ok := true; end;
  insert into r values ('student cannot use limiter', _ok);
  begin perform count(*) from public.rate_limit_hits; _ok := false; exception when others then _ok := true; end;
  insert into r values ('student cannot read hits', _ok);
  begin perform public.abuse_summary(7); _ok := false; exception when others then _ok := true; end;
  insert into r values ('student cannot read summary', _ok);
  reset role;
  set local role service_role;
  insert into r values ('server: first hit allowed', (public.rate_limit_check('live_check', 'phase4-' || _s, 1, 60) ->> 'allowed')::boolean);
  insert into r values ('server: second is over (log mode still allows)', (public.rate_limit_check('live_check', 'phase4-' || _s, 1, 60) ->> 'over')::boolean);
  reset role;
  insert into r values ('mode is log', public.abuse_mode() = 'log');
  insert into r values ('student gate open today', public.ai_gate(_s, 'evaluation') is null or public.ai_gate(_s, 'evaluation') ->> 'reason' <> 'student_spend');
  insert into r values ('per-student limit is 0.5', (public.ai_limits() ->> 'per_student_daily_usd')::numeric = 0.5);
end $$;
select * from r;
rollback;
