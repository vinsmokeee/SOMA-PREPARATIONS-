-- Every 5 minutes: packages that are "coming soon" with an opening time that has passed become "available".
select cron.schedule('soma-open-packages', '*/5 * * * *', 'select public.open_packages_on_date()');
