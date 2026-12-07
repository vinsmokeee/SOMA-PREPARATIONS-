-- Phase 5: alerts every 15 minutes (notifies super admins once per problem per Bhutan day) and a daily clean-up
-- of pg_cron's own run log (the AI worker adds about 1,440 rows a day). Undo: cron.unschedule both names.
select cron.schedule('soma-monitoring', '*/15 * * * *', $$select public.system_alerts_check()$$);
select cron.schedule('soma-cron-log-cleanup', '25 3 * * *', $$select public.monitoring_cron_cleanup()$$);
select jobid, jobname, schedule from cron.job where jobname in ('soma-monitoring', 'soma-cron-log-cleanup');
