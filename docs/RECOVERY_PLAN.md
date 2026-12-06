# Merit Guide: recovery plan (written 6 Dec 2026)

Plain-words plan for two things: (A) the website breaks, (B) the founder loses phone AND laptop.
Items marked **[to check]** were written from general knowledge of the services and must be confirmed on each
service's own settings page before we rely on them. Nothing here has been tested yet except where it says so.

## Where everything lives

| Thing | Where | Who can restore it |
|---|---|---|
| Website code | GitHub private repo `vinsmokeee/SOMA-PREPARATIONS-` | GitHub account |
| Website hosting | Vercel (redeploys from GitHub) | Vercel account |
| All data (questions, students, answers, payments) | Supabase project `ihmyqurrogrodtodxfef` | Supabase account |
| AI key and secrets | Vercel environment variables | Vercel account (a copy must be kept in the password manager) |
| AI credit | Anthropic account | Anthropic account |
| Domain and e-mail sender (after launch) | Registrar and e-mail service | Those accounts |
| Reference books (Dzongkha, Traditional Medicine) | Private repo `vinsmokeee/soma-reference` | GitHub account |

The code is safe as long as the GitHub account is safe. The data is safe as long as Supabase backups exist.
The real danger of losing both devices is **being locked out of the accounts**, not losing the data.

## A. The website breaks: what to do

1. **Bad update broke the site** (most common): in Vercel, open the project, Deployments, pick the last good
   one, "Promote to Production" / "Instant Rollback" **[to check the exact button name]**. Takes about a minute.
   Or tell Claude "revert the last merge"; Claude reverts it on GitHub and Vercel redeploys.
2. **Bad data change** (questions or settings wrongly changed): before big data changes Claude keeps an undo file
   (done for the Dzongkha and ME audit corrections: `docs/me-audit-2026-12/fixes_applied.json` holds old and new
   text of all 1,149 changes). Claude applies the old text back.
3. **Data lost or damaged:** Supabase Pro keeps daily backups for 7 days. Dashboard, Database, Backups, restore
   the day before the damage. **A restore also removes everything students did since that backup**, so it is the
   last choice, and Claude must be asked first.
4. **Supabase or Vercel itself is down:** nothing to fix; check their status pages (status.supabase.com,
   vercel-status.com) and wait. Tell students on WhatsApp.
5. **Database full or very slow:** weekly health check tells the founder; fix is the bigger machine (see
   LAUNCH_CHECKLIST, April load test).
6. **AI stops working:** most likely Anthropic credit ran out. The admin AI-spend page shows funds left; add
   money in the Anthropic console, then record it on the page.
7. **Site shows an error for students after a merge:** check the Vercel status of the new commit (Claude does this
   after each merge) and roll back first, investigate second.

## B. Losing phone and laptop

What protects you: the accounts, not the devices. Do these **before launch** (put ticks in LAUNCH_CHECKLIST).

1. **Password manager** (for example Bitwarden, free; or Apple Passwords with iCloud). One master password the
   founder remembers, written once on paper and kept in a safe place at home. Every account below goes in it.
2. **Two-step login on every account, with recovery codes saved.** Accounts: Apple ID, the main e-mail, GitHub,
   Vercel, Supabase, Anthropic, domain registrar, e-mail sender service, T Bank (bank's own rules).
   When each service shows "recovery codes" or "backup codes", **print them or write them on paper** and keep
   the paper in the same safe place. Do NOT keep them only in the phone.
3. **Apple ID recovery:** add a trusted second phone number (a family member) and set a **Recovery Contact** and
   a **Legacy Contact** in the iPhone settings **[to check wording]**. Without this, a lost iPhone plus lost
   laptop can lock the founder out of everything linked to the Apple ID.
4. **Main e-mail is the master key** (password resets go there). Give it a second recovery e-mail and a recovery
   phone that is NOT the same phone.
5. **A second owner you trust** (partner, family member or co-founder) on GitHub (organisation owner),
   Vercel (team owner) and Supabase (organisation owner) **[to check each service's invite steps]**. If one
   person is locked out, the other can still act. Use their own login, never share passwords.
6. **A sealed "if something happens" envelope** kept by a trusted person: where the paper with the master password
   and recovery codes is, and who to call. Update it when anything important changes.
7. **Work from a new device:** buy or borrow any phone or laptop, install the password manager, log in with the
   master password, use a recovery code for the two-step step. Then GitHub, Vercel and Supabase all work again.
   Claude Code sessions can continue from any browser once GitHub and Claude are logged in.
8. **Lost device right now:** Find My on iPhone, lock/erase the device, then change the passwords of the e-mail
   and the accounts above, and sign out all sessions (each service has "sign out everywhere").

## C. Extra safety copies (recommended, not built yet)

- **Weekly database export** to a second private place (for example a private file store or a second GitHub repo),
  because Supabase keeps only 7 days. Claude can build a scheduled export of the questions and the settings
  (not student passwords) and ask the founder before storing anything about students.
- **Point-in-time recovery** (Supabase paid add-on) restores to any minute, not just once a day; worth
  considering once real students and payments exist **[price to check]**.
- **Write down the secrets list**: names (not values) of the Vercel environment variables, so a rebuilt project
  can be configured. The names are in `docs/ENVIRONMENT.md`; the values stay only in the password manager.
- **Practice once before launch**: restore a backup into a throwaway Supabase project and confirm the site works
  against it. Until this is done, "we can recover" is a belief, not a fact.

## D. Security basics for the live site (already in place or on the checklist)

- Students cannot read the question tables directly (database rules, tested with `npm run test:db`).
- Staff actions are permission-checked and written to the audit log.
- Keys live only in Vercel and are never committed to GitHub.
- Site is private by access code until launch. The Supabase spend cap is on.
- Still to do at launch: custom domain with HTTPS, own e-mail sender, terms and privacy approved, remove test
  accounts, a final read-through of the permission rules.
