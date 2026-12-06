-- Production phase 3: the AI queue scheduler (run once on the live database AFTER the website with
-- /api/cron/ai-worker is deployed). Every minute: put stuck AI work back in the queue (in the database, no
-- web call), and call the worker only when something is waiting (so idle minutes cost nothing).
-- Uses the same bearer token as the current-affairs job (public.ca_scheduler, readable only by the server).
-- Undo: select cron.unschedule('soma-ai-worker');
select cron.schedule('soma-ai-worker', '* * * * *', $job$
  select public.ai_recover_stale();
  select net.http_post(
    url := 'https://soma-preparations.vercel.app/api/cron/ai-worker',
    headers := jsonb_build_object(
      'Authorization', 'Bearer ' || (select token from public.ca_scheduler where id = 1),
      'Content-Type', 'application/json'),
    body := '{}'::jsonb,
    timeout_milliseconds := 300000)
  where public.ai_work_pending();
$job$);
select jobid, jobname, schedule from cron.job order by jobid;
