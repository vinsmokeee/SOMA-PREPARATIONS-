-- Phase 4: daily housekeeping of rate-limit hits (keeps the tables tiny). Runs at 03:15 UTC.
select cron.schedule('soma-abuse-cleanup', '15 3 * * *', $$select public.abuse_cleanup()$$);
select jobid, jobname, schedule from cron.job where jobname = 'soma-abuse-cleanup';
