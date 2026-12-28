# Merit Guide performance audit (1 Dec 2026)

No code, data or settings were changed for this audit. Every number below was measured on the live system on
1 Dec 2026, unless it is marked "estimate". The scripts used are in `scripts/me/session-tools/perf/`.

**Correction to the brief:** Merit Guide does not use Firebase. It runs on Next.js 16 (hosted on Vercel, functions in
Tokyo, `hnd1`) and Supabase (Postgres 17, also in Tokyo, `ap-northeast-1`). Every page is rendered on the server,
which calls the database. There are no PDF viewers on student pages: past-paper figures are PNG images, and PDFs are
only read by the server in the admin import tool.

## 1. The short answer

The slowness is in the **database**. It is not the hosting, the network or the browser. It grows with content
because a few database functions do work **for every question in the bank, every time a page opens**:

1. **The "does this question belong to this student" check (`entry_fits`) runs once per question, and it re-reads the
   student's profile each time.** Checking all 16,908 questions takes **2.1 seconds** (counting them takes 2.4 ms).
   The tiny `profiles` table (13 rows) has been fully scanned **9.4 million times** since 15 Nov.
2. **Staff accounts (you) pay an extra security-rule cost of about 300 ms on every question list.** The rule calls
   `has_permission()` once per question row instead of once per query. The same draft count takes 12.7 ms without the
   rule and 314.8 ms with it, about 25 times slower.
3. **The ME and PE home pages compute both stages' practice menus.** The practice menu (`practice_options`) re-runs the
   question check for every subject and topic. ME takes **0.93 s**, PE 0.26 s, and both are computed on every ME and
   PE home page, although each page only shows its own stage.

All three cost more each time questions are added. That matches what you see: 16,908 questions today, and the cost
rises in step.

## 2. Evidence

### 2a. Slowest database calls from real use (pg_stat_statements, 15 Nov to 1 Dec)

| Function / query | Used by | Calls | Average | Worst | Total time |
|---|---|---|---|---|---|
| `practice_options` | ME home, PE home, Analytics, Practice | 1,192 | **868 ms** | 7.6 s | 1,035 s |
| `my_me_progress` | ME home, **opening any ME paper**, Analytics, Notebook | 505 | **811 ms** | 6.1 s | 409 s |
| `my_training` | ME home, PE home, Training | 553 | **706 ms** | 8.0 s | 390 s |
| admin question list (drafts filter) | Admin review | 201 | 926 ms | 4.7 s | 186 s |
| `question_batches_waiting` | Admin review | 449 | 385 ms | 3.7 s | 173 s |
| `publish_question_batch` | Publish button | 134 | 637 ms | 3.2 s | 85 s |
| `start_paper_mock` | Start ME mock | 46 | 468 ms | 1.5 s | 22 s |
| `my_permissions`, `touch_session` (every page) | All pages | ~4,200 each | 5–7 ms | – | small |

"Worst" times of 6–8 s happen when several heavy calls run at once and compete for the database's processor.

### 2b. Direct timings (1 Dec, as a signed-in technical student; rolled back, nothing saved)

| Step | Time | Result |
|---|---|---|
| Count all questions (baseline) | 2.4 ms | 16,908 |
| `entry_fits` over all questions | **2,087 ms** | 4,261 fit |
| `practice_pool('ME')` | 252 ms | 490 |
| `practice_options('PE')` | 257 ms | 5 KB of data |
| `practice_options('ME')` | **926 ms** | 0.5 KB of data |
| `my_me_progress()` | 430 ms | |
| `my_training()` | 297 ms | |
| `my_performance()` | 64 ms | |
| `my_permissions()` | 2.8 ms | |

As staff (super admin):

| Step | Time |
|---|---|
| Admin draft count, without the security rule | 12.7 ms |
| Admin draft count, with the security rule | **314.8 ms** |
| Count all questions, with the security rule | 300.9 ms |
| `question_batches_waiting`, without / with the security rule | 252 / 323 ms |

### 2c. What is *not* the problem (measured)

- **Disk / memory:** the database cache hit rate is 100% for tables and indexes. The database is 245 MB and fits in
  memory. The cost is processor time spent on per-row function calls.
- **Missing indexes on the main paths:** the main lookups use indexes (`questions_pkey` 2.9 M uses,
  `questions_bank_idx`, `questions_entry_idx`). One index is missing for the admin queues (see 3e).
- **Hosting region:** functions and database are both in Tokyo, so they are close together. Vercel answers in
  0.12–0.2 s per request from the test machine (US). Bhutan → Tokyo was not measurable from here.
- **Background jobs:** there is only one scheduled job (current affairs, every 3 hours). There are 24 database
  connections, and 1 was active at the time of the audit.
- **Browser:** the public gate page loads in 1.5 s cold and 0.38 s warm. It sends 491 KB of JavaScript (shared
  framework code), 77 KB of CSS and 97 KB of fonts. That is moderate, not the cause of slow paper opening.

## 3. Pages and operations affected

| Page / action | What it waits for | Measured cost |
|---|---|---|
| **Open an ME paper** (`/dashboard/me/paper/…`) | sign-in check → exam state → `my_me_progress` (computes all 3 papers, not just the one opened) | 0.4–0.8 s in the DB, plus 3 calls one after another |
| **ME home** | `practice_options` ME **and PE**, `my_training`, `my_me_progress`, `my_performance` (in parallel) | slowest is ~0.9 s; together they load the DB at the same time |
| **PE home** | the same set (it also computes the ME practice menu it does not show) | ~0.9 s |
| **Practice, Analytics, Training, Notebook** | `practice_options` / `my_training` / `my_me_progress` | 0.3–0.9 s each |
| **Choosing / switching subject** | the next page recomputes the above | as above |
| **Admin review and publishing (you)** | the per-row security rule plus a scan of all questions' `ai_review` data | 0.3–0.9 s per list; publishing ~0.6 s per batch |
| **Exam pages with figures** | PNG figures sent at full size (largest 570 KB; 27 MB in total) through plain `<img>` | slower on mobile data; not a server cost |
| **Every signed-in page** | proxy session refresh, then `getClaims`, profile, roles, `my_permissions`, `touch_session` and the notification count | ~7 small calls, a few ms each, partly one after another |

## 4. Why it gets worse as content grows

- `entry_fits()` is a PL/pgSQL function called once per question row. Each call looks up the student's profile
  again. Cost ≈ 0.12 ms × number of questions: 16,908 questions ≈ 2 s of work spread across the functions that use
  it. Every new batch adds to this.
- `practice_options()` runs the question pool again for each subject and topic, so its cost grows with
  questions × subjects/topics.
- The staff security rule on `questions` calls `has_permission()` per row, so the cost grows with every question.
- The admin queue scans the `ai_review` data of every question (45 MB table) with no index for "waiting, by batch".
- `audit_logs` (148 MB, 85,034 rows) grows with every change; it slows publishing a little, not reading.

## 5. Prioritised optimisation plan (not started; waiting for your OK)

None of these changes the design, the pages, the questions or student data. Items 1–5 change only database
functions, security-rule wording and indexes. None of them deletes or moves data.

| # | Change | Impact (estimate, to be confirmed by measuring after) | Risk / consequence |
|---|---|---|---|
| **1** | Make the "belongs to this student" check read the student's entry **once per request** instead of once per question. Rewrite `entry_fits` usage so the entry is looked up once and compared as plain columns. Same rules, same results. | **Largest.** Question checks ~2 s → tens of ms. `practice_options`, `my_me_progress`, `my_training` and `start_paper_mock` all speed up. Stops the growth with content. | Allocation is critical, so the existing allocation tests (Agriculture never sees Medicine, etc.) must pass unchanged. I would add timing tests. |
| **2** | `practice_options`: build the question pool once (not per subject/topic), and let ME/PE home compute **only its own stage**. | ME/PE home ~0.9 s → well under 0.1 s (estimate). | None visible; same numbers shown. |
| **3** | Security rules on `questions` / `question_options` (and other staff-checked tables): evaluate `has_permission()` once per query (`(select has_permission(…))`, the standard Supabase fix). | Admin lists ~315 ms → ~15 ms. Publishing faster. | Same access rules; DB security tests must pass. |
| **4** | Opening one ME paper: compute progress for **that paper only**. | Paper opening ~0.4–0.8 s → ~0.1 s (estimate, after #1). | None visible. |
| **5** | Add one small index for the admin queues (waiting questions by batch). This only *adds* an index; nothing is restructured. | Admin review ~385 ms → a few ms. | Slightly slower writes (negligible). |
| 6 | Run the sign-in/exam-state/data calls in parallel where they are now one after another. | Tens of ms per page. | Code-only. |
| 7 | Serve figure images resized/compressed (Next.js image optimisation or WebP copies). Same pictures, same size on screen. | Less mobile data on exam pages; up to ~5× smaller images. | Needs a look at Vercel image limits. |
| 8 | Review the 491 KB shared JavaScript (largest chunks 261 KB and 229 KB). | Faster first load on slow phones. | Lower priority; measure first. |

**Recommended order:** 1 → 2 → 3 → 4 → 5 (all database-side, biggest win, can be measured before/after with the
same scripts), then 6–8.

## 6. Not measured (limits of this audit)

- Signed-in pages on the live site in a real browser: the site is behind the private access code and needs a login,
  so signed-in timings come from the database measurements above, not from browser runs.
- Network speed from Bhutan (all browser tests ran from a US machine).
- Vercel's own function logs/durations (no Vercel access from this workspace).

## 7. Done (1 Dec 2026, founder: "Do what's best") - results measured on the live database

Five database changes went live (migrations `20261231002300` to `20261231002700`). Before going live, the old and
new versions were compared on the live data for **every account** inside a rolled-back transaction: **0 differing
results**. The slow calls for all 13 accounts together took **41.7 s → 2.3 s**; the slowest account went
**9.2 s → 0.34 s**.

| Operation (live, after) | Before | After |
|---|---|---|
| Subject check over all 16,908 questions | 2,087 ms | 137–152 ms |
| ME practice menu (`practice_options('ME')`) | 926 ms | 76 ms |
| PE practice menu | 257 ms | 47 ms |
| ME progress, all three papers | 430 ms | 125 ms |
| **Opening one ME paper** (progress for that paper only) | 430–810 ms | **52 ms** |
| Training plan (`my_training`) | 297 ms | 97 ms |
| Admin: draft count as staff | 315 ms | 11 ms |
| Admin: waiting batches list | 323 ms | 16 ms |
| Start a PE mock (`create_mock_test`) | 138 ms average | 94 ms |

What changed (same rules, same results, nothing deleted, no tables restructured):

1. `entry_fits`: the student's entry and each paper's verdict are looked up once per request instead of once per
   question. A trigger clears the remembered entry whenever a profile's entry changes in the same transaction.
2. 105 security rules: `has_permission()`, `is_staff()`, `is_super_admin()`, `has_any_package()` and `auth.uid()`
   are now worked out once per query (`(select …)`). The rule logic is unchanged.
3. `practice_options`: the question pool is built once per call, not once per subject/topic.
4. One added index for the admin review queue (`questions_review_batch_idx`).
5. `my_me_progress(_paper)`: a paper page asks for its own paper only. Called without an argument, it returns all
   papers as before.
6. Code: the ME/PE home and Analytics pages request only the stage they show. The header loads the Supabase browser
   library (261 KB) after the page is shown, not before.

Not changed: the figure images were already optimally compressed (a lossless re-save gave 0% saving). Serving
smaller copies would need Vercel image optimisation, which has a monthly quota, so it is left for a later decision.

## 8. 5,000 students at the same time

The code fixes cut the database work per page roughly 5–18 times. Estimated database time per page now:

| Page | Database time |
|---|---|
| ME home | ~0.35 s |
| PE home | ~0.2 s |
| Opening a paper | ~0.07 s |
| Saving an answer | ~0.007 s |

The database is the smallest Supabase size (shared_buffers 224 MB and max_connections 60 suggest the "Micro" compute:
about 1 GB of memory and 2 shared CPU cores). **Estimate:** that is enough for a few hundred students clicking at the
same time, not 5,000. For 5,000 simultaneous students:

- **(a)** Upgrade the Supabase compute size before launch or exam season. This is a billing decision for the founder;
  it is changed in the Supabase dashboard with no code change.
- **(b)** Next code step: keep each student's heavy summaries (training plan, ME progress) ready and refresh them only
  when the student answers, so page views do almost no database work.
- **(c)** Run a load test with test accounts (not real students) before launch, to confirm the numbers.

## 9. Staying fast over time (1 Dec 2026, founder: "make sure it doesn't get slow over time")

What can make the site slower later, and what now stops it:

| Risk | Protection |
|---|---|
| New security rules written the old way (checked once per row) | Test `99_perf_guard.sql` fails the build; rule in CLAUDE.md |
| New student tables without indexes on their foreign keys | Same test; 15 missing indexes added now (migration `20261231003000`), e.g. `daily_plan_items(attempt_id)`, which every submitted attempt updates |
| New database functions that check every question one by one | Rule in CLAUDE.md; `entry_fits` remembers the student's entry |
| Student answers growing into the millions | Indexes above; student summaries reused; weekly check reports the answer count against a 2,000,000 limit |
| Question bank growing | Weekly check times the subject check over all questions (limit 800 ms, now 145 ms) and the question count (limit 60,000, now 16,908) |
| Audit log growing (148 MB of 255 MB) | Weekly check reports its size (limit 250 MB); trimming is possible but only on the founder's say-so |
| Database full on the Free plan | Reminder at 400 MB (limit 500 MB); upgrade to Pro |
| Something slow nobody has noticed | Weekly scheduled check (Mondays 03:17 UTC) times each heavy page query, reports the slowest real query of the week and restarts the statistics; notifies the founder's phone; takes the best of three runs because the shared CPU hiccups |

Measured limits and baselines are in `scripts/me/session-tools/perf/health.sql`. One finding: on the shared CPU of the current
plan a single measurement sometimes comes out 5-15 times slower for a few seconds (seen once on 1 Dec 2026). Dedicated CPU (Large and up)
removes this; it is one more reason to upgrade at launch.

## 23 Dec 2026 - Page changes and Back

Pages that are safe to show again for a short time export `unstable_dynamicStaleTime` (180 s for students, 60 s for staff lists). The
browser then shows them again without asking the server; any server action that calls `revalidatePath` clears that memory. Never add it
to an exam, a result, a paused exam, an order or payment, or an answer being marked. Measure with `bash scripts/me/session-tools/perf/nav/run.sh`.

## Back button loads its page beforehand (28 Dec 2026)

`partialPrefetching` is off so `router.prefetch(href, { kind: "full" })` brings the whole page, not only an empty frame. Only the Back button uses it, one page at a time; do not add it to lists of links (each one is a full page render on the server). Never from a screen whose result can still change (`canLoadAhead`). Check: `scripts/me/session-tools/perf/nav/back.cjs`.
