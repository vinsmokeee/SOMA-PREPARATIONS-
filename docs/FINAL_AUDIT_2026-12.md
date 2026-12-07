# Final production-readiness audit (Phase 8, 7 Dec 2026)

Re-check of every item in `docs/PRODUCTION_READINESS_AUDIT_2026-12.md` after phases 1-7.
Labels: **VERIFIED** = I saw it on the live database / live site or in the code, or a test proves it.
**NOT VERIFIED** = could not be checked from here (dashboard I cannot reach, or needs a paid test).
**NEEDS FOUNDER** = only the founder can do it. No secret values appear here.

How it was checked: read-only SQL on the live database (`scripts/me/session-tools/prod/final_audit_db.sql`),
live HTTP checks of the site, code reading, and the full test suite (lint, types, 255 unit tests, 63 database test
files including real parallel checks and a backup -> restore drill, website build, 111 browser tests).
One harmless test row was written on purpose: a fake browser security report (`/phase8-audit-test`) to prove the
error log works end to end; it is deleted automatically after 30 days.

## Summary
- **No critical problem found.** The one critical item left is the founder's: the super-admin account still has
  no two-step login (0 verified factors on the live database).
- Everything that could be fixed in code is fixed and live (phases 1-7), except the items marked below.
- Not verified from here: Supabase Auth dashboard settings, Anthropic rate limits, real load at HTTP level.

## 1. Authentication and authorisation
| Check | Result |
|---|---|
| Row security on every public table | VERIFIED: 83 of 83 tables. 8 have no policy on purpose (server-only: ca_scheduler, summary tables, rate_limit_hits, abuse_events, app_errors, backup_runs). |
| Students have no staff permissions | VERIFIED: 0 rows for students in role_permissions. |
| Anonymous users cannot read questions, answers, orders, payments, profiles | VERIFIED: no anonymous read policy on those tables. |
| Security-definer functions fix their search path | VERIFIED: 177 of 177. |
| Policies use the fast `(select ...)` form | VERIFIED: 0 bare calls (also enforced by test 99_perf_guard). |
| Unverified-device sessions treated as signed out (actions, exports, pay return) | VERIFIED in code (`getActionUser`, phase 1). |
| Access gate redirect safe; access cookie is an HMAC | VERIFIED in code (phase 1). |
| Two-step login on super admin and staff | Built 7 Dec 2026 (Security page; database refuses staff powers without the code once on). **NEEDS FOUNDER** to switch it on: 1 staff account, 0 with two-step login at the time of the audit. |
| Supabase Auth settings (email confirmation, password rules, leaked-password check, auth rate limits, JWT key type) | NOT VERIFIED (dashboard only). Email confirmation is planned for launch with the own email sender. |

## 2. Database and storage security
| Check | Result |
|---|---|
| Payment, worker, alert and backup functions not callable by students/anonymous | VERIFIED: none callable (confirm_payment, fail_payment, record_payment_event, activate_order, record_failed_login, end_session, finalize_expired_attempts, system_alerts_check, log_app_error, record_backup, abuse_cleanup). |
| Storage buckets | VERIFIED: answer-sheets (private, 8 MB), payment-proofs (private, 5 MB), source-documents (private, 25 MB), site-assets (public, staff upload, 2 MB); 10 storage policies. |
| profiles.is_active can only be changed by staff | VERIFIED (trigger, phase 2). |
| Payment QR image type checked from the file's bytes | VERIFIED: fixed in this phase (before, the browser-reported type was trusted; staff-only, low risk). |
| News-feed reader size limit | VERIFIED: fixed in this phase (the 5 MB limit now stops the download; before it was checked after reading). |
| News-feed DNS-rebinding gap (address checked, then looked up again by fetch) | FIXED 7 Dec 2026: news feeds and document imports now connect through `src/lib/net/public-fetch.ts`, which checks the address in the lookup the connection itself uses (unit test incl. a local HTTPS server). |
| Secrets in code | VERIFIED: none (search for key formats; only a fake key in a unit test). npm audit: 0 vulnerabilities. |
| audit_logs size | VERIFIED: 279 MB of 491 MB. A retention rule needs the founder's decision (no deletion without asking). |
| Unindexed foreign keys | VERIFIED: none on tables that grow with students. ai_jobs.requested_by indexed 7 Dec 2026 (migration 20261231004500, applied live; used by the per-student AI limits). The others are on the question bank and news tables (staff-written). |

## 3. Payments
| Check | Result |
|---|---|
| Students cannot mark an order paid; server computes the price | VERIFIED (functions not callable; first audit). |
| Coupon race (create_order, activate_order) | VERIFIED: both take a row lock now (phase 2). coupon_check is read-only (no lock needed). |
| Webhook events only recorded after the signature check | VERIFIED in code (phase 2). |
| Sandbox gateway off on the live site without its own secret | VERIFIED in code (phase 1). |
| CSV exports complete | VERIFIED: fixed in phase 7 (they stopped at 1,000 rows, students at 200). |
| Real gateway (bank) | Not built yet; only the sandbox and manual approval exist. |

## 4. AI reliability and cost
| Check | Result |
|---|---|
| Failed AI evaluations recover without a second charge | VERIFIED by tests: 99_ai_reliability (61 checks: "charged once", "stuck evaluation recovered", "temporary error: queued again", "releasing twice changes nothing", "nothing charged for it") and real parallel checks (10 identical requests -> 1 evaluation; 10 workers claiming one job -> 1 runs it; 10 requests with 1 left -> exactly 1). |
| Live queue | VERIFIED: worker runs every minute; 0 stuck jobs; 0 failures in the last hour; spend today $0. |
| Limits | VERIFIED live: 15 evaluations per student per day, $0.50 per student per day, $0.35 per active ME Premium student per day (minimum $5), 6 at once, 3 tries; a pause switch exists. |
| Anthropic rate-limit tier and low-balance alert | **NEEDS FOUNDER** / NOT VERIFIED (Anthropic console). Auto-reload stays OFF until launch (founder). |
| After the AI library update (#304) | **NEEDS FOUNDER**: one tap on Admin -> Status -> Test AI (under 1 US cent). |

## 5. Account sharing
| Check | Result |
|---|---|
| touch_session cannot be told "verified" by the caller | VERIFIED live: the session id must match the login token and "verified by e-mail" is read from the token. |
| Country value | ACCEPTED by the founder (7 Dec 2026: students are only Bhutanese): a student could only fake their own country, which weakens only their own risk signal; a non-Bhutan login is itself a useful flag. Not changed. |
| Device and session limits, risk flags | VERIFIED live function body (unchanged rules). |

## 6. Abuse and bots
| Check | Result |
|---|---|
| Rate limits on sign-up, login, password reset, contact form, coupons | VERIFIED: built and tested (20 at once with a limit of 5 -> exactly 5 pass). Live mode is LOG (blocks nothing yet); 0 events in 7 days. Switch to enforce after a few clean days. |
| CAPTCHA (Cloudflare Turnstile) | Built, OFF until keys are added: **NEEDS FOUNDER** (free, optional). |
| Statement time limits | VERIFIED: 8 s signed-in, 3 s anonymous. |

## 7. Performance
| Check | Result |
|---|---|
| Health check limits (perf/health.sql) | VERIFIED live: training plan 181 ms (was 1,203), ME practice menu 27 ms (was 412), ME progress 291 ms, slowest app query average 698 ms (limit 800). |
| Autosave retry jitter, exam page in one round | VERIFIED: done in phase 7. |
| Expired exams left open | VERIFIED: 28 on live. Left on purpose: they close safely when opened; a closing job would change streaks. |
| ME home page makes about 14 data calls | CHECKED by the 7 Dec load test: ME home calls stay fast at 500 students (progress 71 ms, practice menu 8 ms on average). Left as it is (changing it adds risk for no gain). |
| Load test (many students at once) | VERIFIED 7 Dec 2026 on a restored copy (database level, same calls as the site): Micro handles about **600 students at once** with 0 errors (500: p95 wait 13 ms); 1,000 queues (17 s). Not measured: Vercel and login service under load. docs/LOAD_TEST_REPORT.md |

## 8. Monitoring
| Check | Result |
|---|---|
| Health page /api/health | VERIFIED live: 200, ok, no problems. |
| Error log and browser security reports | VERIFIED live: a test report reached the log. 0 real errors in 24 h. |
| Alerts to super admins every 15 minutes | VERIFIED: job active; 0 scheduled-job failures in 24 h. |
| Security headers | VERIFIED live: HSTS, X-Frame-Options DENY, nosniff, Referrer-Policy, Permissions-Policy, CSP in report-only mode. Enforce after about a week of clean reports. |
| Outside uptime monitor | **NEEDS FOUNDER** (free UptimeRobot account pointed at /api/health). |

## 9. Backup and recovery
| Check | Result |
|---|---|
| Nightly off-site backup (database + uploaded files, encrypted) | VERIFIED live: first run 7 Dec 05:37 UTC ok, 117 tables, 435,926 rows, 8 files; restore drill inside the run passed. |
| Restore brings back the needed records and files | VERIFIED by the drill (every table and file identical) on every test run. |
| Restore into a real throwaway Supabase project (runbook part D) | VERIFIED 7 Dec 2026: 82 public + 26 auth tables identical, 8 of 8 files. Found and fixed 4 problems that would have broken a real restore (pooler host differs per project; file types refused; pooler ignores start-up options; **table permissions missing in a new project**). Not done: pointing a copy of the website at it. |
| Supabase's own daily backups and point-in-time recovery | NOT VERIFIED (dashboard); point-in-time recovery is a launch item. |
| Backup password kept safe; Soma-Backups repository never deleted | **NEEDS FOUNDER** (on the launch checklist). |

## Founder actions (all on docs/LAUNCH_CHECKLIST.md)
1. Two-step login on the super-admin account (free, now). **Most important.**
2. Admin -> Status -> Test AI once (under 1 US cent).
3. Free uptime monitor on /api/health.
4. Optional: Turnstile keys (free).
5. Decide: load test and real restore drill on a throwaway project (a few US dollars, best done together).
6. Decide later: audit log retention (nothing is deleted without you).
7. At launch: Vercel Pro, domain, email sender + email confirmation ON, point-in-time recovery, compute size, Anthropic limits.

## Left for after launch (low risk)
News-feed DNS-rebinding gap; country value in touch_session; index on ai_jobs.requested_by; fewer data calls on the
ME home page; switch abuse limits and CSP to enforce once the logs are clean.
