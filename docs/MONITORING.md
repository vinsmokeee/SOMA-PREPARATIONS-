# Monitoring and alerts (production phase 5, 7 Dec 2026)

Everything here is free and runs inside the existing Supabase database and Vercel site.

## What is watched
| Part | Where | How often |
|---|---|---|
| Server errors (pages, server actions, API routes) | `src/instrumentation.ts` -> `log_app_error` -> table `app_errors` | every error |
| Browser policy (CSP) reports | `report-uri /api/csp-report` -> `app_errors` (source `csp`) | when a browser reports |
| Browser crashes and server crashes, with browser/device type (Sentry, optional) | `src/instrumentation-client.ts`, `src/instrumentation.ts`, `src/app/error.tsx`; rules in `src/lib/monitoring/sentry.ts` | every crash, once switched on |
| Health check | `system_health()`; public at `/api/health` (200 = fine, 503 = problem; codes only) | on request (cached 30 s) |
| Alerts to super admins | pg_cron `soma-monitoring` -> `system_alerts_check()` -> notifications (in-app, e-mail once the mail sender is set) | every 15 min, one alert per problem per Bhutan day |
| Clean-up | errors > 30 days (inside the alert job); pg_cron run log > 7 days (`soma-cron-log-cleanup`, daily 03:25 UTC) | daily |

Admin -> Status shows the health line and "Recent errors" (grouped, last 7 days). Nothing personal is stored:
path without query string, error type and message with e-mails, tokens, keys and long numbers masked.
A flood guard keeps at most 300 error rows per 10 minutes.

Thresholds are in the setting `monitoring.config` (change with SQL; defaults below).

## Problem codes and what to do
| Code | Meaning | What to do |
|---|---|---|
| `ai_paused` | AI marking switched itself off (no credit, key rejected) or an admin paused it | Check the Anthropic account (credit, key), then Admin -> Written-answer evaluation -> Settings -> switch AI on |
| `ai_queue_stuck` | An AI request waited more than 30 min (`queue_stuck_minutes`) without a planned wait | Admin -> Written-answer evaluation; check `ai_worker_not_running`; Test AI on Admin -> Status |
| `ai_failures_high` | 5 or more AI calls failed in the last hour (`ai_failures_per_hour`) | Admin -> Status -> Test AI; check Anthropic status page |
| `server_errors_high` | 20 or more server errors in the last hour (`errors_per_hour`) | Admin -> Status -> Recent errors; Vercel -> Logs for the reference (digest) |
| `database_size_high` | Database above `db_size_warn_mb` (6000 MB; Pro includes 8 GB, more costs extra) | Ask Claude to look at what grew; plan a disk upgrade |
| `scheduled_job_failed` | A pg_cron job failed in the last hour | `select * from cron.job_run_details where status='failed' order by start_time desc limit 5` |
| `ai_worker_not_running` | `soma-ai-worker` has not succeeded for 10 min | Check `cron.job` (job active?) and the Supabase project status |
| `news_job_not_running` | `soma-current-affairs` has not succeeded for 4 hours | Same as above |
| `database_unreachable` | Only from `/api/health`: the site could not reach the database | Supabase dashboard: project paused or down? Vercel env keys? |

## Free uptime monitor (founder, 5 minutes, $0) - DONE 7 Dec 2026: UptimeRobot free account, test e-mail received (address confirmed by screenshot: https://soma-preparations.vercel.app/api/health, email alerts on, no delay)
Any free uptime service that checks a web address every 5 minutes and e-mails when it fails (for example
UptimeRobot's free plan). Monitor type HTTP(s), address `https://soma-preparations.vercel.app/api/health`,
interval 5 minutes, alert by e-mail. It e-mails when the site is down (no answer) AND when the health check
finds a problem (503). The site's private preview code does not block `/api/health`.

## Security updates
`.github/dependabot.yml`: weekly npm updates (grouped, max 3 PRs, no major versions) and monthly GitHub Actions
updates. Nothing merges by itself; Claude checks each PR with the tests first (Vercel build limit: batch them).
GitHub Actions in `checks.yml` are pinned to exact commits.

## CSP
Still report-only. After about a week of reports with nothing legitimate in "Recent errors" (source: Browser
policy), set `CSP_ENFORCE=1` in Vercel and redeploy (undo: remove it).

## Sentry (browser crash reports) - built 13 Dec 2026, ON in production from the follow-up change
Server errors were already recorded in `app_errors`; Sentry adds what only the browser sees (a page that crashes on a student's phone).
- **Switch on:** create a free Sentry account and a Next.js project (choose the EU data region), copy the project's DSN (an address like `https://<key>@o123.ingest.de.sentry.io/456`), then in Vercel -> Settings -> Environment Variables add `NEXT_PUBLIC_SENTRY_DSN` (Production) and redeploy. The DSN is not a secret (it is public in any website that uses Sentry); never share the Sentry login or auth tokens.
- **Switch off:** delete that variable and redeploy. With no DSN nothing is loaded or sent (the Sentry code is a separate lazy file that is only fetched when a DSN exists).
- **Privacy:** no user, cookie, header, IP, form data, query string, breadcrumb, replay, tracing, source line or variable is sent; messages are masked with the same `scrub` as `app_errors`. Test: `tests/unit/sentry.test.ts`, `sentry-sdk.test.ts` (real SDK, fake network). The privacy page has an "Error reports" section. In the Sentry project also turn ON Settings -> Security & Privacy -> "Prevent Storing of IP Addresses" (the code does not send one, but Sentry can note the connecting address unless this is on).
- **Content-Security-Policy:** `connect-src` allows the Sentry host taken from the DSN (`sentryIngestOrigin`).
- **Not done (optional later):** readable stack traces need source-map upload (`withSentryConfig` + a Sentry auth token in Vercel); `src/app/global-error.tsx` (root-layout crashes) does not exist, so those are not reported. Free plan: about 5,000 errors a month, one user (check sentry.io/pricing).

**Update 13 Dec 2026 (founder could not find Vercel Environment Variables on the phone):** the project's DSN is now kept in `src/lib/monitoring/sentry.ts` (`MERIT_GUIDE_SENTRY_DSN`; a DSN is public by design) and used for PRODUCTION builds only (`VERCEL_ENV=production`, resolved in `next.config.ts` by `resolveSentryDsn`). Previews, local builds and tests send nothing. Override: set `NEXT_PUBLIC_SENTRY_DSN` in Vercel; set it to `off` to switch Sentry off. Admin -> Status has a "Send test error" button (one error from the browser, one from the server) to prove the connection; they appear in Sentry -> Issues within a minute. Sentry project: org `merit-guide`, EU region, project `merit-guide`. Still to do in Sentry: Settings -> Security & Privacy -> "Prevent Storing of IP Addresses".
