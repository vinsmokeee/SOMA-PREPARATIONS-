-- Student data deletion job (founder, 8 Dec 2026). BUILT SWITCHED OFF.
-- Rules: keep everything until ME ends; due date = Admin "ME ends" + 10 days (fallback "ME starts" + 10).
-- Students' own exam dates and the PE date never trigger deletion.
-- KEPT for tax/accounting: orders, payments, refunds, entitlements (subscription history), subscription_events,
--   coupon_redemptions, audit_logs, payment-proof files, and a copy of each student's name, e-mail, phone, district (retained_student_records).
-- DELETED: answers, attempts, marks, exams the student generated, revision queue, daily plans, training data, notifications,
--   achievements, devices, sessions, sign-in history, security flags, messages to support, summaries; profile is anonymised; login is closed.
-- HISTORY COPY (anonymous, no name/e-mail/id): per student counts only (retained_learning_history).
-- Nothing runs on its own: a super admin must (1) switch it on in Admin > Student data deletion, (2) preview, (3) type the confirmation.

insert into public.app_settings (key, value, is_public) values ('retention.config', '{"enabled": false}'::jsonb, false)
on conflict (key) do nothing;

create table public.retention_runs (
  id              uuid primary key default gen_random_uuid(),
  cycle_id        uuid not null references public.exam_cycles (id) on delete restrict,
  run_by          uuid references auth.users (id) on delete set null,
  students_closed int not null default 0,
  created_at      timestamptz not null default now()
);
create index retention_runs_cycle_idx on public.retention_runs (cycle_id);
create index retention_runs_by_idx on public.retention_runs (run_by);

-- Identity + purchase link kept for tax. user_id is a plain uuid (the closed login row stays, so orders keep pointing at it).
create table public.retained_student_records (
  user_id       uuid primary key,
  cycle_id      uuid not null references public.exam_cycles (id) on delete restrict,
  run_id        uuid not null references public.retention_runs (id) on delete restrict,
  email         text,
  full_name     text,
  phone         text,
  dzongkhag     text,
  pathway       text,
  signed_up_at  timestamptz,
  closed_at     timestamptz not null default now()
);
create index retained_student_records_cycle_idx on public.retained_student_records (cycle_id);
create index retained_student_records_run_idx on public.retained_student_records (run_id);

-- Anonymous history for future reference: no id, name, e-mail or phone.
create table public.retained_learning_history (
  id               uuid primary key default gen_random_uuid(),
  cycle_id         uuid not null references public.exam_cycles (id) on delete restrict,
  run_id           uuid not null references public.retention_runs (id) on delete restrict,
  pathway          text,
  signed_up_month  date,
  attempts         int not null default 0,
  questions_answered int not null default 0,
  correct_answers  int not null default 0,
  first_activity   timestamptz,
  last_activity    timestamptz
);
create index retained_learning_history_cycle_idx on public.retained_learning_history (cycle_id);
create index retained_learning_history_run_idx on public.retained_learning_history (run_id);

alter table public.retention_runs enable row level security;
alter table public.retained_student_records enable row level security;
alter table public.retained_learning_history enable row level security;
create policy retention_runs_read on public.retention_runs for select to authenticated using ((select public.is_super_admin()));
create policy retained_records_read on public.retained_student_records for select to authenticated using ((select public.is_super_admin()));
create policy retained_history_read on public.retained_learning_history for select to authenticated using ((select public.is_super_admin()));
revoke all on public.retention_runs, public.retained_student_records, public.retained_learning_history from anon, authenticated;
grant select on public.retention_runs, public.retained_student_records, public.retained_learning_history to authenticated;

-- Due date (Bhutan calendar date): ME end + 10 days, else ME start + 10. NULL when neither is set.
create or replace function public.retention_due_date(_cycle uuid)
returns date language sql stable security definer set search_path = '' as $$
  select coalesce(c.me_end_date, c.me_start_date) + 10 from public.exam_cycles c where c.id = _cycle
$$;
revoke all on function public.retention_due_date(uuid) from public, anon, authenticated;

-- Students of this exam year that are still open: role student only, signed up by the end of the exam, not already closed,
-- and not holding access to a LATER exam year's package.
create or replace function public._retention_candidates(_cycle uuid)
returns table (user_id uuid) language sql stable security definer set search_path = '' as $$
  select p.id
  from public.profiles p
  join public.exam_cycles c on c.id = _cycle
  where not exists (select 1 from public.user_roles r where r.user_id = p.id and r.role <> 'student')
    and not exists (select 1 from public.retained_student_records x where x.user_id = p.id)
    and p.created_at < (coalesce(c.me_end_date, c.me_start_date) + 1)::timestamp at time zone 'Asia/Thimphu'
    and not exists (
      select 1 from public.entitlements e
      join public.packages k on k.id = e.package_id
      join public.exam_cycles c2 on c2.id = k.cycle_id
      where e.user_id = p.id and c2.year > c.year and e.revoked_at is null)
$$;
revoke all on function public._retention_candidates(uuid) from public, anon, authenticated;

-- Preview: nothing changes. One row of numbers for the Admin page.
create or replace function public.admin_retention_preview(_cycle uuid)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare _due date := public.retention_due_date(_cycle); _today date := (now() at time zone 'Asia/Thimphu')::date; _ids uuid[];
begin
  if not (select public.is_super_admin()) then raise exception 'Missing permission' using errcode = '42501'; end if;
  select coalesce(array_agg(user_id), '{}') into _ids from public._retention_candidates(_cycle);
  return jsonb_build_object(
    'enabled', coalesce((public.setting('retention.config') ->> 'enabled')::boolean, false),
    'due_date', _due,
    'is_due', _due is not null and _today >= _due,
    'students_to_close', cardinality(_ids),
    'attempts', (select count(*) from public.exam_attempts a where a.user_id = any (_ids)),
    'answers', (select count(*) from public.attempt_answers w join public.exam_attempts a on a.id = w.attempt_id where a.user_id = any (_ids)),
    'generated_exams', (select count(*) from public.exams x where x.owner_id = any (_ids)),
    'notifications', (select count(*) from public.notifications n where n.user_id = any (_ids)),
    'kept_orders', (select count(*) from public.orders o where o.user_id = any (_ids)),
    'kept_payments', (select count(*) from public.payments pm join public.orders o on o.id = pm.order_id where o.user_id = any (_ids)),
    'kept_subscriptions', (select count(*) from public.entitlements e where e.user_id = any (_ids)),
    'already_closed', (select count(*) from public.retained_student_records where cycle_id = _cycle));
end;
$$;

-- Switch (super admin only). Writing the setting is audited by the existing app_settings trigger.
create or replace function public.admin_retention_set_enabled(_enabled boolean)
returns void language plpgsql security definer set search_path = '' as $$
begin
  if not (select public.is_super_admin()) then raise exception 'Missing permission' using errcode = '42501'; end if;
  if _enabled is null then raise exception 'INVALID_INPUT' using errcode = 'P0001'; end if;
  insert into public.app_settings (key, value, is_public, updated_by)
  values ('retention.config', jsonb_build_object('enabled', _enabled), false, (select auth.uid()))
  on conflict (key) do update set value = excluded.value, updated_by = excluded.updated_by;
end;
$$;

-- The deletion. Needs: switch ON, due date reached, count matches the preview, typed confirmation. Works in batches.
create or replace function public.admin_retention_run(_cycle uuid, _expected int, _confirm text, _limit int default 200)
returns int language plpgsql security definer set search_path = '' as $$
declare
  _due date := public.retention_due_date(_cycle);
  _today date := (now() at time zone 'Asia/Thimphu')::date;
  _run uuid; _u uuid; _n int := 0; _ids uuid[]; _total int;
begin
  if not (select public.is_super_admin()) then raise exception 'Missing permission' using errcode = '42501'; end if;
  if _expected is null or _limit is null or _limit < 1 or _limit > 500 or _confirm is distinct from 'DELETE STUDENT DATA' then
    raise exception 'INVALID_INPUT' using errcode = 'P0001';
  end if;
  if not coalesce((public.setting('retention.config') ->> 'enabled')::boolean, false) then raise exception 'SWITCHED_OFF' using errcode = 'P0001'; end if;
  if _due is null or _today < _due then raise exception 'NOT_DUE' using errcode = 'P0001'; end if;
  select count(*)::int into _total from public._retention_candidates(_cycle);
  if _total <> _expected then raise exception 'COUNT_CHANGED' using errcode = 'P0001'; end if;
  select array_agg(user_id) into _ids from (select user_id from public._retention_candidates(_cycle) limit _limit) s;
  if _ids is null then return 0; end if;
  insert into public.retention_runs (cycle_id, run_by) values (_cycle, (select auth.uid())) returning id into _run;

  foreach _u in array _ids loop
    -- 1. copies we keep (identity for tax; anonymous learning counts)
    insert into public.retained_student_records (user_id, cycle_id, run_id, email, full_name, phone, dzongkhag, pathway, signed_up_at)
    select p.id, _cycle, _run, (select u.email from auth.users u where u.id = p.id), p.full_name, p.phone, p.dzongkhag, p.pathway, p.created_at
    from public.profiles p where p.id = _u;
    insert into public.retained_learning_history (cycle_id, run_id, pathway, signed_up_month, attempts, questions_answered, correct_answers, first_activity, last_activity)
    select _cycle, _run, p.pathway, date_trunc('month', p.created_at)::date,
           (select count(*) from public.exam_attempts a where a.user_id = _u),
           (select count(*) from public.attempt_answers w join public.exam_attempts a on a.id = w.attempt_id where a.user_id = _u and (w.selected_option_id is not null or w.text_answer is not null)),
           (select count(*) from public.attempt_answers w join public.exam_attempts a on a.id = w.attempt_id where a.user_id = _u and w.is_correct),
           (select min(a.started_at) from public.exam_attempts a where a.user_id = _u),
           (select max(a.started_at) from public.exam_attempts a where a.user_id = _u)
    from public.profiles p where p.id = _u;
    -- 2. learning and personal data goes
    delete from public.exam_attempts where user_id = _u;           -- answers and marks go with them
    delete from public.exams where owner_id = _u;                  -- exams the student generated
    delete from public.achievements where user_id = _u;
    delete from public.ai_allowance_uses where user_id = _u;
    delete from public.answer_pages where user_id = _u;
    delete from public.daily_plans where user_id = _u;
    delete from public.evaluation_reports where user_id = _u;
    delete from public.login_events where user_id = _u;
    delete from public.notifications where user_id = _u;
    delete from public.revision_queue where user_id = _u;
    delete from public.security_flags where user_id = _u;
    delete from public.student_summaries where user_id = _u;
    delete from public.summary_user_versions where user_id = _u;
    delete from public.training_enrolments where user_id = _u;
    delete from public.training_stats where user_id = _u;
    delete from public.user_devices where user_id = _u;
    delete from public.user_sessions where user_id = _u;
    delete from public.contact_messages where user_id = _u;
    -- 3. anonymise the profile
    update public.profiles set full_name = 'Closed account', phone = null, dzongkhag = null, target_cycle = null,
      pe_exam_date = null, me_exam_date = null, restricted_reason = null, is_active = false
    where id = _u;
    -- 4. close the login (the row stays because orders point at it)
    update auth.users set email = 'closed-' || _u || '@closed.invalid', raw_user_meta_data = '{}'::jsonb where id = _u;
    if exists (select 1 from information_schema.columns where table_schema = 'auth' and table_name = 'users' and column_name = 'encrypted_password') then
      execute 'update auth.users set encrypted_password = '''', phone = null, banned_until = ''infinity'' where id = $1' using _u;
    end if;
    if to_regclass('auth.identities') is not null then execute 'delete from auth.identities where user_id = $1' using _u; end if;
    if to_regclass('auth.sessions') is not null then execute 'delete from auth.sessions where user_id = $1' using _u; end if;
    _n := _n + 1;
  end loop;
  update public.retention_runs set students_closed = _n where id = _run;
  return _n;
end;
$$;

revoke all on function public.admin_retention_preview(uuid) from public, anon;
revoke all on function public.admin_retention_set_enabled(boolean) from public, anon;
revoke all on function public.admin_retention_run(uuid, int, text, int) from public, anon;
grant execute on function public.admin_retention_preview(uuid) to authenticated;
grant execute on function public.admin_retention_set_enabled(boolean) to authenticated;
grant execute on function public.admin_retention_run(uuid, int, text, int) to authenticated;
