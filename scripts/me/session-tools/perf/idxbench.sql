begin;
create temp table t_res (step text, ms numeric, info text) on commit drop;
create index questions_review_batch_idx on public.questions (status, (ai_review ->> 'batch'), created_at);
analyze public.questions;
do $$
declare t0 timestamptz; n bigint;
begin
  t0 := clock_timestamp(); select count(*) into n from (select q.ai_review ->> 'batch', count(*), min(q.created_at) from public.questions q where q.status = 'awaiting_review' and q.ai_review ? 'batch' group by 1) x; insert into t_res values ('batches_waiting (as is) with index', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); select count(*) into n from (select q.ai_review ->> 'batch', count(*), min(q.created_at) from public.questions q where q.status = 'awaiting_review' and q.ai_review ->> 'batch' is not null group by 1) x; insert into t_res values ('batches_waiting (->> not null) with index', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); select count(*) into n from public.questions q where q.status = 'awaiting_review' and q.ai_review ->> 'batch' = (select ai_review->>'batch' from public.questions where status='awaiting_review' and ai_review ? 'batch' limit 1); insert into t_res values ('one batch lookup with index', extract(epoch from clock_timestamp()-t0)*1000, n::text);
end $$;
select step, round(ms,1) ms, info from t_res;
rollback;
