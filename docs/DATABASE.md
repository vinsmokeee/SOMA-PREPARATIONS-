# Database

All schema lives in `supabase/migrations/` (applied in filename order). The
migrations are tested on plain PostgreSQL 16 with a minimal Supabase stub
(`scripts/db/supabase-stub.sql`) by `npm run test:db`.

| Migration | Contents |
| --- | --- |
| `…0100_foundation` | Enums, `profiles`, `permissions`, `role_permissions`, `user_roles`, authorisation helpers, `audit_logs`, `app_settings`, new-user trigger |
| `…0200_sources_and_exam_structure` | `source_documents` (+versions), `exam_frameworks`, `exam_cycles`, `exam_categories`, `exam_papers`, `exam_paper_categories`, `me_components`, `subjects`, `topics` |
| `…0300_content` | `import_jobs`, `historical_papers`, `ai_jobs`, `ca_sources`, `ca_items`, `questions`, `question_options`, `question_references`, `rubric_criteria`, `content_reviews`, `study_resources` |
| `…0400_exams_and_attempts` | `exams`, `exam_questions`, `exam_attempts`, `attempt_answers`, `evaluations` |
| `…0500_commerce_and_support` | `packages`, `package_items`, `orders`, `payments`, `entitlements`, `contact_messages`, `has_stage_access()` |
| `…0600_reference_data` | Verified BCSE structure from official RCSC documents, initial packages |
| `…0700_public_read_functions` | `get_official_citations()` |
| `…0800_admin_functions` | `admin_list_users()`, `admin_overview_counts()` |
| `…0900_function_privileges` | Revokes EXECUTE on trigger functions from all client roles and on signed-in-only helpers from `anon` (Supabase's default privileges grant it directly) |
| `…1000_platform_function_privileges` | Revokes client EXECUTE on Supabase's `rls_auto_enable()` helper when present |
| `20261116000100_exam_engine` | Examination engine: `start_attempt`, `get_attempt_paper`, `save_answer`, `submit_attempt`, `get_attempt_result`, `finalize_expired_attempts`, `exam_catalogue`; answer-key guards on options/rubrics; exam publish rule; duplicate detection (`content_hash`, `find_similar_questions`) |
| `20261116000200_question_authoring` | `save_question` (atomic question + options + rubric + references), `review_question` (workflow transitions with completeness checks and review history), exam builder helpers `add/remove/move_exam_question` |
| `20261117000100_imports_and_papers` | `usage_permissions`; uploads in `source_documents` (origin, filename, permission link, content-hash uniqueness); `import_candidates` staging; import jobs from uploads; publish rule for reproduced papers; `exam_catalogue` with paper year/credit; private Storage bucket `source-documents` with staff-only policies |
| `20261118000100_learning_analytics` | Personal practice sets (`exams.owner_id`, private to their owner, excluded from the catalogue); `create_practice_set` (filters, unseen-first selection, mistakes mode, free-sample limit for free accounts, daily cap); `practice_options`; `my_performance` (totals, subject/topic accuracy, trend, coverage, pending mistakes) — all scoped to the caller |
| `20261120000100_written_evaluation` | Written-answer evaluation: answer method and handwriting transcript on `attempt_answers`; `answer_pages`; private bucket `answer-sheets`; answer guides (`questions.key_points`, `alternative_answers`) and `subjects.assessment_criteria`; structured AI fields and queue states on `evaluations`; `evaluation_reports`; `evaluation.config` setting; functions for pages, transcription, confirmation, evaluation requests and allowances, improved answers, written practice, history, analytics and usage |
| `20261122000100_commerce` | Payments, subscriptions and account security: extended `packages`, `orders`, `entitlements`, `profiles`; `payment_transactions`, `payment_events`, `refunds`, `coupons`, `coupon_redemptions`, `subscription_events`, `user_devices`, `user_sessions`, `login_events`, `security_flags`, `notifications`; settings `payments.config` / `security.config`; private bucket `payment-proofs`; functions for orders, coupons, manual and gateway payments, `confirm_payment` (server key only, idempotent), refunds, subscription administration, reports, maintenance and sessions |
| `20261121000100_current_affairs` | Current affairs: `ca_sources` (feeds, area, tier, health), `ca_articles` (raw evidence), `ca_items` extended into stories (area, verification, confidence, sensitivity, structured note, pipeline status, auto-publish, feature date, search), `ca_categories`, `ca_runs`, `ca_daily`, `ca_scheduler` (token, server-only); `questions.auto_published`; `exams.ca_period`; functions `ca_today`, `start_question_of_day`, `create_ca_practice`, `create_ca_item_practice`, `ca_archive`, `ca_item_sources`, `ca_question_count`, `ca_overview`, `has_any_package`, `bhutan_today` |
| `20261119000100_ai_intelligence` | `question_bank_analysis()` (coverage by subject/topic/status/origin/difficulty, past-paper questions per year; staff only); index on `questions.ai_job_id` |

Sample content (not a migration — applied once, then managed in admin):
`supabase/content/m2_sample_content.sql` — 16 original PE questions and 2 ME
questions, all **awaiting review**, plus two draft sample examinations.

## Entity overview

```
auth.users 1─1 profiles
auth.users 1─* user_roles *─* role_permissions ─* permissions

exam_frameworks 1─* exam_papers *─* exam_categories   (exam_paper_categories)
exam_frameworks 1─* me_components (per category)
exam_frameworks 1─* exam_cycles
exam_papers 1─* subjects 1─* topics (self-referencing for subtopics)

source_documents 1─* source_document_versions
source_documents 1─* historical_papers
import_jobs  → source_documents / versions

questions 1─* question_options | question_references | rubric_criteria
questions  → subject, topic, paper, category, historical_paper, ca_item, ai_job
content_reviews → (question | ca_item | study_resource | historical_paper)

exams 1─* exam_questions → questions
exams 1─* exam_attempts 1─* attempt_answers 1─* evaluations

packages 1─* package_items
orders → package, user;  payments → order;  entitlements → user, package, order
```

## Key decisions

**Official information is data with provenance.** Frameworks, cycles and papers
carry `verification_status` and `source_document_id`. Unknown official values
(e.g. PE duration, which the recorded announcement does not state) are `NULL`
and the site says "Not stated in the recorded RCSC source" — never a guess.
Categories and papers are many-to-many so a paper shared by Administrative,
Finance and PGDE is stored once; category-specific weightage overrides live on
the link table.

**Frameworks vs cycles.** A framework (e.g. BCSR 2023) defines papers and
weightages; a cycle (e.g. BCSE 2027) is one year's examination and points at a
framework. When RCSC changes rules, add a new framework and mark it current —
historical cycles keep their original structure.

**Rights are tracked per source document.** `source_documents.usage_status`
(`unknown`, `research_only`, `permission_requested`, `authorised`,
`not_permitted`) gates whether historical content may be shown to students.
Public availability is not treated as permission.

**Duplicate detection & versioning.** `source_documents.url_normalized` is
unique, so re-importing a URL finds the existing record. Each retrieval with
different bytes adds a `source_document_versions` row (unique on
`(document_id, sha256)`), preserving history. Questions carry a `content_hash`
(exact duplicates, unique among non-archived rows) and a trigram index on the
stem (near-duplicates, via `pg_trgm` similarity).

**One status vocabulary for reviewable content.** `content_status`:
`draft → ai_generated → awaiting_review → (revision_requested) → verified →
published` (+ `rejected`, `archived`). A trigger on `questions` enforces:
published requires verified first; verification requires `questions.review`;
publication requires `questions.publish`; reviewers alone may edit content of
verified/published questions; `version` increments on content edits.
`content_reviews` keeps the full review history.

**Answer keys never reach students directly.** No student/anon policy exists on
`questions`, `question_options`, `exam_questions` or `rubric_criteria`.

**Attempts are server-authoritative.** `deadline_at` is fixed at start; a
partial unique index allows one `in_progress` attempt per user per exam (this is
how interrupted sessions resume instead of duplicating); students have no
insert/update policy, so all writes will go through SECURITY DEFINER functions
(M2) that check the deadline and make submission idempotent.

**Evaluation methods are explicit.** `evaluations.method` is `automated`,
`ai_feedback` or `expert`; constraints require an evaluator for expert marks and
an AI job for AI feedback, so the UI can always label feedback truthfully.

**Prices are data; access is an entitlement.** Orders snapshot the amount.
Access is granted only by an `entitlements` row, which only `payments.verify`
holders (or a verified gateway callback using the secret key) can create.
`has_stage_access(stage)` is the single access check.

**Audit log.** `audit_row_change()` triggers on roles, settings, structure,
questions, exams, packages, orders, payments and entitlements write
before/after JSON with `auth.uid()` as actor. Clients cannot insert, update or
delete audit rows.

**Authorisation helpers.** `has_permission`, `has_role`, `is_staff`,
`is_super_admin`, `my_permissions`, `owns_answer`, `is_evaluator_for` are
`SECURITY DEFINER` with `search_path = ''` to prevent search-path attacks and
policy recursion.

## Examination engine (Milestone 2)

- **Server-authoritative time.** `start_attempt` fixes `deadline_at`. `save_answer`
  rejects writes after the deadline plus a 10-second grace for answers already in
  flight (`attempt_save_grace()`); `time_spent_seconds` is measured to the deadline at most.
- **Resume, never duplicate.** A partial unique index allows one open attempt per
  user and exam; `start_attempt` returns the open attempt (and handles the race of
  two simultaneous starts).
- **Lazy closing.** Any call that touches an expired attempt closes it as
  `auto_submitted` (`close_if_expired`). `finalize_expired_attempts()` exists for
  an optional scheduled job (service role only).
- **Idempotent submission.** `finalize_attempt` locks the row and does nothing if
  the attempt is already closed.
- **Marking.** Objective answers are marked against the key, with optional
  negative marking per exam. Written answers are never auto-marked; `evaluations`
  records automated / AI-assisted / expert feedback separately.
- **No leakage.** `get_attempt_paper` returns no `is_correct`, explanations or
  model answers; `get_attempt_result` refuses until the attempt is submitted.
- **Content safety.** Only reviewers can change options or rubrics of verified or
  published questions; an exam can be published only when all its questions are
  published; questions cannot be removed from exams that students have taken.

## Imports and historical papers (Milestone 3)

- **Two entry points.** Admins upload PDFs (browser → private Storage → server
  processing) or paste a link to an approved host (server fetch with SSRF
  protection: HTTPS only, host allow-list in `app_settings.imports.allowed_hosts`
  defaulting to rcsc.gov.bt, public-IP DNS check, every redirect re-validated,
  25 MB / 30 s limits, PDF signature check).
- **Duplicates and versions.** A re-imported URL with identical bytes is reported
  as unchanged; changed bytes create a new `source_document_versions` row. The
  same file uploaded twice is detected by its SHA-256.
- **Staging, not publishing.** Extracted questions land in `import_candidates`.
  Reviewers edit them, choose answers (recorded as official key or set by Soma),
  then accept them as **draft** questions with a source reference.
- **Rights.** `usage_permissions` records written permission (scope, years,
  conditions, credit line, copy of the letter). A historical examination can be
  published only when its paper's source document is `authorised`.

## Supabase security advisor

After applying all migrations, the advisor reports `*_security_definer_function_executable`
warnings for helpers that clients may call by design: `has_permission`, `is_staff`
and `get_official_citations` (anon + authenticated), and `has_role`,
`is_super_admin`, `my_permissions`, `owns_answer`, `is_evaluator_for`,
`has_stage_access`, `admin_list_users`, `admin_overview_counts` (authenticated).
Each either reveals only facts about the caller or raises unless the caller holds
the required permission (covered by `supabase/tests`). A later clean-up may move
the RLS helpers into a non-exposed `private` schema to silence these warnings.

## Applying migrations to Supabase

```bash
npx supabase login
npx supabase link --project-ref <ref>
npx supabase db push        # applies supabase/migrations in order
```

Or paste each migration, in order, into the Supabase SQL editor.

## Written-answer evaluation (Milestone 5)

- **Students never write marks.** Every request runs a SECURITY DEFINER function as
  the student (ownership, attempt closed, upload window, transcript confirmed,
  allowance). The AI result is written afterwards by the server with the secret key.
- **Photos.** Uploaded straight from the browser into `answer-sheets/<user>/<answer>/…`;
  Storage policies allow the owner (and `evaluations.assign` staff) only, and only
  while the answer still accepts pages.
- **Handwriting must be confirmed.** `confirm_transcript` stores the student's
  corrected text and the edit ratio (1 − trigram similarity to the AI reading).
- **Allowance.** `my_evaluation_allowance()` counts AI evaluations that are not
  failed or withdrawn — lifetime for free accounts, since the entitlement start for
  ME packages.

## Current affairs (Milestone 7)

- **Evidence vs stories.** `ca_articles` keeps every retrieved headline, link, outlet and
  dates (bodies only for official sources, never shown). Articles are grouped into one
  `ca_items` story; students see Soma's note plus headline/link/outlet of each source.
- **Automatic publishing** (founder decision, 16 Nov 2026): the pipeline publishes a story
  and its questions when the source is official or confirmed by two reliable outlets, the
  AI confidence is high and nothing sensitive is detected. Such rows have
  `auto_published = true` instead of a human reviewer; everything else stays held.
- **Access.** Anyone sees stories from the last 7 days; `has_any_package()` unlocks older
  stories, assessments and personalised practice.
- **Scheduler.** `supabase/ops/schedule_current_affairs.sql` sets up Supabase Cron to call
  the endpoint every 3 hours with the token in `ca_scheduler` (readable only with the
  secret key).

## Commerce and account security (Milestone 8)

- **Access comes only from `activate_order()`**, reached through `confirm_payment()`
  (server key, after provider verification) or `review_manual_payment()` (staff).
  Both are idempotent. Students cannot write orders, transactions or entitlements.
- **`has_stage_access` / `has_feature`** check status `active`, dates, revocation and
  that the account is not restricted. Expired subscriptions keep all history.
- **Renewals** extend the existing subscription from its current end date.
- **Sessions:** `touch_session()` runs on page views (throttled) and records devices,
  applies the concurrent-session limit (revoking the oldest via `auth.sessions`) and
  risk rules; `security_flags` are created for admin review — never automatic suspension.
- **One phone + one computer (8 Dec 2026, migration 20261231004800):** `device_kind(user_agent)` = phone (iPhone/iPad/Android) or computer (Windows/Mac/Linux); `touch_session()` signs out the account's older session of the same kind first, then applies the overall `max_concurrent_sessions` backstop. Unknown user agents only count towards the backstop. Switch off with `security.config.one_per_device_kind = false`.
- **Outage extension (8 Dec 2026, migration 20261231004900):** `admin_extend_all_preview(_since)` and `admin_extend_all(_days, _since, _note, _expected)` (payments.verify): +N days (1-30) for every active, not-revoked subscription ending on/after the outage start; one history row (`detail.bulk = true`) and one notice each; double-click and changed-count guards. Admin > Orders & payments > Subscriptions.
- **PE lock (migration 20261231005000):** `has_stage_access('PE')` closes the day after `exam_cycles.pe_date`; `pe_is_over()` drives the notice.
- See `docs/PAYMENT_INTEGRATION_GUIDE.md` for adding a bank gateway.

## Examination architecture (master plan Phase 1)

- **Entries:** `exam_categories.public_group` (general / technical / dzongkha / bed) is what
  students see; categories stay separate internally. `is_offered = false` hides an entry
  from students (B.Ed). `specialisations` (technical) link optionally to a
  `subject_groups` row, which is that specialisation's shared Paper II bank.
- **Papers:** `bank_scope` says whose questions a paper serves (common, per group, per
  specialisation). `params_source` records whether marks/time/count are official, from
  the founder's brief, or set by an admin. `paper_sections` holds sections (PE: four).
- **`pe_cutoff_history`** is reference information only; nothing applies it as a rule.
- **`entry_fits()`** decides whether ME content matches the caller's entry. It is used by
  `practice_pool`, `exam_catalogue`, `written_practice_questions` and
  `create_written_practice`. PE content is common to everyone.
- **`guard_profile_entry`** checks the specialisation belongs to the category, allows
  students only offered entries, and locks the entry while the student has ME access
  (administrators can change it).

## Daily training (master plan Phase 3)

- `ensure_today_plan()` creates the caller's plan on first request each Bhutan day
  (`daily_plans` + `daily_plan_items`). Questions come only from `practice_pool()`, so
  publication, access and entry rules apply automatically. Settings: `app_settings`
  key `training.config` (read through `training_config()`).
- `start_plan_item()` builds a personal exam for the item (or opens a linked mock, the
  Question of the Day or a written practice) and starts an ordinary attempt.
- Trigger `exam_attempts_finished` → `on_attempt_finished()`: updates the
  `revision_queue` (Leitner boxes), marks plan items done, records activity for
  streaks (`training_stats`, `register_activity`) and awards `achievements`.
- `run_training_maintenance()` (scheduler, service role) sends evening streak reminders
  and the Sunday weekly report. `training_overview()` feeds the admin page.

## AI question variations (master plan Phase 4)

- `questions.parent_question_id` links a variation to its source; `variation_type`
  records how it differs; `ai_review` holds the automatic pre-review result
  (`verdict` pass/flag, `issues`, writer's notes). Origin `ai_variation` marks
  variations; `ai_generated` marks new questions (including "same objective").
- The review workflow is unchanged: AI drafts start as `ai_generated` and can only be
  published after a reviewer verifies them.
- `get_attempt_result` now returns each question's `origin` and `source_year` so
  results can say where a question comes from. `ai_question_overview()` feeds the
  admin pages.

## Editor desks (migration 20261231003100)

`editor_desks` (5 desks), `editor_assignments` (user ↔ desk), `editor_invites` (e-mail ↔ desk, claimed by a trigger on
`auth.users`). `questions.desks text[]` (GIN index) is computed on write by `set_question_desks()`; `questions.flagged`
and `flag_note` mark questions to check first. Desk editors are not staff: policies on `questions`, `question_options`,
`rubric_criteria`, `question_references` and `content_reviews` add `desks && (select public.my_desks())`; the workflow
trigger and `review_question` let them verify, request revision, reject and edit their desk's questions; publishing
still needs `questions.publish`. Functions: `my_desks`, `desk_questions`, `desk_counts`, `set_question_flag`,
`grant_editor_desk`, `revoke_editor_desk`, `list_editors` (the last three need `users.manage`), `admin_editor_progress` (migration 20261231004600: per-desk and per-editor numbers for the Admin home, `users.manage` only; index `content_reviews_reviewer_idx`).


Language desks (migration 20261231004700): `question_desks` now puts every question on the English desk unless it is written in Dzongkha script or is a Dzongkha / Buddhist Studies subject (Dzongkha desk); Traditional Medicine stays on the Drungtsho desk only; Microbiology, Biotechnology and PE desks are added on top.

Student data deletion job (migration 20261231005400, 8 Dec 2026, BUILT SWITCHED OFF): setting `retention.config` {enabled:false}; tables `retention_runs`, `retained_student_records` (identity + contact copy for tax; plain uuid, no FK to users), `retained_learning_history` (anonymous counts only). Functions (super admin only): `admin_retention_preview(cycle)`, `admin_retention_set_enabled(bool)`, `admin_retention_run(cycle, expected, 'DELETE STUDENT DATA', limit)`; internal `retention_due_date`, `_retention_candidates`. Due = coalesce(ME end, ME start) + 10 days (Bhutan date). The run needs: switch ON, due date reached, count equals the preview, typed words; batch max 500. Students = no staff role, joined by the exam end, no access to a later year's package. Deletes attempts/answers/marks, generated exams, plans, revision, notifications, achievements, devices, sessions, sign-in history, flags, support messages, summaries; blanks the profile; closes the auth login (email replaced, password blank, banned, identities/sessions removed; the row stays because orders point at it). Kept: orders, payments (+ proofs), refunds, entitlements, subscription_events, coupon_redemptions, audit_logs. Admin page `/admin/retention` (super admin). Test `99_student_retention.sql`.

Admin home subscriber counts (migrations 20261231005500, replaced by 20261231005600): `admin_subscriber_counts()` (admin.access) returns {pe, me} = TOTAL distinct student-only users who have any non-revoked entitlement (expired included) whose package includes PE / ME. Two boxes under "Students (free and subscribed)" on /admin. Test `99_subscriber_counts.sql`.

Exam-date news watch (migration 20261231005700, 8 Dec 2026): news source "Google News — BCSE and RCSC exam notices" (headlines via the normal current-affairs collector), table `exam_news_alerts`, function `exam_dates_news_check()` (plain word matching, no AI; scheduled daily 03:30 UTC by pg_cron job `soma-exam-news`, script `scripts/me/session-tools/prod/schedule_exam_news.sql`; undo `cron.unschedule('soma-exam-news')`). It ONLY notifies super admins (one notice per article) with the current dates; it never changes a date. Admin home also warns "exam dates not set" for the latest exam year and has a checklist item. Test `99_exam_news_watch.sql`. Honest limit: Kuensel and BBS feeds are inactive, coverage comes from Google News headlines.

Free PE fixed mocks (migration 20261231005800, 8 Dec 2026, founder choice B): free PE accounts no longer get a random 25-question draw from the whole bank (about 1,500 questions over two months). Table `free_pe_mocks` (exam_id, release_on); `build_free_pe_mock(date)` builds a shared published 25-question free mock (about 6 per section, no passage questions, questions not in earlier free sets first); `free_pe_weekly_mock()` builds the first set when none exists and a new set each Sunday (Bhutan) - pg_cron job `soma-free-pe-weekly` (Sat 18:05 UTC; script `scripts/me/session-tools/prod/schedule_free_pe_weekly.sql`; undo `cron.unschedule`). `create_mock_test` is now a wrapper: free PE accounts (no PE access, not staff) get the released set they have taken the fewest times (a new set first; ties newest), one test a day as before (`free_pe_used_today`); everyone else calls `create_mock_test_full` (the old function, renamed, NOT callable by students). Practice sets for free accounts were already limited to `is_free_sample` questions (none are flagged, so effectively empty). Test `99_free_pe_fixed_mocks.sql`. Live: first set built 8 Dec (7 Aptitude, 4 Data Interpretation, 7 Dzongkha, 7 English).

- **Launch seats (10 Dec 2026, migration 20261231005900):** `packages.promo_seats`, `orders.launch_seat`; `package_launch_taken(pkg)` (internal), `package_price(pkg)` follows seats, `packages_launch_offers()` public. `create_order` takes an advisory lock per package when seats are counted.
- **AI marking top-ups (25 Dec 2026, migration 20261231009500):** `packages.kind` (`access` | `ai_topup`), `orders.ai_evaluations`, table `ai_topups` (one row per paid order; own rows or `payments.verify`), `evaluation_allowance_of(user)` (internal; `my_evaluation_allowance()` calls it), `waiting_answers()` / `queue_waiting_answers()` (internal), `my_ai_topup()` (null unless ME Premium or `payments.verify`), `flag_payment_problem()` (service role). Policy `packages_public` shows only `access` packages; `packages_topup_read` shows top-ups to ME Premium students, buyers and staff. Test `99_ai_topups.sql`.
