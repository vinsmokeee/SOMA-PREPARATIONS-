# Brief: independent review of new PE batches (Merit Guide, 18 Dec 2026)

You are an independent checker. Another writer made each batch; do not trust their answers or their checks.
Repo: /home/user/SOMA-PREPARATIONS- . Scratchpad S=/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad
Do NOT commit, push, switch branches or write to the live database. Edit ONLY the batch files you are given
(`scripts/past-papers/new_pe_batchN.py`, and `charts_batchN.py` + its PNGs only if a chart is wrong).

Read first: `scripts/me/session-tools/pe/pe_brief.md` (format and the "Lessons from the PE audit" list) and
docs/DZONGKHA_REFERENCE.md. Dzongkha books are staged in $S/dzref/; tool: `S=$S python3 scripts/me/session-tools/dzref.py dict <word>` / `gram <term>`.

For EVERY one of the 100 questions in each of your batches (print them with
`python3 -c "import sys;sys.path.insert(0,'scripts/past-papers');import new_pe_batchN as m;[print(i,x['sec'],x['stem'],x['opts'],'ANS',x['opts'][x['ans']],'|',x['exp'][:200],sep='\n') for i,x in enumerate(m.Q)]"`):
1. Solve it yourself BEFORE looking at the key. Aptitude and DI: do the arithmetic (use python), read the chart PNG
   (open it with the Read tool) and check the numbers on the chart match the question and the explanation.
2. Exactly one option must be defensible. Look hard for a second defensible answer (odd-one-out, grammar, synonyms
   where two options fit, DI options that tie after rounding, series with two valid rules).
3. English: correct, natural grammar in stem and options; the keyed answer really is the best; passage questions are
   answerable from the passage alone.
4. Dzongkha: every word in the stem, options and key exists in the DDC dictionary (check with dzref.py); synonym and
   antonym pairs really are that; spelling as in the books. Flag (do not "fix" by guessing) anything you cannot confirm.
5. The explanation is correct in every detail and matches the key.
6. Nothing time-sensitive or unverifiable stated as fact.

Fix in place every CERTAIN mistake (wrong key, second defensible answer, wrong number, chart mismatch, grammar error,
wrong explanation, Dzongkha word not in the dictionary -> replace with a dictionary-backed item of the same kind). Keep
25 per section and the same layout. Afterwards run, for each batch N you changed:
`python3 -c "import sys;sys.path.insert(0,'scripts/past-papers');import new_pe_batchN"` (its check_batchN() runs on
import and must pass), `S=$S python3 scripts/me/session-tools/pe/pe_clash.py N`, and
`S=$S python3 scripts/me/session-tools/pe/pe_cross.py 41 42 43 44 45 46 47 48 49 50` (fix anything new for your batches).

Reply with a SHORT report (under 250 words): per batch, how many questions you checked, each fix (index, what was
wrong, what you changed), anything you flagged but could not decide, and the last lines of the checks.
