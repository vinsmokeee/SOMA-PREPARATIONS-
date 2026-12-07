-- Production readiness phase 6 (7 Dec 2026): backup record and the backup_missing alert.
begin;
select tests.create_user('bk-stu@test.bt', 'Bk Student') as s \gset
select tests.create_user('bk-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');

set local role authenticated; select tests.login(:'s');
select tests.assert_fails($$select public.record_backup(true, 1, 1, 1, 1)$$, 'students cannot record backups');
select tests.assert_fails($$select count(*) from public.backup_runs$$, 'students cannot read backups');
select tests.assert_fails($$select public.backup_status()$$, 'students cannot read backup status');
reset role;

-- No backup ever: no alarm (backups not set up yet).
set local role service_role;
select tests.assert(not (public.system_health() -> 'problems' ? 'backup_missing'), 'no alarm before the first backup');
-- A good backup: fine.
select public.record_backup(true, 85, 991, 2, 472739, 'run 1');
select tests.assert(not (public.system_health() -> 'problems' ? 'backup_missing'), 'fresh backup: fine');
reset role;
-- Last good backup 2 days ago, newer one failed: alarm and alert.
update public.backup_runs set finished_at = now() - interval '2 days';
set local role service_role;
select public.record_backup(false, 0, 0, 0, 0, 'run 2');
select tests.assert(public.system_health() -> 'problems' ? 'backup_missing', 'old backup: alarm');
select public.system_alerts_check();
reset role;
select tests.assert(exists (select 1 from public.notifications where user_id = :'b' and dedupe_key like 'alert-backup_missing-%'), 'super admin alerted');

set local role authenticated; select tests.login(:'b');
select tests.assert(not (public.backup_status() ->> 'ok')::boolean and public.backup_status() ? 'last_ok_at', 'staff see the last run and last good backup');
reset role;
rollback;
