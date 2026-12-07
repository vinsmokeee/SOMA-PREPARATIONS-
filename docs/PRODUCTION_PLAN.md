# Merit Guide: production-readiness implementation plan (6 Dec 2026)

Source: docs/PRODUCTION_READINESS_AUDIT_2026-12.md. Founder's rules for this work (6 Dec 2026): no rebuild, no feature removed
or broken, no change to the question bank, exam structure, student progress or records unless needed, same UI,
small independently testable phases, tests and a pass/fail report after each phase, nothing called secure unless
verified, list every manual action, prove AI failures recover without double charges, prove backups restore
database records AND uploaded files, final audit at the end.

## How every phase is done
1. Branch `claude/wizardly-albattani-a9o7v1`; one commit set per phase; one PR per phase (or two small phases
   together) so each can be merged and rolled back alone; no more than about two merges a day (Vercel build limit).
2. Database changes are additive (`create or replace function`, new tables/columns with defaults, new indexes).
   Before replacing a live function, its current definition is saved in `scripts/me/session-tools/prod/undo/`.
   No existing row is rewritten except where a phase says so.
3. Tests before every push: lint, typecheck, unit (vitest), database tests (`npm run test:db`, local PostgreSQL),
   website build, and the e2e suite where pages change. New tests are added for every fix.
4. Live database changes are applied only after tests pass, outside busy hours, then the Vercel status of the
   merge is watched.
5. Report after each phase: what changed, tests passed/failed, what is verified vs not, manual actions.

## Phase 0. Baseline (no changes)
Run the full test suite on the current main to record what already passes or fails, so later failures are not blamed
on the wrong phase.

## Phase 1. Security fixes in app code (no database change)
- Security headers on every page: HSTS, X-Frame-Options/frame-ancestors, X-Content-Type-Options, Referrer-Policy,
  Permissions-Policy, and Content-Security-Policy in REPORT-ONLY mode first (cannot break a page); switched to
  enforcing only after the reports show no blocked resource.
- Access-gate redirect: reuse the safe redirect check (fixes the `/\evil.com` open redirect).
- Device verification honoured everywhere: server actions (`assertPermission`), the commerce CSV export and the
  payment return route refuse a session that still has to confirm its device (pages already do).
- Sign-up: one generic message instead of "this email already has an account".
- Sandbox payment provider switched off in production; its own secret instead of reusing the Supabase key.
- Access-code cookie: HMAC with a server secret, timing-safe compare. Effect: testers enter the access code once more.
- Update `fast-xml-parser` (moderate advisory).
Risk: headers are the only part that could affect pages; report-only CSP avoids that.

## Phase 2. Database hardening (live function replacements)
- `touch_session`: ignores the caller's "verified" flag and session id; reads both from the signed login token
  (`auth.jwt()`), so a student cannot switch off the account-sharing checks by calling it directly.
- Coupons: lock the coupon row while an order is created, count reserved + used redemptions, re-check at activation.
- Payment webhook: verify the signature before storing an event; cap stored size.
- Manual payment: flag "amount entered is less than the order total" for the reviewer (no blocking).
- `profiles.is_active` can only be changed by staff.
- Device-check failure: still never locks students out, but staff sessions fail closed and repeated failures are logged.
Risk: functions used on every page (`touch_session`) are replaced live. Mitigation: database tests for each rule,
undo file, applied at a quiet hour, site checked right after.

## Phase 3. AI reliability and cost protection
- No double charge: atomic "claim" of each answer and a per-student lock around the allowance check, so double
  clicks or parallel tabs charge once and return the existing job.
- Recovery: a job stuck "reading" or "in progress" for more than 10 minutes is released and retried; a job that
  finally fails is refunded (allowance given back) and the student sees "try again later".
- Limits: SDK timeout below the Vercel limit, one retry; global cap on how many AI calls run at once.
- Money: a daily AI spending cap for students (amount chosen by the founder, stored in settings, changeable in
  admin) plus a per-student daily cap; when reached, requests wait in the queue instead of failing.
- Queue: the current instant start stays (same speed for students). A worker run every minute by the database
  scheduler picks up anything waiting, stuck or over the concurrency limit, with backoff and a maximum of attempts.
- Provider problems: "credit exhausted" and "provider down" are recognised; the queue pauses and the founder is
  alerted (admin banner + weekly check; e-mail once the sender exists).
- Proof (requirement 9): database tests that simulate a crash mid-job, a provider error, credit exhausted, and 10
  parallel requests with 1 evaluation left, each asserting exactly one charge and correct recovery; unit tests for
  error classification with a fake Anthropic client. No real AI money is spent on tests.
- Not changed: the model choice (accuracy first). Using a cheaper model for handwriting reading is a founder decision.

## Phase 4. Abuse and bot protection
- Rate limits stored in the database (no new paid service): sign-up, sign-in, password reset, contact form,
  coupon checks, order creation, AI requests, per IP and per account. Starts in "log only" mode for a few days,
  then enforcing, so real students are not blocked by a wrong limit.
- Login lockout using the failed-login records already kept (short, growing waits; never a permanent lock).
- Cloudflare Turnstile (free CAPTCHA) on sign-up, password reset and contact. Built switched off until the founder
  creates the keys; also enabled in Supabase Auth's own CAPTCHA setting.
- Housekeeping job removes old rate-limit rows.

## Phase 5. Monitoring and alerts
- Server errors recorded through Next.js `instrumentation.ts` `onRequestError` into an `app_errors` table, with an
  admin page and counts in the weekly health check ($0, no third party). Sentry is optional later.
- `/api/health` endpoint (database reachable, AI queue age, last cron runs) for a free uptime monitor.
- Alerts: AI credit low/exhausted, AI failures spike, cron job failed, database size, backup missing.
- Dependabot for security updates; GitHub Actions pinned.

## Phase 6. Backup and disaster recovery
- Encrypted weekly (then daily) backup of the whole database (including logins, so students keep their accounts)
  AND the storage files (answer sheets, payment proofs, site assets), kept in a second private place, last 8-12
  copies. Encrypted with a key only the founder holds (password manager); runs as a scheduled GitHub Action.
- Restore drill (requirement 10): restore the latest copy into a local PostgreSQL here and compare row counts and
  checksums table by table, and restore the storage files and compare file checksums; then one full drill into a
  throwaway Supabase project with the founder before launch, opening the site against it.
- Written restore runbook (step by step, pasteable into a new Claude session).
- Point-in-time recovery add-on recommended once real payments start (founder purchase).

## Phase 7. Performance and capacity
- Admin question counts and CSV exports paged (no unbounded reads); autosave retry jitter; stale exams closed by a
  job; `my_training` made cheaper; fewer sequential calls on the exam page.
- HTTP-level load test with k6 on a copy (never production): login burst, home page, practice, mock start, autosave
  during a 90-minute exam, submit stampede at the deadline, AI burst with a fake AI. Pass/fail thresholds as in the
  audit. Result decides the compute size for launch.

## Phase 8. Final production-readiness audit
Re-run every check of the first audit plus the new tests, covering: authentication and authorisation, database and
storage security, payments, AI reliability and cost, account sharing, abuse and bots, performance, monitoring,
backup and recovery. Each item marked verified / not verified / needs founder.

## Manual actions for the founder (nothing here can be done by Claude)
| # | Action | Needed for | Cost |
|---|---|---|---|
| 1 | Two-step login on the super-admin account and every staff account | now | $0 |
| 2 | Screenshots (no keys) of Supabase: Auth settings (email, password, rate limits, CAPTCHA), JWT Keys, Database Backups, Billing/Add-ons | Phases 2, 4, 6 | $0 |
| 3 | Decide the daily AI cap for students (suggestion: start at $10/day, raise when needed) and per-student daily cap | Phase 3 | - |
| 4 | Add new secrets in Vercel (access-cookie secret, sandbox secret, Turnstile secret) - Claude gives exact names | Phases 1, 4 | $0 |
| 5 | Free Cloudflare account and a Turnstile site; paste the site key and secret in Vercel and Supabase | Phase 4 | $0 |
| 6 | Free uptime monitor account pointed at /api/health | Phase 5 | $0 |
| 7 | Create a second private GitHub repo for backups; add the database connection string and backup key as GitHub Actions secrets; keep the decryption key in the password manager | Phase 6 | $0 |
| 8 | Allow a throwaway Supabase project for the restore drill and load test (a few hours) | Phases 6, 7 | a few dollars |
| 9 | Anthropic console: check the rate-limit tier; consider a low-balance alert | Phase 3 | $0 |
| 10 | At launch: Vercel Pro, domain + e-mail sender, PITR add-on, compute size from the load test | launch | see audit D |

## Progress
| Phase | Status | Tests | Notes |
|---|---|---|---|
| 0 Baseline | done 6 Dec 2026 | lint, types, 216 unit, 50 DB files, build: all pass | |
| 1 App security | done 6 Dec 2026, merged (#295), live headers verified | lint, types, 222 unit, 50 DB files, build, 109 e2e (also 109 with CSP enforcing): all pass; npm audit 0 | CSP report-only on live; sign-up message kept until confirm-email is on |
| 2 Database hardening | done 6 Dec 2026, applied live, merged (#296) | lint, types, 223 unit, 51 DB files (new 99_db_hardening fails without the fix), build, 109 e2e: all pass; live check as a student-only account (rolled back) passed | manual-payment amount warning already existed |
| 3 AI reliability and cost | done 6 Dec 2026, applied live; PR pending merge; scheduler to start after merge | lint, types, 228 unit, 52 DB files + 5 real parallel checks (old function failed the 1-left check), build, 111 e2e: all pass; live check as a student-only account (rolled back) passed | founder's limits: 15/student/day, $0.35 per active ME Premium student/day (min $5); found a check constraint that blocked "in progress" |
| 4 Abuse and bot protection | done 6 Dec 2026, applied live in LOG mode (blocks nothing yet); merged (#298) | lint, types, unit, 59 DB files + parallel limiter check (20 at once, exactly 5 pass), build, 111 e2e: all pass; live check as a student-only account (rolled back) passed | per-student AI limit $0.50/day added; Turnstile built but off until founder adds keys |
| 5 Monitoring and alerts | done 7 Dec 2026, applied live, alert job every 15 min; merged (#299) | lint, types, 247 unit, 60 DB files + parallel checks, build, 111 e2e: all pass; live check as a student-only account (rolled back) passed; live health ok | found pg_cron run log growing without clean-up (fixed); founder: free uptime monitor |
| 6 Backup and disaster recovery | done 7 Dec 2026, merged (#303); nightly off-site backup LIVE (first run: 117 tables, 435,926 rows, 8 files, drill passed); real-project drill (part D) before launch | lint, types, 247 unit, 62 DB files incl. backup+restore drill, build, 111 e2e: all pass; local drill: 81 public tables + logins + files identical, tamper/wrong-password/live-target all refused | Supabase backups exclude uploaded files: found and covered |
| 7 Performance and capacity | free parts done 7 Dec 2026 (live DB functions applied; merged #304): practice pool one pass (same questions for all 13 live accounts, checked), admin status counts grouped, CSV exports read every page (they stopped at 1,000 rows, students at 200), autosave retry jitter, exam page 3 sequential reads -> 1 round. NOT done on purpose: a job that closes expired exams (it would count the student as active that day and change streaks; they close safely when opened). Load test DONE 7 Dec 2026 on a restored throw-away copy: Micro ~600 students at once (was ~300), 0 errors up to 500 | lint, types, 250 unit, 63 DB files incl. drill, build, 111 e2e: all pass. Live: training plan 1,203 -> 181 ms, ME practice menu 412 -> 27 ms, subject check 1,337 -> 615 ms | CSV exports were silently cut (verified in code) |
| 8 Final audit | done 7 Dec 2026: report `docs/FINAL_AUDIT_2026-12.md` (verified / not verified / needs founder per area). No critical problem left except two-step login on the super admin (founder). Fixed during the audit: QR image type checked from the bytes, news-feed size limit stops the download | lint, types, 255 unit, build, 111 e2e: all pass; live read-only audit script `scripts/me/session-tools/prod/final_audit_db.sql` | load test and real-project restore drill wait for the founder (a few US dollars) |
