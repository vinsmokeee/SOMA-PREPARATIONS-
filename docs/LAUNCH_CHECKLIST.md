# Merit Guide: launch checklist and rules after launch

Written for the founder (1 Dec 2026). Everything in **Part A** must be done **before** students are let in.
**Part B** is what to keep doing after launch so nothing goes wrong. Claude reads this file at the start of every
session (see CLAUDE.md) and reminds the founder of anything still open.

Status on 1 Dec 2026: the site is private (access code), database 316 MB of 500 MB, 7,896 questions published
(PE 735, ME 7,161) and about 10,800 waiting for review.

---

## Timeline (founder, 1 Dec 2026: PE and ME start in the middle of 2027, so the complete website must be live before that)

Target: **launch by the end of April 2027**, about 8 weeks before the exams, so students have time to prepare (packages last until the end of the exam since 25 Dec 2026)
and will start buying 2-3 months before their exam. If RCSC announces the exam dates, Claude adjusts this plan.

| When | What |
|---|---|
| **Dec 2026** | Founder sends the remaining website changes (all together, one build). Claude finishes loading papers (2019 done 2 Dec 2026; then older years and the missing subjects the founder decides). Editors are added by e-mail and start reviewing. |
| **Jan - Feb 2027** | Editors review: Flagged first, then Needs answers, then To review; founder publishes. Specialists: Dzongkha teacher, Drungtsho, lopen, Microbiology and Biotechnology experts. Claude writes extra new MCQs (marked new, flagged) so each subject has more fresh mocks. **Content freeze: end of February** (no new paper loads after this, only fixes). |
| **Mar 2027** | Set up the slow things first: own e-mail sender (SMTP), domain, logo, terms/privacy approved, RCSC facts confirmed, one real gateway payment test, Supabase Pro. |
| **Apr 2027** | Final checks (full tests, phones, load test on the real compute size), friends' trial, remove test accounts. Vercel Pro on launch day. **Launch by 30 April.** |
| **May - Jul 2027** | Sales open (packages last until the end of the exam). Watch the weekly health check and database size; raise the database power when it shows busy; support students. |

---

## Part A: before launch (in this order)

### 1. Paid plans (so the site does not stop or slow down)
- [ ] **Vercel Pro** (about $20/month). **Founder's decision (1 Dec 2026): upgrade on launch day, before the first payment, and keep it all year** (the free Hobby plan is for non-commercial sites only).
- [x] **Supabase Pro** (about $25/month). **Keep it ALL YEAR: the free plan pauses the project (site down) after about a week of low use and has no daily backups (founder asked 5 Dec 2026 that nothing like this can go wrong).** The free plan has a 500 MB limit (now 316 MB), **no daily backups**, and **DONE 6 Dec 2026 (founder subscribed on the founder's personal card; swap to the business card later in Billing: add the new card, make it default, then remove the old one). Spend cap left ON. Compute moved Nano to Micro at no extra cost (60 connections). Daily backups (7 days) and no pausing are on. Still to do before launch: pick a bigger compute size if many students will be online together, then re-run the load test.**
      pauses when nobody uses it. Pro gives daily backups. Do this before launch, and at the latest at 400 MB.
- [ ] **Supabase compute size (founder, 8 Dec 2026: advice changed, SKIP Large).** Micro (now, covered by the Pro plan's $10 credit) handles about **600** students active at the same time (load test 7 Dec 2026). Large (~$110/month) is estimated at 400-600, so it is no better than Micro. **Plan: launch on Micro; watch "Students online now" on the Admin home; when it regularly nears 400 go straight to XL (~$210/month, about $7 a day; est. 600-1,200 at once); raise to XL for the 3-4 busiest weeks before each PE/ME exam, then lower again (billed by the hour).** Change size at a quiet hour (a few minutes of possible downtime), never during an exam. After any change Claude re-runs the load test (`docs/LOAD_TEST_REPORT.md`). Note: Pro's "100,000 monthly active users" is a separate sign-in limit (then $0.00325 per extra user), not the same-moment capacity.

### 1b. Yearly cost plan (founder, 1 Dec 2026)
Students buy a **package (PE or ME) that lasts until the end of the exam**, so the site sells all year.
- **Vercel Pro all year** from launch (~$20/month, ~$240/year): selling makes the site commercial, which the free
  plan does not allow.
- **Supabase Pro all year** (~$25/month, ~$300/year): all questions and student data, near the free 500 MB limit,
  the free plan pauses after a week without visitors and has no backups.
- **Supabase compute: small by default, raised only when the weekly health check shows it is needed** (usually the
  weeks before the PE and ME exams, when most students study), then lowered again (hourly billing, ~$100-200/year).
- Rough total: **~$650 a year.**
- [x] **PE and ME Premium last until the end of the exam (founder, 25 Dec 2026).** Before that: 60 days from the purchase date, then locked (founder: 45 days on 1 Dec 2026, changed to 60 days later - live packages say 60, checked 19 Dec 2026; the PE + ME combo was dropped on 8 Dec 2026 - only PE Premium and ME Premium exist; it had been set to 45
      days by migration 20261231003300). Access starts when the payment is approved; a renewal adds 60 days to the
      current end date.

### 0. Domain and e-mail, in this order (founder, 6 Dec 2026: "I'll buy the domain after a few weeks")
The e-mail sender needs the domain first, so do these in order. Nothing here is urgent before March 2027 unless the founder wants it sooner.
- [x] 0. **Founder's plan (13 Dec 2026): the telecom says `meritguide.bt` is available; founder will buy it in about two weeks (around 27 Dec 2026). Before paying, ask the telecom: price and years, registered in the founder's or business name, can the founder edit DNS records (or send them to the telecom), can name servers be changed. Remind the founder when this date comes. The name could be taken before then.**
- [x] 1. **Choose a name and check it is free** (Claude can help check). `.bt` names go through the Bhutan registry; `.com` through any seller. Founder asks the registry or seller for the current price and rules.
- [x] 2. **Buy the domain** (founder; yearly fee; use the business card).
- [x] 3. **Connect the domain to the website in Vercel** (Claude guides step by step; the old `soma-preparations.vercel.app` address keeps working).
- [x] 4. **Create an e-mail service account** (Brevo or Resend; check the current free limits) and **verify the domain** there (a few DNS records, Claude guides).
- [ ] 5. **Connect the sender to Supabase** (29 Dec 2026: connected and reset e-mail tested; STILL OPEN: paste the Merit Guide designs from a computer) (Project -> Authentication -> SMTP), send from an address like `no-reply@yourdomain`, and set the Merit Guide wording of the e-mails.
- [ ] 6. **Test:** password reset and a new-device sign-in reach a real inbox (not spam), on a phone.
- [x] 7. Set `NEXT_PUBLIC_SITE_URL` in Vercel to the new address, then redeploy.
- [x] 8b. **Sentry (DONE 13 Dec 2026, incl. IP setting):** account and project are made (EU); the address is built into the live site. Left: merge the follow-up change, tap Admin -> Status -> "Send test error", check it appears in Sentry -> Issues, and turn on "Prevent Storing of IP Addresses" in the Sentry project; details in docs/MONITORING.md.
- [ ] 8. **Change the UptimeRobot monitor to the new address** (`https://<new domain>/api/health`); the old vercel.app address keeps working, but watch the new one (founder asked for a reminder, 10 Dec 2026).
Without a domain the e-mails would come from a free address and often land in spam, so password resets could fail for students.

### 2. E-mail (sign-up and password reset)
- [x] **Own e-mail sender (custom SMTP)** in Supabase, e.g. Brevo or Resend. The built-in sender allows only a few
      e-mails per hour, so many students would not get their sign-up or password e-mail. Claude can set the Merit
      Guide wording once the account exists (keep the `{{ .ConfirmationURL }}` link).
- [ ] Test: sign up with a new e-mail, confirm, reset the password, sign in on a second phone.

### 3. Payments
- [ ] **AI marking top-ups: set the three packs to "Available"** (Admin -> Packages, bottom) once the bank gateway works. Built 25 Dec 2026; until then ME students see "Coming soon". Then also remove "(coming soon)" from the FAQ answer "What happens if I use all my AI markings?".
- [ ] **Automatic payment gateway through the RMA** (founder, 29 Dec 2026: "payment will be fully automatic, I'm talking with RMA. No manual payment and QR. That QR you've is just for show"). Ask the RMA for the merchant registration, technical documents, test keys and a server confirmation of each payment; then Claude builds it.
- [ ] One **real gateway payment** from start to finish (pay, access opens by itself). Before launch also switch OFF manual payments and remove the show-only QR, and update every page that mentions manual payment or QR (packages, checkout, FAQ, terms, admin approvals).
- [ ] **Package prices and access periods** confirmed (Admin → Packages).
      Access period decided 25 Dec 2026: until the end of the exam (done live).
- [ ] **Enter the BCSE 2027 PE date and "ME ends" in Admin → Exam structure when the RCSC announces them:** package end dates follow from them.
- [ ] E-mail checked before payment (students must confirm their e-mail first).

### 4. Domain and opening the site
- [x] Buy the **domain** and connect it in Vercel (Claude can guide step by step).
- [ ] **Switch current affairs back on** (Admin -> Current affairs -> Pipeline switched on). Founder, 31 Dec 2026: pause it right after the AI credit finishes; the site now switches it off by itself. Keep Anthropic auto-reload OFF until then, or the credit never finishes.
- [ ] Remove the **private access code** (Vercel env `SITE_ACCESS_CODE`) only on launch day; this also lets search
      engines index the site.
- [x] **Official logo** (founder confirmed 10 Dec 2026 that the logo already on the site is the final one; replace only if a designer sends a new version).
- [ ] Rename the Supabase project from "Soma Preparation" (optional; only you see it).

### 5. Questions: review and publish (the biggest job)
Use the **Editor desks** (`/editor`). Order on every desk: **Flagged** first, then **Needs answers**, then **To review**.
Editors verify; **only you publish**. Published questions go to their own subject and paper automatically.
- [ ] Add the editors by e-mail (Admin → Editors, or tell Claude "name@x.com Dzongkha editor").
- [ ] **Dzongkha desk:** a fluent Dzongkha teacher checks wording, answers and model answers (Claude's Dzongkha
      check on 1 Dec 2026 fixed 169 questions; open words are listed in `docs/DZONGKHA_REFERENCE.md`).
- [ ] **Drungtsho desk:** a Drungtsho checks every answer Claude wrote (1 Dec 2026; all flagged, most are best guesses),
      gives the keys for the 91 MCQs Claude could not answer (44 older + 5 from 2019 + 1 from 2018 + 8 from 2016 + 18 from 2015 + 6 from 2013 + 9 from 2012), and writes the missing 2020 question 6.
- [ ] **Microbiology and Biotechnology desks:** the expert checks the answers Claude wrote (1 Dec 2026; 93 flagged) and
      writes the 6 questions that have no answer (5 flawed Microbiology MCQs; Biotechnology question 19 is a blank), and checks the Biotechnology 2018 answers Claude wrote (2 Dec 2026; the 2 case answers are flagged).
- [ ] **Buddhist Studies (Dzongkha Paper III):** a lopen checks the model answers, especially poetics.
- [ ] **English and PE desks:** review and publish; PE has 2,564 waiting.
- [ ] Technical Paper III flags: each round's expert notes are in `docs/HANDOVER.md` (e.g. Bhutan-specific
      figures, illustrative prices). They are in the Flagged lists.
- [ ] Every paper that students can take as a mock has enough published questions. **Status 1 Dec 2026:** only
      published questions are used for mocks. Fresh mocks (no repeated question) per subject are about 1-7 for Paper III,
      5-9 for General and Technical Paper I, 1-13 for Paper II, once all questions are published. The founder's target
      is 15; real papers alone give about 6 per subject (30 MCQs a year), so Claude writes extra new MCQs for the
      most-taken subjects first. After the fresh mocks run out, mocks still work and reuse the least-seen questions.
- [x] **10 fresh mocks per ME paper per subject** (DONE 6 Dec 2026, Round 22, gap 0; editors still check every new question) (founder, 5 Dec 2026; lowered from 15, about 9,900 questions missing: Paper III 6,400, Paper II 3,000, B.Ed III 500), after all papers are loaded. On 1 Dec 2026
      about 28,000 questions were still missing (mostly MCQs; about 400 per Paper III subject). Claude writes them in
      batches, most-taken subjects first, and reports the gap with `mock_gap.sql`; editors check every new question.
- [x] Sample examinations: NOT NEEDED (founder, 8 Dec 2026). The two old drafts stay drafts and are never published.
- [ ] Archive the two old current-affairs questions that say "According to the note…" / "According to The Hindu
      report…".

### 5b. AI account and money (founder, 6 Dec 2026)
The Anthropic account is **"Jigme's Individual Org"** (the site's key `merit-guide-site`, created 6 Dec 2026; the old key was in another account that had run out of credit). Credit is prepaid and topped up by hand. **Auto-reload is OFF** on purpose.
- [x] (DONE 23 Dec 2026: founder tested; marking completed in the live database) **Real answer test** with the real AI: one student answer marked from start to finish (about 4 cents). Check it in Admin -> Written-answer evaluation.
- [ ] **Raise the monthly spend limit** in the Anthropic Console (Spending & usage -> Spend limits; now $25) in step with the credit you add. Rule of thumb: $5 per paying ME student + $10 for the site's own background AI. Raise the e-mail alert too (now $5).
- [ ] **Anthropic tier** (the console showed a $500 a month tier limit on 6 Dec 2026): before hundreds of students join, check the tier and rate limits (Spend limits and Rate limits pages) and ask Anthropic support to raise them if needed.
- [ ] **At launch turn auto-reload ON with small steps** (for example when the balance reaches $20, top up to $40) so the balance never hits zero while students are using it. The monthly limit still caps the total.
- [ ] **Lower the site's daily AI budget** (Admin -> Written-answer evaluation -> Settings, now minimum $5 a day) while there are few students; raise it as students join. Current-affairs has its own daily budget (Admin -> Current affairs, $0.50 a day).
- [ ] Weekly: Admin -> **AI spend** (and "AI funds left"). If AI stops (no credit) students' requests wait safely and run after you top up; you also get an admin notice.

### 6. Facts and legal
- [x] **Business licence received** (founder, 16 Dec 2026): Cottage Industries Registration Certificate, business name **MERIT GUIDE**, Thimphu, issued 12 Dec 2026, valid to 12 Dec 2029. (Owner details and certificate number are on the licence: kept off this public repo.)
- [x] (Done, founder 31 Dec 2026; a BNB current account in the name Merit Guide is also open) **TPN (tax number): register at the nearest RRCO within 3 months of the licence, so by 12 Mar 2027** (licence condition 10). Needed before the bank account and payments are finished.
- [x] **Step 1 proposal SUBMITTED to the Ministry of Education and Skills Development (founder, 17 Dec 2026).** A "Request for Clearance" letter (about 4 pages; applicant details are in the founder's own copy, not in this repo). Claude read it: it matches what the platform does. Small points for any follow-up: it says "subscription fees" but students pay a one-time fee for a fixed access period; it does not say AI marks are only a guide; it does not mention that subject editors check every question; it does not say Merit Guide is independent of the RCSC (asked the founder, not yet answered); no letter date or greeting. Claude also wrote a longer service description (hosting in Tokyo, privacy, fees, content checks) as a back-up in case they ask: a Claude doc titled "Merit Guide: service description for licence application" (founder has the link). If the Ministry asks, the founder will explain in person and let them test Merit Guide: for that, give them the access code and a separate demo student account (ME Premium), NOT the founder's own account (unlimited AI, staff screens). Waiting for the Ministry's answer; then step 2 (Department of Industry).
- [x] **A second licence is needed (founder, 16 Dec 2026).** The founder was told the current licence (data hosting) does not cover an online exam-preparation service. **Step 1: permission from the Ministry of Education; step 2: the new licence from the Department of Industry.** Starting from scratch. **Step 1 DONE: the founder has the Ministry of Education approval (told on 29 Dec 2026). Step 2 DONE too: the founder has the licence (told on 29 Dec 2026).** Do this BEFORE the bank account, payment gateway and first real payment. The website, questions, editors and testing are not held up. Claude can help write the service description for the application (what Merit Guide is and does).
- [ ] (older note, same issue) **Check the licensed activity with the bank / Department of Industry before taking payments.** The licence says "Other data processing, hosting and related activities (Data Centre...)", BSIC 63119, and condition 9 says the business must engage only in the activity written on the licence. Merit Guide is an online exam-preparation (education) service, so ask whether the activity must be added or changed. Do this before the bank account and payment gateway, because they may check it.
- [ ] Other clearances: condition 7 says all other required clearances must be obtained before operations start. Ask the Department of Industry what applies to an online education service (for example from the education or information and communications authorities).
- [ ] **Move the running costs from the founder's personal card to the Merit Guide business card (founder, 17 Dec 2026: "I want to pay everything through Merit Guide bank account").** Today the founder pays Supabase (Pro), the Claude subscription and soon Vercel from a personal card. It can be changed later in each service's billing settings; the account, project and data do not change. Do it AFTER the licence, TPN and Merit Guide bank account are done and the business card works. Steps: (1) add the new card and set the billing name to Merit Guide (add the TPN if the invoice allows) on Supabase, Vercel, and the Claude subscription; (2) keep the personal card on until the new card has paid once on each service, so nothing is cut off by a failed payment; (3) then remove the personal card. Claude: a personal plan may not allow a company name or tax number on the invoice; if business invoices are needed, check the business or team plan. Claude has not looked at the live billing screens: the founder checks the exact steps in each one. Also check each card expiry date. (30 Dec 2026: the bank's card has a yearly international limit too small for these, so on the bank's advice the founder arranged a separate personal card for API credits, Vercel and Supabase. Keep every invoice as a business expense; ask an accountant / RRCO how to record it.)
- [ ] Put the registered name **Merit Guide** (and address) on the terms, privacy notice and packages page once the bank account and domain are decided.
- [ ] **RCSC facts confirmed** against the official announcement: paper marks and times, PE exemptions, Paper II
      groups (Admin → Examination structure; unknown values stay empty, never guessed).
- [x] Approve the **terms, privacy notice and disclaimer** (fill the blanks; a legal check is advised).
- [ ] RCSC papers: keep using them as practice material with their source recorded; never upload RCSC PDFs to the
      public code (they are not there now).

### 6b. FULL CHECK OF MERIT GUIDE: each and everything (founder, 13 Dec 2026: "full check of merit guide before launch")
Do this after the questions are published and the domain, e-mail and payments are set up, and before the first student. Claude runs it and
reports each line as passed / failed / not checked, with proof; nothing is skipped silently. The founder watches and tries the phone parts.
- **First full run, 29 Dec 2026 (founder: "Do a full check of merit guide... leave bank account"), while the site is still private. Result in docs/HANDOVER.md ("FULL CHECK, 29 Dec 2026"). Passed then: all code tests; no broken link (122 pages, 283 destinations); access test as outsider / free student / premium student (nothing leaked, every change blocked); a PE mock from start to result; a mock started for every ME subject and paper (169 of 174 start with the right number of items and marks; the 5 that do not are Dzongkha Paper I and III, Traditional Medicine Paper II and III, Occupational Therapy Paper III: waiting for expert checks and publishing); jobs, backups, images, health check. The boxes below stay open because the run must be repeated after the questions are published and the domain, e-mail and payments are set up.**
- [ ] **Every page opens** (public, student, admin, editor, error pages), on phone and desktop, no broken link or button (link audit + browser tests + by hand).
- [ ] **Google search (founder asked 31 Dec 2026 why the site is not found):** at launch remove the access code (this also removes the `noindex` header), add `robots.ts` and `sitemap.ts`, then register meritguide.bt in Google Search Console and submit the sitemap. Appearing can take days to weeks; `meritguide.in` (an unrelated Indian consultancy) shows first for the name today. Also do the search engine optimisation then (founder, 31 Dec 2026: "we'll do it before launch"): page titles and descriptions, useful public BCSE pages; aim to come first for "meritguide.bt" and "Merit Guide Bhutan"; never promise a ranking.
- [ ] **Sign-up, log-in, password reset, e-mail verification** with the real e-mail sender and the new domain; Citizen ID box; two-step login for staff.
- [ ] **Student journey, PE and ME:** choose exam and subject, practise, mock exam, pause and resume, finish, results and marks, mistakes notebook, written answers and AI marking (with real credit), photo upload of handwritten answers.
- [ ] **Every ME paper and subject gives a full mock** (all papers, every subject offered to students) and the numbers match the real RCSC paper layouts and marks. No empty subject, no "being prepared" message for a subject that is open.
- [x] **Mocks pick questions by marks** (done 14 Dec 2026, migrations 20261231007300 + 007400): every layout row takes ONLY questions worth exactly its marks, as in the subject's latest RCSC paper; Traditional Medicine Paper II Section Kha is 6 x 3 + 3 x 4 marks. If a paper lacks such questions it shows "not ready" instead of building a wrong mock.
- [ ] **Before launch, every paper must be mock-ready with exact marks:** after publishing, run `scripts/me/session-tools/mark_pool_published.sql` (rows listed = papers not ready) and `mark_pool_gap.sql` (rows listed = fewer than 10 fresh mocks). Both must come back empty.
- [ ] **All questions:** every question reachable for editing, on a subject desk, right paper and subject, correct answer and explanation present, 4 options for multiple choice, images show, nothing half-published (passages whole), no flagged questions left published without the expert's check.
- [ ] **Editors:** a test editor on one subject sees only that subject, can edit and save, the question reaches "Ready to publish", the founder publishes it and it reaches the right subject; editor cannot publish or see other subjects.
- [ ] **Packages and money:** prices, packages, discount rules, a real gateway payment end to end, receipt e-mail, refund / support path, access starts and ends on the right days, nothing free that should be paid.
- [ ] **Security:** students cannot read questions or answers directly, cannot see other students' data, staff pages need staff login and two-step, no keys exposed, security headers, rate limits, privacy notice and terms match what the site really does.
- [ ] **Admin:** every admin page opens with real data, Students list, Users and roles, Editors, ME by subject, Question bank, Status page, audit log, backups and a restore drill.
- [ ] **Monitoring:** Sentry test (browser and server), UptimeRobot on the NEW domain, weekly health check, database size, AI spend limit and alerts.
- [ ] **Speed:** health check and load test on the real compute size; every main page fast on a slow phone connection.
- [ ] **Facts and wording:** RCSC facts (dates, fees, marks) confirmed and sourced, no invented rules, Dzongkha and Traditional Medicine checked by their experts, spelling and plain wording on every student page.
- [ ] **Clean-up before opening:** remove test accounts, test orders and test editors; remove the access code last; keep a backup copy of everything.

- [ ] **From Supabase's security e-mail (1 Jan 2027; founder: "Later"):** two-step login on the founder's Supabase account; Supabase -> Authentication -> turn on leaked-password protection. Do NOT turn on Supabase's own CAPTCHA or passkeys (the site is not built for them).

### 7. Final checks (Claude runs these, you watch)

- [ ] **Trim the old activity log once, just before launch (founder asked 21 Dec 2026 for a recommendation; decision: do NOT delete now).** `audit_logs` is 657 MB (265k lines, 15 Nov to 20 Dec). Only the admin Audit page reads it (latest 200 lines); nothing else depends on it. When the founder says "delete the old activity log": keep the last 30 days, tell the founder the space freed, never touch students' answers, marks or history. Not needed for speed (Supabase disk is 8 GB; compute upgrade waits until about 500 students).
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
6. **Merge only pull requests with a green check** (the "Checks" line on GitHub). Claude watches every build after a merge and tells you if it failed. Site out of date anyway? Vercel → Deployments → newest → Redeploy.
7. **Never share keys or passwords** (Supabase, Vercel, payment). Claude never needs them in chat.
8. **Keep `soma-reference` private** (it holds the Dzongkha books) and never delete it.
9. **One change at a time:** merge one PR, check the site, then the next.
10. **Editors:** remove an editor's access when they stop working with you (Admin → Editors → Remove).
11. **Back-ups:** with Supabase Pro, daily backups run automatically; before any big change Claude also keeps an undo
    file (as for the Dzongkha corrections). **Off-site nightly backup LIVE since 7 Dec 2026** (private repo
    `Soma-Backups`, database + logins + uploaded files, test-restored every night; docs/RESTORE_RUNBOOK.md). Keep the
    "Soma backup password" in the Passwords app forever: without it no backup can be opened. Never delete `Soma-Backups`.
    Before launch, one full restore drill into a throw-away project with Claude (runbook part D). **DONE 7 Dec 2026: passed (all tables and files identical); 4 restore problems found and fixed.**
12. **Recovery and safety (before launch), see docs/RECOVERY_PLAN.md:**
    - [ ] Password manager set up; master password on paper in a safe place.
    - [ ] Two-step login and printed recovery codes for Apple ID, main e-mail, GitHub, Vercel, Supabase, Anthropic.
    - [ ] Two-step login on the Merit Guide super-admin account (built 7 Dec 2026: Security page -> "Turn on two-step login"; codes in the iPhone Passwords app).
    - [ ] Apple ID Recovery Contact and a second recovery phone/e-mail.
    - [ ] A second trusted owner on GitHub, Vercel and Supabase.
    - [ ] Sealed envelope with where the codes are and who to call.
    - [ ] Weekly database export to a second place (Claude to build).
    - [ ] One practice restore into a throwaway Supabase project.

- [ ] (After all ME work) General Knowledge section for ME students: ~500 notes, web-checked, editor-verified (see HANDOVER 5 Dec 2026). Dictionary section cancelled.

- [x] Speed: `my_training` (training plan) was 888-1,203 ms vs the 600 ms limit. FIXED 7 Dec 2026 (phase 7): the practice pool is built in one pass; live now 181 ms (practice menu 27 ms). Supabase Pro is in place (database 491 MB of 8 GB).
