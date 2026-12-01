select jobname, schedule, left(command,80) cmd, active from cron.job;
