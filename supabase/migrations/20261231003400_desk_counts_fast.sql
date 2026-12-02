-- Editor desk counts were slow (health check 2 Dec 2026: ~800 ms average, up to 3.3 s) because the function ran as the
-- caller, so the row-security rules of questions and question_options were evaluated for every question on the desk.
-- The same count without row security takes ~25 ms. The function now checks ONCE that the caller has the desk
-- (public.my_desks(), the same rule the row-security policies use) and then counts as the owner. It only returns
-- numbers, never question content, and a desk the caller does not have gives all zeros (as before).
create or replace function public.desk_counts(_desk text)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with allowed as (
    select _desk = any(public.my_desks()) ok
  ), base as (
    select q.status, q.flagged,
           case when q.question_type = 'mcq'
                then not exists (select 1 from public.question_options o where o.question_id = q.id and o.is_correct)
                else coalesce(btrim(q.model_answer), '') = '' end needs_answer
    from public.questions q, allowed
    where allowed.ok and q.desks @> array[_desk] and q.status <> 'archived'
  )
  select jsonb_build_object(
    'flagged', count(*) filter (where flagged and status not in ('published', 'rejected')),
    'needs_answers', count(*) filter (where needs_answer and status not in ('published', 'rejected')),
    'review', count(*) filter (where not flagged and not needs_answer and status in ('draft', 'ai_generated', 'awaiting_review', 'revision_requested')),
    'verified', count(*) filter (where status = 'verified'),
    'published', count(*) filter (where status = 'published'),
    'all', count(*))
  from base;
$$;
revoke all on function public.desk_counts(text) from public, anon;
grant execute on function public.desk_counts(text) to authenticated;
