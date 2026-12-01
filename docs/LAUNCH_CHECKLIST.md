# Merit Guide: launch checklist and rules after launch

Written for the founder (1 Dec 2026). Everything in **Part A** must be done **before** students are let in.
**Part B** is what to keep doing after launch so nothing goes wrong. Claude reads this file at the start of every
session (see CLAUDE.md) and reminds the founder of anything still open.

Status on 1 Dec 2026: the site is private (access code), database 316 MB of 500 MB, 7,896 questions published
(PE 735, ME 7,161) and about 10,800 waiting for review.

---

## Part A: before launch (in this order)

### 1. Paid plans (so the site does not stop or slow down)
- [ ] **Vercel Pro** (about $20/month). **Founder's decision (1 Dec 2026): upgrade on launch day, before the first payment** (the free Hobby plan is for non-commercial sites only).
- [ ] **Supabase Pro** (about $25/month). The free plan has a 500 MB limit (now 316 MB), **no daily backups**, and
      pauses when nobody uses it. Pro gives daily backups. Do this before launch, and at the latest at 400 MB.
- [ ] **Supabase compute size for launch:** Micro (now) handles about 300 students active at the same time.
      Recommended **Large** (~$110/month) from launch; raise to **XL** for the 3-4 busiest weeks before each PE/ME
      exam, then lower again (billed by the hour). After any change, Claude re-runs the load test
      (`docs/LOAD_TEST_REPORT.md`).

### 1b. Yearly cost plan (founder's decision, 1 Dec 2026: the exam is once a year; students pay and study before it)
- **Supabase Pro all year** (~$25/month, ~$300/year): it holds all questions and student data, the database is near
  the free 500 MB limit, the free plan pauses after a week without visitors and has no backups.
- **Supabase compute: small most of the year;** raise it 3-4 weeks before each exam and lower it right after
  (hourly billing, ~$100-200/year).
- **Vercel Pro only while selling** (~3-4 months around the exam season, ~$80/year): switch to Pro when sales open,
  back to the free plan after the exam **and close sales** (Admin → Packages) so the site is non-commercial
  off-season. Small risk: paying all year (~$240) removes any doubt about Vercel's non-commercial rule.
- **Package access periods match the season** (e.g. valid until the exam date).
- Rough total: **~$500 a year.** Claude reminds the founder before each season: open sales → Vercel Pro → raise
  compute; after the exam: lower compute → close sales → Vercel free plan.

### 2. E-mail (sign-up and password reset)
- [ ] **Own e-mail sender (custom SMTP)** in Supabase, e.g. Brevo or Resend. The built-in sender allows only a few
      e-mails per hour, so many students would not get their sign-up or password e-mail. Claude can set the Merit
      Guide wording once the account exists (keep the `{{ .ConfirmationURL }}` link).
- [ ] Test: sign up with a new e-mail, confirm, reset the password, sign in on a second phone.

### 3. Payments
- [ ] One **real QR payment** from start to finish (pay, upload proof, approve in Admin → Orders, access opens).
- [ ] **Package prices and access periods** confirmed (Admin → Packages).
- [ ] E-mail checked before payment (students must confirm their e-mail first).

### 4. Domain and opening the site
- [ ] Buy the **domain** and connect it in Vercel (Claude can guide step by step).
- [ ] Remove the **private access code** (Vercel env `SITE_ACCESS_CODE`) only on launch day; this also lets search
      engines index the site.
- [ ] Upload the **official logo**.
- [ ] Rename the Supabase project from "Soma Preparation" (optional; only you see it).

### 5. Questions: review and publish (the biggest job)
Use the **Editor desks** (`/editor`). Order on every desk: **Flagged** first, then **Needs answers**, then **To review**.
Editors verify; **only you publish**. Published questions go to their own subject and paper automatically.
- [ ] Add the editors by e-mail (Admin → Editors, or tell Claude "name@x.com Dzongkha editor").
- [ ] **Dzongkha desk:** a fluent Dzongkha teacher checks wording, answers and model answers (Claude's Dzongkha
      check on 1 Dec 2026 fixed 169 questions; open words are listed in `docs/DZONGKHA_REFERENCE.md`).
- [ ] **Drungtsho desk:** a Drungtsho adds the missing answers (Traditional Medicine papers were loaded as questions
      only) and writes the missing 2020 question 6.
- [ ] **Microbiology and Biotechnology desks:** an expert adds the answers (questions only; Biotechnology 2025
      question 19 is a blank to write).
- [ ] **Buddhist Studies (Dzongkha Paper III):** a lopen checks the model answers, especially poetics.
- [ ] **English and PE desks:** review and publish; PE has 2,564 waiting.
- [ ] Technical Paper III flags: each round's expert notes are in `docs/HANDOVER.md` (e.g. Bhutan-specific
      figures, illustrative prices). They are in the Flagged lists.
- [ ] Every paper that students can take as a mock has enough published questions (Claude can produce a report).
- [ ] Publish the sample examinations (Admin → Examinations).
- [ ] Archive the two old current-affairs questions that say "According to the note…" / "According to The Hindu
      report…".

### 6. Facts and legal
- [ ] **RCSC facts confirmed** against the official announcement: paper marks and times, PE exemptions, Paper II
      groups (Admin → Examination structure; unknown values stay empty, never guessed).
- [ ] Approve the **terms, privacy notice and disclaimer** (fill the blanks; a legal check is advised).
- [ ] RCSC papers: keep using them as practice material with their source recorded; never upload RCSC PDFs to the
      public code (they are not there now).

### 7. Final checks (Claude runs these, you watch)
- [ ] Full test run (lint, types, unit, database, browser tests) and a **health check** (speed of the main pages).
- [ ] Test on an iPhone and an Android phone with a student account: sign up, choose exam, practise, mock exam,
      pause, results, notebook, payment.
- [ ] Load test on the new compute size.
- [ ] Remove any test accounts and test orders.

---

## Part B: after launch (rules so nothing goes wrong)

1. **Never delete students' answers, marks, history or accounts.** To hide a question, archive or unpublish it
   (Unpublish is blocked while it is in a live exam).
2. **Publish only verified questions.** Editors verify; you publish. Never publish the Flagged or Needs answers
   lists without checking.
3. **Load new question batches outside busy hours** (late evening). A big load makes every student's progress page
   rebuild once.
4. **Database size:** a weekly check runs on Mondays and notifies you. Upgrade or ask Claude to trim old logs before
   450 MB (on the free plan the site stops at 500 MB).
5. **Busy exam weeks:** raise the Supabase compute size 3-4 weeks before each exam, lower it afterwards.
6. **Site out of date after a merge?** Vercel → Deployments → check the newest; Redeploy if it failed.
7. **Never share keys or passwords** (Supabase, Vercel, payment). Claude never needs them in chat.
8. **Keep `soma-reference` private** (it holds the Dzongkha books) and never delete it.
9. **One change at a time:** merge one PR, check the site, then the next.
10. **Editors:** remove an editor's access when they stop working with you (Admin → Editors → Remove).
11. **Back-ups:** with Supabase Pro, daily backups run automatically; before any big change Claude also keeps an undo
    file (as for the Dzongkha corrections).
