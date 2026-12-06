-- Admin: weekly AI usage (for working out the AI cost and which examinations use it) and "online now".
-- Founder, 6 Dec 2026: "weekly AI spend ... for all the students individually ... which examinations take more funds".
-- Cost is worked out in the app from the token counts (src/lib/ai/prices.ts), so a price change needs no migration.

create index if not exists user_sessions_last_seen_idx on public.user_sessions (last_seen_at);
create index if not exists ai_jobs_created_idx on public.ai_jobs (created_at desc);

create or replace function public.admin_ai_spend(_weeks int default 8)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  _from timestamptz;
  _w int := least(greatest(coalesce(_weeks, 8), 1), 26);
  _out jsonb;
begin
  if not (public.has_permission('ai.run') or public.has_permission('reports.view')) then
    raise exception 'Missing permission ai.run or reports.view' using errcode = '42501';
  end if;
  -- Weeks start on Monday, Bhutan time (UTC+6).
  _from := (date_trunc('week', (now() at time zone 'Asia/Thimphu') - ((_w - 1) * interval '1 week'))) at time zone 'Asia/Thimphu';

  with jobs as (
    select j.id, j.kind::text as kind, coalesce(j.model, 'unknown') as model, j.requested_by,
           (date_trunc('week', j.created_at at time zone 'Asia/Thimphu'))::date as week,
           coalesce(j.input_tokens, 0) as tin, coalesce(j.output_tokens, 0) as tout,
           case when j.input ->> 'answer_id' ~ '^[0-9a-f-]{36}$' then (j.input ->> 'answer_id')::uuid end as answer_id,
           case when j.input ->> 'evaluation_id' ~ '^[0-9a-f-]{36}$' then (j.input ->> 'evaluation_id')::uuid end as evaluation_id
    from public.ai_jobs j
    where j.created_at >= _from
  ),
  student_jobs as (
    select j.*, coalesce(j.answer_id, ev.answer_id) as aid
    from jobs j left join public.evaluations ev on ev.id = j.evaluation_id
    where j.kind in ('answer_feedback', 'answer_transcription')
  ),
  linked as (
    select sj.*, x.title as exam_title, p.title as paper_title
    from student_jobs sj
    left join public.attempt_answers aa on aa.id = sj.aid
    left join public.exam_attempts at on at.id = aa.attempt_id
    left join public.exams x on x.id = at.exam_id
    left join public.exam_papers p on p.id = x.paper_id
  )
  select jsonb_build_object(
    'from', _from,
    'weeks', coalesce((select jsonb_agg(r order by r.week desc, r.kind, r.model) from (
        select week, kind, model, count(*) as jobs, sum(tin) as tin, sum(tout) as tout from jobs group by 1, 2, 3) r), '[]'::jsonb),
    'students', coalesce((select jsonb_agg(r order by r.week desc, r.tout desc) from (
        select s.requested_by as user_id, coalesce(pr.full_name, 'Unnamed') as name, s.week, s.model,
               count(*) as jobs, sum(s.tin) as tin, sum(s.tout) as tout
        from student_jobs s left join public.profiles pr on pr.id = s.requested_by
        group by 1, 2, 3, 4 order by s.week desc, sum(s.tout) desc limit 1500) r), '[]'::jsonb),
    'exams', coalesce((select jsonb_agg(r order by r.tout desc) from (
        select coalesce(l.exam_title, 'Not linked to an examination') as exam, coalesce(l.paper_title, '') as paper, l.model,
               count(*) as jobs, sum(l.tin) as tin, sum(l.tout) as tout
        from linked l group by 1, 2, 3 order by sum(l.tout) desc limit 300) r), '[]'::jsonb)
  ) into _out;
  return _out;
end;
$$;
revoke all on function public.admin_ai_spend(int) from public, anon;
grant execute on function public.admin_ai_spend(int) to authenticated, service_role;

-- Students active recently. touch_session refreshes last_seen_at at most every 5 minutes, so 15 minutes = "online now".
create or replace function public.admin_online_now()
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.has_permission('admin.access') then
    raise exception 'Missing permission admin.access' using errcode = '42501';
  end if;
  return jsonb_build_object(
    'online_15m', (select count(distinct s.user_id) from public.user_sessions s
                   where s.last_seen_at > now() - interval '15 minutes' and s.revoked_at is null
                     and exists (select 1 from public.user_roles r where r.user_id = s.user_id and r.role = 'student')),
    'today', (select count(distinct s.user_id) from public.user_sessions s
              where s.last_seen_at > now() - interval '24 hours'
                and exists (select 1 from public.user_roles r where r.user_id = s.user_id and r.role = 'student')),
    'week', (select count(distinct s.user_id) from public.user_sessions s
             where s.last_seen_at > now() - interval '7 days'
               and exists (select 1 from public.user_roles r where r.user_id = s.user_id and r.role = 'student'))
  );
end;
$$;
revoke all on function public.admin_online_now() from public, anon;
grant execute on function public.admin_online_now() to authenticated, service_role;
