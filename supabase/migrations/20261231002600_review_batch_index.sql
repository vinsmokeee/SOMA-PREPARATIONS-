-- Speed (performance audit, 1 Dec 2026): the admin review page and "Publish batch" scanned the ai_review data of every
-- question to find waiting batches (252 ms, growing with the bank). One added index (nothing restructured or removed)
-- makes the batch list ~10 ms and a single batch lookup ~1 ms (measured on the live data).
create index if not exists questions_review_batch_idx on public.questions (status, (ai_review ->> 'batch'), created_at);

-- Same result: on the live data no question has a 'batch' key whose value is null (checked 1 Dec 2026).
create or replace function public.question_batches_waiting()
returns table (batch text, waiting bigint, first_added timestamptz)
language sql
stable
set search_path = ''
as $$
  select q.ai_review ->> 'batch', count(*), min(q.created_at)
  from public.questions q
  where q.status = 'awaiting_review' and q.ai_review ->> 'batch' is not null
  group by 1 order by 3;
$$;
revoke all on function public.question_batches_waiting() from public, anon;
grant execute on function public.question_batches_waiting() to authenticated;
