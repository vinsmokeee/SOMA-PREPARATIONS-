# Backup and restore runbook (production phase 6, 7 Dec 2026)

Two layers of backup:
1. **Supabase Pro daily backups** (7 days, inside Supabase, database only, NOT uploaded files). First choice for
   "something went wrong in the last few days": Supabase dashboard > Database > Backups > Restore. It replaces the
   whole live database with that day's copy, so anything newer is lost: ask Claude first.
2. **Off-site nightly backup** (this runbook): whole database (all public tables, logins in `auth`, file records)
   AND every uploaded file, encrypted with the founder's backup password, kept as releases in a PRIVATE GitHub
   repository (last 14 nights). Every night it is restored into an empty database and every table and file is
   compared with the original before it is kept. Protects against losing the Supabase project or account.

Scripts: `scripts/backup/` (backup.sh, verify.sh = restore drill, restore.sh = real restore, backup-workflow.yml).
`npm run test:db` runs a backup + restore drill on every check, so a change that breaks restores is caught.

## A. One-time set-up (founder, about 10 minutes, $0)
1. GitHub: New repository, name `soma-backups`, **Private**, no template. (Private repositories get 2,000 free
   Action minutes a month; a backup takes about 5.)
2. Tell Claude the repository exists; Claude adds `.github/workflows/backup.yml` (from `scripts/backup/backup-workflow.yml`).
3. In that repository: Settings > Secrets and variables > Actions > New repository secret, four times:
   - `SUPABASE_DB_URL`: Supabase > the project > Connect > "Session pooler" connection string, with the database
     password filled in (if the password is unknown: Project Settings > Database > Reset database password; the
     website does not use this password, so resetting it is safe).
   - `SUPABASE_URL`: `https://ihmyqurrogrodtodxfef.supabase.co`
   - `SUPABASE_SECRET_KEY`: Supabase > Project Settings > API Keys > secret key (same one as in Vercel).
   - `BACKUP_PASSPHRASE`: a new long password made by the iPhone password manager, saved there as
     "Soma backup password". **Without it no backup can be opened. Claude never sees it.**
4. Actions tab > Nightly backup > Run workflow. Green tick = first backup done; Admin > Status shows it.

## B. Ongoing
- Admin > Status shows the last good backup. If none for 36 hours, super admins get an alert and
  `/api/health` reports `backup_missing`; GitHub also e-mails the owner when a run fails.
- Size: one encrypted file per night (about a fifth of the database). GitHub allows 2 GB per file.

## C. Full restore after a disaster (Claude does this with the founder)
1. Create a NEW Supabase project (same region), Pro plan. Note its URL, secret key and database password.
2. Download the newest release file (`soma-backup-....tar.gz.gpg`) from `soma-backups` > Releases.
3. Run (Claude, in a session with the file and the new project's details; the founder types the backup password):
   `BACKUP_PASSPHRASE=... TARGET_SUPABASE_URL=... TARGET_SUPABASE_SECRET_KEY=... bash scripts/backup/restore.sh FILE "SESSION_POOLER_URL"`
   Or, without a Claude session: add the three `DRILL_*` secrets in `Soma-Backups` for the new project and run the
   Action "Restore into test project" (its log is saved to the branch `loadtest-results`).
   It refuses any database that already has users (so it can never overwrite the live site), applies the
   migrations, uploads the files, loads every row and logins, copies file ownership and compares every table.
4. Supabase settings of the new project (dashboard): Authentication > URL configuration (site URL and redirect
   URLs as in the old project), e-mail sender (SMTP), e-mail templates, CAPTCHA if used.
5. Scheduled jobs: re-create them with `scripts/me/session-tools/prod/schedule_ai_worker.sql`,
   `schedule_abuse_cleanup.sql`, `schedule_monitoring.sql` and the current-affairs job (see docs/HANDOVER.md);
   the list in the backup (`cron-jobs.tsv`) shows what existed.
6. Vercel > Settings > Environment Variables: `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`,
   `SUPABASE_SECRET_KEY` of the new project; Redeploy.
7. Check: log in as the founder and as a test student; open a past exam result and an uploaded answer sheet;
   Admin > Status all green; `/api/health` says ok.
Students keep their accounts and passwords (logins are restored), their answers, marks and history.

## D. Restore drill with the founder (before launch, a few dollars at most)
Do part C into a throw-away project, check step 7, then delete the throw-away project. Proves the whole path,
including Supabase's own auth and storage, end to end. Claude records the result in docs/HANDOVER.md.

## Tested (7 Dec 2026, local)
- Backup of a test database with users and two files (one 300 KB) -> restore drill: 81 public tables, logins
  and file records, both files identical. Wrong password: refused. One row removed: caught. One file changed
  by one bit: caught. restore.sh into an empty database: every table identical; into a database with users: refused.
- Live (7 Dec 2026, first run): 117 tables, 435,926 rows, 8 files, 58 MB encrypted; restore drill passed in GitHub Actions. Repository: `vinsmokeee/Soma-Backups` (private).
- **Part D, real Supabase project (7 Dec 2026, throw-away project `soma-loadtest`, Micro, Tokyo):** run by the
  GitHub Action "Restore into test project" in `Soma-Backups` (secrets `DRILL_DB_URL` = session pooler URI,
  `DRILL_SUPABASE_URL`, `DRILL_SUPABASE_SECRET_KEY`; logs with secrets removed go to the branch `loadtest-results`).
  Result: migrations applied, **8 of 8 files uploaded, 82 public tables and 26 auth tables identical** to the backup
  (row counts and checksums). Not done: step 7 (pointing a copy of the website at it and logging in) - the data
  and logins are proven identical, the website itself was not switched.
  Three problems found and fixed on the way (all would have broken a real restore):
  1. The session pooler host of a new project can differ from the live one (`aws-0-...` vs `aws-1-...`): copy it
     from the new project's Connect > Session pooler, never from the old project. The Action now tries aws-0/1/2.
  2. File upload sent every file as a generic type and the image-only buckets refused it (HTTP 400). Fixed in
     `storage_files.py` (real type from the name or the bytes; upsert so a re-run works; the reason is shown).
  3. Supabase's pooler ignores start-up options, so `session_replication_role=replica` via PGOPTIONS did nothing
     and foreign keys refused the rows. Fixed in `restore.sh` (set inside the session; public rows and logins load
     in one transaction, so a failure leaves nothing half-loaded).
  4. **A new Supabase project does not give the API roles (anon, authenticated) the table permissions the live
     project got from its default privileges**, so the restored site answered "permission denied for table
     profiles" (found by the load test on the copy). Fixed: `backup.sh` now saves `grants.sql`
     (`scripts/backup/grants.sql`) and `restore.sh` re-applies it (checked locally: identical permissions). A backup
     made before this fix has no `grants.sql`: restore.sh then stops and asks for `GRANTS_FILE` (run
     `scripts/backup/grants.sql` on the live project, or use `drill-grants.sql` in `Soma-Backups` from 7 Dec 2026).
  Scheduled jobs are NOT re-created by the restore (on purpose): a restored copy never calls the live website.
