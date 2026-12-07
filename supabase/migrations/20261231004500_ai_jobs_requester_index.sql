-- Final audit follow-up (7 Dec 2026): the per-student AI limits count a student's jobs today
-- (ai_jobs where requested_by = me and created_at >= today), on every evaluation request. Without an index this
-- reads the whole ai_jobs table, which grows with every answer marked. Tiny today (about 800 rows), so building it
-- takes milliseconds; it keeps the check fast as the table grows. Additive, no data change.
create index if not exists ai_jobs_requested_by_idx on public.ai_jobs (requested_by, created_at desc);
