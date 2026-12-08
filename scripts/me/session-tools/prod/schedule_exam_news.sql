-- Exam-date news watch: runs once a day at 09:30 Bhutan time (03:30 UTC). Undo: select cron.unschedule('soma-exam-news');
select cron.schedule('soma-exam-news', '30 3 * * *', $$select public.exam_dates_news_check()$$);
select jobid, jobname, schedule from cron.job where jobname = 'soma-exam-news';
