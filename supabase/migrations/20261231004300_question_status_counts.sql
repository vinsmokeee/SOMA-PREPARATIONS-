-- Production readiness phase 7 (7 Dec 2026): the admin question bank page fetched the status of EVERY question to
-- count them in the browser server (42k rows; the API also cuts a reply at 1,000 rows, so the numbers could be wrong).
-- This returns one row per status instead. It runs as the caller (security invoker), so the existing row rules
-- decide which questions are counted, exactly as before (editors with a desk count only their desk's questions).
create or replace function public.question_status_counts()
returns table (status text, n bigint)
language sql
stable
security invoker
set search_path = ''
as $$
  select q.status::text, count(*) from public.questions q group by q.status;
$$;
revoke all on function public.question_status_counts() from public, anon;
grant execute on function public.question_status_counts() to authenticated;
