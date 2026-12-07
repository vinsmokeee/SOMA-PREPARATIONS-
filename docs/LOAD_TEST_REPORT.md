# Merit Guide load test and capacity report

## Re-test on a copy (7 Dec 2026) - current result

Run on a **throw-away Supabase project** (`soma-loadtest`, Micro: 2 shared cores, 1 GB, Tokyo, PostgreSQL 17),
restored from the nightly backup (13 accounts, 41,980 questions, 116,102 options, 462 MB), never on the live site.
Same harness and page mix as 1 Dec (section 1), 200 test accounts, 10 database workers, 2 minutes per level, run by
the GitHub Action "Load test on test project" in `Soma-Backups` (copy: `scripts/backup/load-test-workflow.yml`).
Raw numbers: `scripts/me/session-tools/loadtest/results/2026-12-07/`.

| Students at once | Page views/s needed | Achieved | Errors | p95 call | Avg / p95 wait for a worker |
|---|---|---|---|---|---|
| 100 | 6.7 | 6.7 | 0 | 34 ms | 2 ms / 3 ms |
| 250 | 16.7 | 16.7 | 0 | 15 ms | 1 ms / 2 ms |
| **500** | 33.3 | **33.3** | 0 | 19 ms | **22 ms / 13 ms** |
| 1,000 | 66.7 | **42.2 (limit)** | 1* | 65 ms | **16.8 s / 40.7 s** |

\* "ATTEMPT_CLOSED": a test student submitted an exam that had just been closed; correct behaviour, not a fault.

**Result: Micro now handles about 600 students active at the same moment** (limit about 42 page views per second,
one page every 15 s per student). On 1 Dec it was about 300 (20.5/s): the phase 7 speed work (practice pool in one
pass, cached summaries) doubled the capacity. 1,000 at once needs a bigger compute size (about Large/XL, then re-test).

Limits of this test (honest): database level only (the same calls the server makes, as the student, through the
security rules), not Vercel or Supabase Auth logins; the copy had no other traffic and no scheduled jobs (the live
site's every-minute AI worker and 15-minute alerts are small). Results are for the current amount of content; re-run
after big content loads or a compute change (the Action takes about 11 minutes, the copy costs about 1.4 US cents/hour).

The same copy proved the full restore (docs/RESTORE_RUNBOOK.md, part D).

---

# Earlier test (1 Dec 2026)

All numbers were measured on the live Supabase database on 1 Dec 2026, after the speed fixes in
`docs/PERFORMANCE_AUDIT.md`. Raw results are in `scripts/me/session-tools/loadtest/results/` and the harness is in
`scripts/me/session-tools/loadtest/`.

## Result in one paragraph

The current database (Supabase **Micro**: 2 shared CPU cores, 1 GB memory) handles about **20 student page views
per second**. That is roughly **300 students active at the same time**, assuming each opens a page every 15
seconds (busy exam-season use).

| Students | Result |
|---|---|
| 100 | Fast; pages wait 13 ms on average for a free worker |
| 250 | Fine; 95% of pages wait under 0.2 s |
| 500 | **Breaking point**: pages queue 8–23 s, though there are no errors |
| 5,000 | Needs about 16 times this capacity, which means a much larger compute size (section 5) |

The limit is the database's processor. Memory is tight too: adding more parallel connections made things much worse,
not better. The website (Vercel) and the network are not the limit.

## 1. How the test was run (safely)

- **Test accounts only:** 200 accounts named `student0001…0200@loadtest.invalid`. They had no password, so nobody
  could sign in to them. Each had Technical / MBBS, a confirmed subject and PE + ME Premium.
- **Real activity:** each simulated page view runs exactly the database calls the server makes for that page, as
  the test student, through the same security rules. Each call is its own transaction, as on the real site.

  | Page | Calls |
  |---|---|
  | Every page | session check (`touch_session`), sign-in check, layout |
  | Dashboard | exam state, packages |
  | ME home / PE home | performance, practice menu, training plan, paused exams, (ME) marking allowance, (ME) progress |
  | Opening a past paper | progress for that paper |
  | Subject selection | category, subject and group lists |
  | Training | training plan |
  | Mock test | `create_mock_test` + `get_attempt_paper` |
  | Answering | `save_answer` |
  | Submitting | `submit_attempt` |

  Mix: 2 dashboard, 2 ME home, 1 PE home, 3 open paper, 1 subject selection, 2 training, 1 start mock, 6 answers
  and 1 submit per 19 page views.
- **Workers:** load came from 10 database workers (the database's own scheduler, `pg_cron`), the same as the API's
  connection pool. They paced page views to a target rate. If the database fell behind, the waiting time ("queue")
  was recorded, the same as students waiting for a page.
- **Safety:** each level stopped by itself if more than 20% of calls failed or the median call took over 5 s.
- **Before / after check:**

  | | Accounts | Questions | Options | Attempts | Answers | Exams | Entitlements | Evaluations |
  |---|---|---|---|---|---|---|---|---|
  | Before | 13 | 16,908 | 49,790 | 96 | 843 | 99 | 5 | 17 |
  | After | 13 | 16,908 | 49,790 | 96 | 843 | 99 | 5 | 17 |

  The checksums of all questions and all attempts were also identical. All 200 test accounts, their mocks, answers,
  sessions and summaries were deleted, and the harness was removed. The audit log keeps its records of the test
  accounts (the audit trail is never deleted).

## 2. Results

Assumption: one page view every 15 s per active student.

| Students | Page views/s needed | Achieved | Errors | Median / p95 call | Avg / p95 wait for a worker | Connections (active / total) |
|---|---|---|---|---|---|---|
| 100 | 6.7 | 6.3 | 0 | – / 165 ms | 13 ms / 3 ms | 12 / 24 |
| 250 | 16.7 | **16.7** | 0 | – / 182 ms | 32 ms / 203 ms | 12 / 25 |
| 500 | 33.3 | **20.5** (limit) | 0 | – / 593 ms | **10.9 s / 22.7 s** | 12 / 25 |
| 500, 20 workers | 33.3 | **2.1** (collapse) | 0 | – / 9.6 s | 10.7 s / 38.7 s | 22 / 35 |
| 500, with summaries (final) | 33.3 | 20.5 | 0 | – / 313 ms | **2.7 s / 8.3 s** | 13 / 25 |

**1,000 and 5,000 were not run.** At 500 the database was already at its limit and pages queued without end.
Running more would only have made the live site unusable for longer, without new information: the limit (about 20.5
page views per second) is already measured. At 1,000 students pages would wait well over 30 s; at 5,000 the site
would stop responding.

**Breaking point:** between **250 and 500** simultaneous active students, about **300**.

### Where the database time goes (100–250 students, before summaries)

| Call | Share of database time | Average |
|---|---|---|
| Training plan (`my_training`) | 29% | 158 ms |
| ME progress, all papers | 21% | 323 ms |
| Opening one paper | 16% | 169 ms |
| Practice menu | 15% | 146 ms |
| Start mock | 5% | 161 ms |
| Everything else (sign-in, session, answers, submit, layout) | ~14% | 1–80 ms |

Saving an answer takes about 10 ms (median) and submitting about 100 ms, so taking a mock is cheap. The expensive
parts are the home pages and progress pages.

## 3. Precomputed student summaries (built, verified, live)

Migrations `20261231002800_student_summaries.sql` and `20261231002900_student_summaries_precise_bumps.sql`.

**What:** ME progress (all papers and per paper) and the practice menu are kept ready per student and reused until
something that affects them changes.

**Why they cannot be stale:** each summary is stored with three stamps and is reused only if all three still match;
otherwise it is computed fresh.

1. **The student's own version.** Triggers bump it on a submitted attempt, a change of attempt status or score, a
   new or changed mark, a change of subject or pathway, or any change to their packages.
2. **The content version.** It is bumped on any change to questions, papers, paper patterns, subjects, topics,
   specialisations or subject groups.
3. **A key worked out fresh on every request.** It is the student's category, subject and Paper II group, plus PE
   and ME access. This also covers a package expiring by date.

Answers saved inside a running mock do not reset summaries, because progress and the practice menu only count
submitted work.

**Checks:**
- **New database test (`99_student_summaries.sql`):** cached equals fresh after answering, marking, publishing a
  question, switching subject and back, and getting premium. Another student never sees this one's summary.
- **Live data:** cached equals fresh for all 33 accounts (13 real + 20 test), 0 differences. Cached calls take about
  **4 ms**, against **261 ms** computed fresh.

**Benefit measured under load:** where the cache was reused, opening a paper took **12 ms (median) instead of
500 ms**. Waiting at 500 students fell from 10.9 s to 2.7 s on average. The test spreads visits over 200 accounts,
so most visits were first visits, and only 50–65% of calls reused a summary. Real students reopen the same pages
within a session, so reuse will be higher.

**Not cached: the training plan.** It changes with the date, the streak and the daily plan, so caching it would risk
wrong information. It is now the largest single cost (about 28%) and is the next thing to make cheaper.

The cache can be switched off at any time with `scripts/me/session-tools/perf/undo_student_summaries.sql`. That
removes no student data.

## 4. Not measured, and why

- **Login (Supabase Auth):** testing it needs the site's public key, which is not stored in this workspace. Signing
  in is a light, separate service, and the session check made on every page was included above (`touch_session`,
  about 1–4 ms).
- **CPU and memory percentages:** these are not available through the API that was used. CPU saturation is shown
  instead by throughput stopping at 20.5/s while every call slowed down about 3 times. Memory pressure is shown by the
  collapse at 20 connections.
- **Vercel:** the website's server functions scale on their own. Pages are rendered in Tokyo next to the database.

## 5. Recommended compute size (no change made)

Supabase compute sizes and prices on 1 Dec 2026. Sources disagree on some CPU counts, so check the current table
before buying ([Compute and Disk](https://supabase.com/docs/guides/platform/compute-and-disk),
[Pricing](https://supabase.com/pricing)). Up to Medium the CPUs are shared; from Large up they are dedicated.

| Size | Memory | CPU | Price/month (approx.) | Estimated active students* |
|---|---|---|---|---|
| Micro (now) | 1 GB | 2 shared | ~$10 | **~600 (measured 7 Dec; ~300 on 1 Dec)** |
| Large | 4 GB | 2 dedicated | ~$110 | ~400–600 |
| XL | 8 GB | 2–4 dedicated† | ~$210 | ~600–1,200 |
| 2XL | 16 GB | 4–8 dedicated† | ~$410 | ~1,200–2,400 |
| 4XL | 32 GB | 8–16 dedicated† | ~$960 | ~2,400–4,800 |
| 8XL | 64 GB | 16–32 dedicated† | ~$1,870 | ~4,800+ |

\* Estimates scale the measured Micro result by dedicated CPUs. They assume one page every 15 s per student; at one
page every 30 s, double them.
† Supabase pages give different CPU counts for these sizes (as vCPUs or as ARM cores). The range covers both; a re-test on the chosen size gives the real figure.

**Recommendation:**

1. **Now (private preview, 13 accounts):** stay on Micro. It is enough.
2. **Before public launch:** move to **Large** or **XL**. Medium is not worth it, because its CPU is still shared.
   Then run this same test again on the new size (the harness takes minutes) to confirm the real numbers.
3. **For 5,000 students at the same time (exam season):** **4XL to 8XL**, depending on the real CPU count. With the next code step below, and a re-test, 4XL is likely enough.
   Compute is billed by the hour and can be raised for the busy weeks and lowered afterwards.
4. **Next code step (no cost):** make the training plan cheaper (28% of the time), and keep the training plan's
   heavy part, the per-subject question counts, ready like the other summaries. Expected: about 1.3–1.5 times more
   students on any size.
