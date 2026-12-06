# Merit Guide: production readiness audit (6 Dec 2026)

Read-only. No file, schema, policy, setting or data was changed. No secret values appear here.
Labels: VERIFIED = I read the live database or the code and saw it. POTENTIAL = follows from the code, not proven in practice. CANNOT VERIFY = needs a dashboard I cannot reach (my Supabase token only runs database queries).

## What is solid (VERIFIED)
- All 79 public tables have row-level security on. Four (ca_scheduler, student_summaries, summary_user_versions, summary_versions) have no policy, so only the server key can read them: intended.
- Students hold no staff permission at all (role_permissions has rows only for staff roles).
- Anonymous visitors can read only public reference data (subjects, papers, packages, published exams, free resources, public settings). The questions and answer options are staff-only.
- Own-data tables (profiles, attempts, answers, orders, payments, entitlements, sessions, devices, notifications) are limited to the owner or a staff permission. 0 policies use the slow bare function call form.
- All 148 security-definer functions fix their search_path. Payment-confirming functions (confirm_payment, fail_payment, record_payment_event, activate_order, coupon_check, record_failed_login, end_session) are NOT callable by students or anonymous users.
- Functions that take an answer or attempt id check the caller (answer_accepts_pages, ensure_written_answer, owns_answer, add_answer_page, get_attempt_paper).
- Storage: answer-sheets, payment-proofs and source-documents are private; the first folder in a path must be the user's id; only site-assets is public (staff upload only, 2 MB, image types).
- Profile changes: account status and entry choices are protected by database triggers.
- No secrets found in the code or in the last 50 commits (searched for key formats). The Supabase secret key is only used in server-only code. Only the Supabase URL, public key, site URL and support email reach the browser.
- No HTML injection sinks (no dangerouslySetInnerHTML). npm audit: 0 critical, 0 high, 1 moderate (fast-xml-parser).
- Payments: students cannot mark an order paid; the webhook checks a signature with a safe compare and re-verifies with the provider; manual payments go through staff approval; price is computed on the server.
- Database health: cache hit 99.96%; 8 s statement limit for signed-in users, 3 s for anonymous; pg_cron current-affairs job ran 112 times in 14 days with no failure.

## A. Critical vulnerabilities
None verified. The nearest to critical:
1. The only super-admin account has no two-step login (mfa_factors: 0 verified; VERIFIED). One stolen password gives full control of data, payments and roles.

## B. Must fix before launch
| # | Item | Status |
|---|---|---|
| 1 | Two-step login for the super admin and every staff account. Optionally enforce it in the app for staff. | VERIFIED gap |
| 2 | AI runs inside a Vercel function (after()) with a 300 s limit and a 5-minute SDK timeout plus 2 retries. If Vercel stops it, an evaluation stays "in progress" and a transcription stays "reading" forever (begin_transcription has no stale check). | VERIFIED in code |
| 3 | AI double-spend races: begin_transcription and request_answer_evaluation use no row or advisory lock, so parallel clicks can double-charge or exceed the allowance. | VERIFIED (live function bodies) |
| 4 | No global or daily AI spend cap for students (only the current-affairs job has one). Opus 5.5 is used for handwriting reading. Worst case per read is about $0.5; the 30 reads/day student cap is the only brake. | VERIFIED |
| 5 | No queue for AI, no handling for credit-exhausted or provider-down beyond "try again". 200 students pressing evaluate in one minute means 200 parallel calls. Anthropic rate limits unknown. | VERIFIED design; limits CANNOT VERIFY |
| 6 | No app-level rate limiting or CAPTCHA: signup, login, forgot-password, contact form (anonymous insert), coupon guessing. Failed logins are logged, not locked out. | VERIFIED |
| 7 | No security headers (CSP, HSTS on the custom domain, X-Frame-Options, nosniff, Referrer-Policy, Permissions-Policy). | VERIFIED |
| 8 | Device-check bypass: touch_session lets the caller say the device is verified, country and device key (VERIFIED, directly callable). assertPermission, the CSV export and the pay-return route ignore "device verification pending". If touch_session errors, the app treats the session as OK (fail-open). | VERIFIED |
| 9 | Coupon race: create_order has no row lock on the coupon; per-user limit counts only used coupons; activate_order does not recheck. | VERIFIED |
| 10 | Unauthenticated webhook calls can pre-register payment events before the signature check (matters when a real gateway is added; only the sandbox exists today). | VERIFIED |
| 11 | No error tracking, no uptime alert, no log drain. Only the weekly health check exists. | VERIFIED |
| 12 | Backups: daily Pro backups are expected, but not verifiable by me, never test-restored, 7-day window only, and (to confirm) storage files such as answer sheets and payment proofs are not part of database backups. No second copy exists. | CANNOT VERIFY / not done |
| 13 | Supabase auth settings I cannot read: email confirmation (it was OFF), password rules, leaked-password check, CAPTCHA, auth rate limits, built-in email limit (about 2/hour), JWT signing key type (asymmetric keys let getClaims verify locally; a legacy key means a network call per request). | CANNOT VERIFY |
| 14 | Own email sender and domain, Vercel Pro on launch day. | already on checklist |
| 15 | Load test at HTTP level (the 1 Dec test only covered database calls), on a copy, never production. | not done |

## C. Can wait until after launch
- safeNext in the access gate accepts "/\evil.com" (open redirect after the code is entered); reuse safeRedirectPath.
- Access cookie is an unsalted SHA-256 of the code, compared with ===; use an HMAC with a server secret and a lockout.
- Sign-up says "this email already has an account" when confirmation is off (account enumeration); use one message.
- Manual payment: entered amount not compared with the order total; flag it for the reviewer.
- Feed fetch: DNS-rebinding gap; byte cap applied after download.
- QR upload trusts the client MIME type; check the file's first bytes.
- Update fast-xml-parser (moderate).
- Sandbox payment provider is "configured" in production when the secret key exists (only usable by payments.verify staff); disable it when VERCEL_ENV=production and use its own secret.
- Admin question page reads every question's status row (38k, no limit); use a grouped count. Commerce CSV exports are unbounded.
- Autosave retries have no jitter.
- Answer-sheet size checks trust the client-reported size (bucket cap 8 MB).
- profiles.is_active can be changed by the student on their own row (only blocks themselves; nothing in the admin screens sets it).
- audit_logs is 280 MB of 489 MB (185k rows, mostly from question loads); plan a retention rule.
- The pg_cron job is created by a hand-run script, not by a migration (not reproducible on a new project).
- Dependabot / pinned GitHub Action versions; no CODEOWNERS or branch protection check (CANNOT VERIFY).
- Home page makes about 14-16 data calls; my_training is about 0.7 s average (limit 0.6 s in health.sql).

## D. Subscriptions and infrastructure (prices are the ones listed publicly when I last saw them; confirm before buying)
| Item | When | Approx. cost |
|---|---|---|
| Supabase Pro (have) | now | $25/month |
| Supabase compute upgrade | by student load, see table below | Small ~$15, Medium ~$60, Large ~$110, XL ~$210 per month in total (Pro credit covers Micro) |
| Vercel Pro | launch day | ~$20/month per member |
| Email sender (SMTP) + domain | before launch | domain ~$10-15/year; sender free to ~$20/month |
| Error tracking (for example Sentry free tier) | before launch | $0 to start |
| Uptime alert (free tier) | before launch | $0 |
| Supabase point-in-time recovery add-on | after first real payments | paid add-on, price to check |
| Second private copy of data | before launch | $0 (second GitHub repo) |
| Anthropic prepaid credit | ongoing | usage; keep the AI funds page current |
| CAPTCHA (Cloudflare Turnstile) | before launch | $0 |
| Vercel Firewall rate limit / Upstash | at launch if needed | $0-20/month |

## Capacity guide (ESTIMATES, to be proven by the load test; registered is not simultaneous)
Rule of thumb: normal days 5-10% of registered users online together; the evening before or the day of a big mock exam 20-30%. The 1 Dec test found about 300 simultaneous on the small machine and 500 as the break point.
| Registered | Likely peak together | Suggested set-up |
|---|---|---|
| 1,000 | 50-300 | Supabase Pro, Small or Medium compute; Vercel Pro; AI queue + daily cap |
| 3,000 | 150-900 | Medium to Large compute; queue tuned; point-in-time recovery; load-tested |
| 5,000 | 250-1,500 | Large to XL compute, consider a read replica later; caching of heavy pages; Anthropic rate tier checked; paid error tracking |
Unexpected costs: Anthropic usage (largest swing), compute is billed hourly, Vercel function time for AI work, Supabase egress and disk growth over the plan limits, email sending volume, PITR add-on, domain renewals.

## E. Step-by-step plan
1. This week (founder, $0): two-step login on every staff account including super admin; password manager; recovery codes; second owner; (docs/RECOVERY_PLAN.md).
2. Confirm in dashboards (founder sends screenshots, no keys): Supabase Auth settings, Database backups, JWT Keys, Billing; Vercel project settings; Anthropic limits tier.
3. Fix pack 1, security (one PR): headers (CSP report-only first), safeNext, device-verification gaps (assertPermission/exports/pay return, touch_session server-side flags), coupon locking, webhook ordering, access cookie HMAC.
4. Fix pack 2, AI (one PR + migration): atomic claim and locks, stale reset, daily spend cap setting, cheaper model for transcription (decision needed; accuracy first), then queue worker with retry/backoff and credit-exhausted alert.
5. Abuse protection: Turnstile on signup/contact, rate limits, login lockout.
6. Monitoring: error tracking, uptime alert, weekly export to a second place, restore drill into a throwaway project.
7. March-April: domain, SMTP, confirm-email ON, then HTTP-level load test on a copy at 250/500/1000/2000 simulated users; choose compute size from results.
8. Launch day: Vercel Pro, remove test accounts, final test run, recheck this list.
9. After launch: weekly health + AI balance + billing review; the "C" list; retention for audit_logs; PITR once payments flow.
