select count(*) filter (where state='active') active, count(*) total, max(now()-backend_start) oldest from pg_stat_activity;
