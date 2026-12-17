# PE question bank audit (17 Dec 2026)

Founder asked: "Check quality and mistakes" of the PE bank (4,531 questions).

1. `export_pe.py` exports every PE question (not archived/rejected) to `bank.jsonl` (run from a scratch folder).
2. `../audit/autocheck.py` (ME audit script) runs the automatic checks -> `auto_findings.json`.
3. Chunks of 110 (Data Interpretation, charts opened by the reviewer) / 175 (others), passage groups kept together;
   current affairs as two chunks with the story title/summary/notes. Reviewers followed `BRIEF.md` / `BRIEF_CA.md`.
4. `merge.py` -> `flags.json` (every non-ok verdict).
5. Live changes: `fixes.json` -> `run.sql` (guarded replace, version bump; dry run first), `img.sql`, `an.sql`
   (a/an), `flag.sql` (54 non-CA questions flagged for editors), `flag_ca.sql` (112 current-affairs questions flagged).
Report: docs/PE_AUDIT_2026-12-17.md.
