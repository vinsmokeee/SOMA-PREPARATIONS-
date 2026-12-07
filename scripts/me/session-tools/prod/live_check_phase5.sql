-- Phase 5 live check (rolled back, nothing kept).
begin;
create temp table r (step text, ok boolean);
grant all on r to authenticated, anon, service_role;
do $$
declare _s uuid; _ok boolean;
begin
  select ur.user_id into _s from public.user_roles ur where ur.role = 'student'
    and not exists (select 1 from public.user_roles x where x.user_id = ur.user_id and x.role <> 'student') limit 1;
  perform set_config('request.jwt.claims', json_build_object('sub', _s, 'role', 'authenticated')::text, true);
  set local role authenticated;
  begin perform count(*) from public.app_errors; _ok := false; exception when others then _ok := true; end;
  insert into r values ('student cannot read errors', _ok);
  begin perform public.system_health(); _ok := false; exception when others then _ok := true; end;
  insert into r values ('student cannot run health', _ok);
  begin perform public.app_errors_summary(7); _ok := false; exception when others then _ok := true; end;
  insert into r values ('student cannot read summary', _ok);
  reset role;
  set local role service_role;
  insert into r values ('server can record an error', public.log_app_error('server', '/live-check?x=1', 'GET', 'render', null, 'live check'));
  insert into r values ('health ok', (public.system_health() ->> 'ok')::boolean);
  insert into r values ('cron checks run (live has cron)', public.monitoring_cron_problems() = '{}');
  reset role;
  insert into r values ('query string not stored', exists (select 1 from public.app_errors where route = '/live-check'));
end $$;
select * from r;
rollback;
