-- Free PE mocks: every Saturday 18:05 UTC = Sunday 00:05 Bhutan, builds the new free 25-question set (idempotent).
-- Undo: select cron.unschedule('soma-free-pe-weekly');
select cron.schedule('soma-free-pe-weekly', '5 18 * * 6', $$select public.free_pe_weekly_mock()$$);
select jobid, jobname, schedule from cron.job where jobname = 'soma-free-pe-weekly';
