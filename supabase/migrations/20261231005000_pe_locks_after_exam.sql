-- PE locks after the PE exam (founder, 8 Dec 2026): once the PE date the founder set for the package's exam year
-- (exam_cycles.pe_date, Admin > Exam structure) has passed, PE Premium access ends for everyone, even if the
-- subscription still has days left, because the ME replaces it. The account, results and history stay.
-- The PE day itself stays open (Bhutan date). With no PE date set nothing is locked. ME access is not touched, so a
-- PE + ME package keeps its ME part. Staff access (exams.manage) is separate and unchanged.
-- Every PE/ME check in the app goes through this one function; the student summary cache re-checks it on each call.
-- Undo: re-run the definition from 20261122000100_commerce.sql (without the exam_cycles join).
create or replace function public.has_stage_access(_stage public.exam_stage)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.entitlements e
    join public.packages p on p.id = e.package_id
    left join public.exam_cycles c on c.id = p.cycle_id
    where e.user_id = (select auth.uid())
      and e.revoked_at is null
      and e.status = 'active'
      and e.starts_at <= now()
      and (e.ends_at is null or e.ends_at > now())
      and ((_stage = 'PE' and p.includes_pe and (c.pe_date is null or c.pe_date >= (now() at time zone 'Asia/Thimphu')::date))
        or (_stage = 'ME' and p.includes_me))
  ) and not exists (select 1 from public.profiles pr where pr.id = (select auth.uid()) and pr.account_status = 'restricted');
$$;

-- For notices only: true when the student has a PE package that the exam date has closed.
create or replace function public.pe_is_over()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.entitlements e
    join public.packages p on p.id = e.package_id
    join public.exam_cycles c on c.id = p.cycle_id
    where e.user_id = (select auth.uid()) and e.revoked_at is null and e.status = 'active' and p.includes_pe
      and c.pe_date is not null and c.pe_date < (now() at time zone 'Asia/Thimphu')::date
  );
$$;
revoke all on function public.pe_is_over() from public, anon;
grant execute on function public.pe_is_over() to authenticated;
