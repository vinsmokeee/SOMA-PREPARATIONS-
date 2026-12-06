-- Live check for phase 2 as a student-only account; runs inside a transaction and ROLLS BACK (nothing saved).
-- Usage: bash scripts/me/session-tools/q.sh scripts/me/session-tools/prod/live_check_phase2.sql
begin;
select set_config('request.jwt.claims', json_build_object('sub', (select p.id from public.profiles p where p.is_active and not exists (select 1 from public.user_roles ur where ur.user_id = p.id and ur.role <> 'student') limit 1), 'role','authenticated','session_id','00000000-0000-4000-8000-000000000abc')::text, true);
set local role authenticated;
create or replace function pg_temp.try(sql text) returns text language plpgsql as $$
declare n int;
begin
  execute sql; get diagnostics n = row_count;
  return 'ALLOWED rows=' || n;
exception when others then return 'blocked: ' || left(sqlerrm, 60);
end $$;
select pg_temp.try('update public.profiles set is_active = false where id = auth.uid()') is_active_change,
       pg_temp.try('update public.profiles set account_status = ''restricted'' where id = auth.uid()') status_change,
       pg_temp.try('update public.profiles set full_name = full_name where id = auth.uid()') own_name_edit,
       (public.touch_session('11111111-1111-4111-8111-111111111111', repeat('a',64), 'x', 'BT', 'ua', true) ->> 'status') foreign_session,
       public.has_permission('users.manage') student_is_admin;
rollback;
