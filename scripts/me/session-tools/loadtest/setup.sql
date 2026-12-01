-- Load test harness (founder, 1 Dec 2026). Everything lives in schema "loadtest" and touches only test accounts
-- whose e-mail ends in @loadtest.invalid (no password: they cannot sign in). Remove with cleanup.sql.
create schema if not exists loadtest;

create table if not exists loadtest.accounts (n int primary key, uid uuid not null unique);
create table if not exists loadtest.calls (
  run text, worker int, page text, call text, started timestamptz, ms numeric, lag_ms numeric, ok boolean, err text);
create table if not exists loadtest.samples (run text, at timestamptz, active int, total int, waiting_lock int, cron_running int);
create table if not exists loadtest.attempts (uid uuid primary key, attempt uuid);

-- Test accounts: Technical category, MBBS, confirmed; PE + ME Premium (pe-me-premium).
create or replace procedure loadtest.make_accounts(_n int)
language plpgsql as $$
declare i int; u uuid; tech uuid; mbbs uuid; pkg uuid;
begin
  select id into tech from public.exam_categories where code = 'technical';
  select id into mbbs from public.specialisations where name = 'MBBS / Medicine';
  select id into pkg from public.packages where slug = 'pe-me-premium';
  for i in 1.._n loop
    continue when exists (select 1 from loadtest.accounts where n = i);
    u := gen_random_uuid();
    -- full Supabase auth.users on the live project; the local test database has a smaller stub, so use the columns present
    execute (
      select format('insert into auth.users (%s) select %s from (select %L::uuid as id) v',
                    string_agg(quote_ident(c.col), ', '), string_agg(c.val, ', '), u)
      from (values ('instance_id', $v$'00000000-0000-0000-0000-000000000000'::uuid$v$), ('id', 'v.id'),
                   ('aud', $v$'authenticated'$v$), ('role', $v$'authenticated'$v$),
                   ('email', format('%L', format('student%s@loadtest.invalid', lpad(i::text, 4, '0')))),
                   ('encrypted_password', $v$''$v$), ('email_confirmed_at', 'now()'),
                   ('raw_app_meta_data', $v$'{"provider":"email","providers":["email"]}'::jsonb$v$),
                   ('raw_user_meta_data', format('%L::jsonb', jsonb_build_object('full_name', format('Load Test %s', i)))),
                   ('created_at', 'now()'), ('updated_at', 'now()')) c(col, val)
      where exists (select 1 from information_schema.columns ic
                    where ic.table_schema = 'auth' and ic.table_name = 'users' and ic.column_name = c.col));
    update public.profiles set entry_category_id = tech, specialisation_id = mbbs, entry_confirmed_at = now(), pathway = 'both'
    where id = u;
    insert into public.entitlements (user_id, package_id, source, note) values (u, pkg, 'complimentary', 'load test account');
    insert into loadtest.accounts values (i, u);
  end loop;
end $$;

-- One "page view": the same database calls the server makes for that page, each in its own transaction (as PostgREST
-- runs each request), as the test account. Returns nothing; every call is timed into loadtest.calls.
create or replace procedure loadtest.call(_run text, _w int, _page text, _uid uuid, _label text, _sql text, _lag numeric)
language plpgsql as $$
declare t0 timestamptz := clock_timestamp(); e text;
begin
  begin
    perform set_config('request.jwt.claims', json_build_object('sub', _uid, 'role', 'authenticated', 'session_id', _uid)::text, true);
    perform set_config('request.jwt.claim.sub', _uid::text, true);  -- older auth.uid() reads this one
    perform set_config('role', 'authenticated', true);
    execute _sql;
    perform set_config('role', 'postgres', true);
  exception when others then
    e := sqlerrm;
    perform set_config('role', 'postgres', true);
  end;
  insert into loadtest.calls values (_run, _w, _page, _label, t0, extract(epoch from clock_timestamp() - t0) * 1000, _lag, e is null, e);
  commit;
end $$;

create or replace procedure loadtest.page(_run text, _w int, _page text, _uid uuid, _lag numeric)
language plpgsql as $$
declare p3 uuid; att uuid; eq uuid; opt uuid;
begin
  select id into p3 from public.exam_papers where code = 'me-technical-3';
  -- every signed-in page: proxy session check, requireUser, dashboard layout
  call loadtest.call(_run, _w, _page, _uid, 'touch_session', format($q$select public.touch_session(%L::uuid, 'lt-device', 'Load test', 'BT', 'loadtest', false)$q$, _uid), _lag);
  call loadtest.call(_run, _w, _page, _uid, 'require_user', format($q$select (select count(*) from public.profiles where id = %1$L) + (select count(*) from public.user_roles where user_id = %1$L) + (select count(*) from (select public.my_permissions()) z)$q$, _uid), 0);
  call loadtest.call(_run, _w, _page, _uid, 'layout', format($q$select (select pathway from public.profiles where id = %L), (select count(*) from public.notifications where read_at is null)$q$, _uid), 0);
  if _page in ('dashboard', 'me_home', 'pe_home', 'open_paper', 'subject_select') then
    call loadtest.call(_run, _w, _page, _uid, 'exam_state', format($q$select (select count(*) from public.profiles p left join public.exam_categories c on c.id = p.entry_category_id left join public.specialisations s on s.id = p.specialisation_id where p.id = %1$L),
      (select count(*) from public.entitlements e join public.packages k on k.id = e.package_id where e.revoked_at is null and e.status = 'active'),
      (select count(*) from (select a.id from public.exam_attempts a join public.exams x on x.id = a.exam_id where a.user_id = %1$L order by a.started_at desc limit 20) z)$q$, _uid), 0);
  end if;
  if _page = 'dashboard' then
    call loadtest.call(_run, _w, _page, _uid, 'packages', 'select count(*) from public.packages', 0);
  elsif _page in ('me_home', 'pe_home') then
    call loadtest.call(_run, _w, _page, _uid, 'my_performance', 'select public.my_performance(null)', 0);
    call loadtest.call(_run, _w, _page, _uid, 'practice_options', format('select public.practice_options(%L)', case _page when 'me_home' then 'ME' else 'PE' end), 0);
    call loadtest.call(_run, _w, _page, _uid, 'my_training', 'select public.my_training()', 0);
    call loadtest.call(_run, _w, _page, _uid, 'my_paused_exams', 'select public.my_paused_exams()', 0);
    if _page = 'me_home' then
      call loadtest.call(_run, _w, _page, _uid, 'my_evaluation_allowance', 'select public.my_evaluation_allowance()', 0);
      call loadtest.call(_run, _w, _page, _uid, 'my_me_progress', 'select public.my_me_progress()', 0);
    end if;
  elsif _page = 'open_paper' then
    call loadtest.call(_run, _w, _page, _uid, 'my_me_progress_paper', format('select public.my_me_progress(%L::uuid)', p3), 0);
  elsif _page = 'subject_select' then
    call loadtest.call(_run, _w, _page, _uid, 'subject_lists', 'select (select count(*) from public.exam_categories), (select count(*) from public.specialisations), (select count(*) from public.subject_groups)', 0);
  elsif _page = 'training' then
    call loadtest.call(_run, _w, _page, _uid, 'my_training', 'select public.my_training()', 0);
  elsif _page = 'start_mock' then
    -- create_mock_test starts the attempt; remember it so the answer/submit pages use it
    call loadtest.call(_run, _w, _page, _uid, 'create_mock_test', format($q$insert into loadtest.attempts values (%1$L, public.create_mock_test('PE')) on conflict (uid) do update set attempt = excluded.attempt$q$, _uid), 0);
    select attempt into att from loadtest.attempts where uid = _uid;
    if att is not null then
      call loadtest.call(_run, _w, _page, _uid, 'get_attempt_paper', format('select public.get_attempt_paper(%L::uuid)', att), 0);
    end if;
  elsif _page in ('answer', 'submit') then
    select a.attempt into att from loadtest.attempts a join public.exam_attempts x on x.id = a.attempt and x.status = 'in_progress' where a.uid = _uid;
    if att is null then return; end if;
    if _page = 'answer' then
      select eq2.id, o.id into eq, opt from public.exam_attempts x join public.exam_questions eq2 on eq2.exam_id = x.exam_id
        join public.question_options o on o.question_id = eq2.question_id
        where x.id = att order by random() limit 1;
      call loadtest.call(_run, _w, _page, _uid, 'save_answer', format('select public.save_answer(%L::uuid, %L::uuid, %L::uuid, false, null, false, 20, null)', att, eq, opt), 0);
    else
      call loadtest.call(_run, _w, _page, _uid, 'submit_attempt', format('select public.submit_attempt(%L::uuid)', att), 0);
    end if;
  end if;
end $$;

-- A worker paces page views to reach _rate page views per second shared by _workers workers ("open loop": if the
-- database falls behind, the lag is recorded). Stops after _secs, or early when calls fail or run very slow.
create or replace procedure loadtest.worker(_run text, _w int, _workers int, _rate numeric, _secs int)
language plpgsql as $$
declare
  t_end timestamptz := clock_timestamp() + make_interval(secs => _secs);
  gap interval := make_interval(secs => _workers / _rate);
  nxt timestamptz := clock_timestamp() + make_interval(secs => random() * (_workers / _rate));
  pages text[] := array['dashboard','dashboard','me_home','me_home','pe_home','open_paper','open_paper','open_paper',
                        'subject_select','training','training','start_mock','answer','answer','answer','answer','answer','answer','submit'];
  n_acc int; k int; uid uuid; lag numeric;
begin
  select count(*) into n_acc from loadtest.accounts;
  while clock_timestamp() < t_end loop
    if clock_timestamp() < nxt then perform pg_sleep(extract(epoch from nxt - clock_timestamp())); end if;
    lag := greatest(0, extract(epoch from clock_timestamp() - nxt) * 1000);
    nxt := nxt + gap;
    k := 1 + floor(random() * n_acc)::int;  -- once: random() inside WHERE would be re-drawn for every row
    select a.uid into uid from loadtest.accounts a where a.n = k;
    call loadtest.page(_run, _w, pages[1 + floor(random() * array_length(pages, 1))::int], uid, lag);
    -- safety stop: >20% errors or median call >5 s over the last 200 calls of this run
    if (select count(*) from loadtest.calls where run = _run) >= 200 and exists (
        select 1 from (select ok, ms from loadtest.calls where run = _run order by started desc limit 200) z
        having avg(case when ok then 0 else 1 end) > 0.2 or percentile_cont(0.5) within group (order by ms) > 5000) then
      insert into loadtest.calls values (_run, _w, 'STOP', 'safety stop', clock_timestamp(), 0, 0, false, 'safety stop');
      commit;
      return;
    end if;
  end loop;
end $$;

create or replace procedure loadtest.sampler(_run text, _secs int)
language plpgsql as $$
declare t_end timestamptz := clock_timestamp() + make_interval(secs => _secs);
begin
  while clock_timestamp() < t_end loop
    insert into loadtest.samples select _run, clock_timestamp(),
      count(*) filter (where state = 'active'), count(*), count(*) filter (where wait_event_type = 'Lock'),
      count(*) filter (where application_name = 'pg_cron')
    from pg_stat_activity;
    commit;
    perform pg_sleep(1);
  end loop;
end $$;

-- the start_mock page records its attempt here while running as the test account
grant usage on schema loadtest to authenticated;
grant select, insert, update on loadtest.attempts to authenticated;

-- Start one load level: _workers database workers (pg_cron jobs, each its own connection, like the API's connection
-- pool) pacing _rate page views per second in total for _secs seconds, plus a 1-second sampler.
create or replace procedure loadtest.worker_job(_job text, _run text, _w int, _workers int, _rate numeric, _secs int)
language plpgsql as $$
begin
  perform cron.unschedule(_job);  -- run once
  commit;
  call loadtest.worker(_run, _w, _workers, _rate, _secs);
end $$;

create or replace procedure loadtest.sampler_job(_job text, _run text, _secs int)
language plpgsql as $$
begin
  perform cron.unschedule(_job);
  commit;
  call loadtest.sampler(_run, _secs);
end $$;

create or replace function loadtest.launch(_run text, _workers int, _rate numeric, _secs int)
returns int language plpgsql as $$
declare i int;
begin
  for i in 1.._workers loop
    perform cron.schedule(format('lt_%s_%s', _run, i), '1 seconds',
      format('call loadtest.worker_job(%L, %L, %s, %s, %s, %s)', format('lt_%s_%s', _run, i), _run, i, _workers, _rate, _secs));
  end loop;
  perform cron.schedule(format('lt_%s_s', _run), '1 seconds',
    format('call loadtest.sampler_job(%L, %L, %s)', format('lt_%s_s', _run), _run, _secs + 5));
  return _workers;
end $$;
