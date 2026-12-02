@AGENTS.md

# Soma Preparations — working notes

- **Before launch: docs/LAUNCH_CHECKLIST.md** (founder, 1 Dec 2026: "whatever we have to do should be done before launch"). Check it every session, remind the founder of open items when relevant, tick items off as they are done, and follow its Part B rules after launch.
- **New session? Read docs/HANDOVER.md first** (founder preferences, accounts, what is live, open items).
- **ALWAYS SAVE EVERYTHING (founder, 25 Nov 2026: "no matter what").** After every finished piece of work: commit and push to the session branch and open/update the PR; update docs/HANDOVER.md (where we stopped, what is next); copy any helper script that lives only in the scratchpad into `scripts/me/session-tools/`. Never leave work only in the scratchpad or uncommitted. Do git add, commit and push as separate commands.

- Read docs/ARCHITECTURE.md and docs/DATABASE.md before changing structure.
- **Founder's standing rules (short list; details in docs/HANDOVER.md - follow them without being reminded):**
  - Founder is non-technical, on an iPhone: plain words, short replies, one PR link to merge per change.
  - **Do not ask the founder questions (founder, 30 Nov 2026: "you don't have to ask me again and again").** Use the rules here and in docs/HANDOVER.md, keep working, post short progress reports, and send the merge link with a final report at the end. Ask only before something destructive.
  - **Writing new questions and answers (founder, 1 Dec 2026: "Get the answers from google or anywhere. Generate questions and make answers also.")**: write the questions AND the answers (correct option + explanation, model answer, marking guide), and look facts up on the web (WebSearch works; prefer official sources such as laws, RCSC, ministries, WHO, standards) to confirm Bhutan-specific and technical facts instead of dropping the question. Write in your own words, never copy text from a website or book; record the source (title + URL) in the question's `ai_review.issues` note; keep a question flagged only if a fact still could not be confirmed. Still true: nothing is published without an editor's check and the founder's publish; Traditional Medicine (Sowa Rigpa): the founder said on 1 Dec 2026 "find and write answers for all those questions without answers", so Claude now writes Traditional Medicine answers too, with honest confidence and sources, ALL flagged for the Drungtsho to check (Sowa Rigpa keys from the web are often uncertain).
  - **ME target (founder, 1 Dec 2026): after all paper PDFs are loaded, every ME paper and every subject must have 15 fresh mocks** (a fresh mock repeats no question the student has seen). Measure with `scripts/me/session-tools/mock_gap.sql`; new questions are written (marked new, flagged for editors) until the gap is closed. Details and size of the job in docs/HANDOVER.md.
  - Accuracy first. Loading papers: the founder sends PDFs subject by subject (~5 per round); Claude says which papers it needs. Target: at least 15 mocks per paper (founder, 28 Nov 2026; was 10).
  - Every older paper follows the LATEST year's layout and marks (scale marks, key points, stem marks, rubric); run the audit after every load.
  - Keep diagram questions with the figure cropped from the paper. Repeats are recorded as appearances, never loaded twice. Uncertain questions are replaced by new ones of the same kind (marked new).
  - Check all drafts in the database before saying a paper is missing.
  - Load to the live database without asking (after tests); ask before anything destructive. Never delete students' answers, marks or history.
  - Never commit RCSC PDFs; never work around the RCSC site block; keep the founder's personal details out of outside requests; never expose keys.
  - **PE questions must follow the real RCSC PE paper (founder, 30 Nov 2026): format, style, marking and all.** Model every batch on the 2010/2011 papers; see "PE format (RCSC)" in docs/HANDOVER.md. Similar questions and new ones of the same kinds are fine.
  - **Dzongkha work: use the founder's Dzongkha books (founder, 1 Dec 2026: keep them till the end of the project).** DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019). Read docs/DZONGKHA_REFERENCE.md first: where the PDFs are kept (private repo `vinsmokeee/soma-reference`, folder `dzongkha/`; never in this public repo), the search tool `scripts/me/session-tools/dzref.py`, and the rules already checked. If no copy is available, ask the founder to resend them.
  - Microbiology / Biotechnology Paper III answers: the founder said on 1 Dec 2026 "you can also write answers for biotechnology and microbiology. I know you can do it", so write them (standard textbook level, facts checked on the web, flagged for the Microbiology / Biotechnology expert to check). If the platform's safety check blocks it again, stop, say so plainly and do not work around it. Staff accounts are never subject-locked.
- **Deploys must never silently fail (founder, 2 Dec 2026: "make sure we don't face problems like this again"):**
  - Every PR runs the GitHub check `.github/workflows/checks.yml` (lint, types, unit, database tests, website build). Send the merge link only when the check is green; if it is red, fix it first.
  - After the founder merges, watch the Vercel status of the new main commit (`gh api repos/vinsmokeee/SOMA-PREPARATIONS-/commits/<sha>/status`, in a background loop) until it says success, and tell the founder at once if it failed.
  - Do not change `vercel.json` or other build settings unless it is the only way to fix a real problem, and say so in the PR. The free Vercel plan has a daily build limit: batch website changes into one PR, keep data/notes changes together, and do not merge many small PRs in a day. Preview builds of `claude/*` branches are off.
- **Keep it fast (founder, 1 Dec 2026: "make sure it doesn't get slow over time"). Rules for every change; details in docs/PERFORMANCE_AUDIT.md and docs/LOAD_TEST_REPORT.md:**
  - Security rules (RLS): always `(select public.has_permission('x'))` / `(select auth.uid())`, never the bare call. The test `99_perf_guard.sql` fails otherwise.
  - Never call a function that reads a table once per row of the question bank. Use `entry_fits` (it remembers the student's entry per request) and do per-student work once per call, not once per question.
  - A new table that grows with students needs an index on every foreign key (the same test checks this). Never add a full scan of `questions`, `attempt_answers` or `audit_logs` to a page.
  - Pages ask only for what they show (one stage, one paper). The student summaries (`my_me_progress`, `practice_options`) are cached: anything new that changes what they show must bump the student version or the content version (see migrations 20261231002800/002900) and extend `99_student_summaries.sql`.
  - Load big batches of questions outside busy hours (a load makes every student's summary rebuild once).
  - After any big change to pages, database functions or content size: run `scripts/me/session-tools/perf/health.sql` and compare with the limits in it. A weekly scheduled check runs it too and notifies the founder.
  - At the start of a session also check the database size (`pg_database_size`): tell the founder at 400 MB (Free plan limit 500 MB; plan upgrade to Pro).
- Official RCSC information is data with a source (`source_documents`). Never hardcode or invent exam rules; leave unknown values NULL.
- Every server action: `assertPermission` → zod validation → write as the user (RLS) → `updateTag`/`revalidatePath`.
- Students must never be able to read `questions`/`question_options` directly.
- AI-generated content is never published without human verification — except current-affairs stories and their questions, which the founder chose (M7) to auto-publish when the verification rules in `src/lib/ca/rules.ts` pass.
- After DB changes: `npm run test:db`, then `npm run db:fixtures` if public reference data changed.
- Before committing: `npm run lint && npm run typecheck && npm test && npm run test:db`; run `npm run test:e2e` after `SOMA_PUBLIC_DATA=fixture npm run build`.
