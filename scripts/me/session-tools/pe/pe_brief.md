# Brief: write ONE new PE batch (a full 100-question PE paper) for Merit Guide

Repo: /home/user/SOMA-PREPARATIONS- (branch claude/wizardly-albattani-a9o7v1; do NOT switch branches, do NOT commit, do NOT push,
do NOT write to the live database, do NOT edit any file except your own two scripts and your own chart PNGs).
Founder rule (30 Nov 2026): PE questions follow the real RCSC PE paper in format, style and marking. Founder rule (1 Dec 2026):
write the questions AND the answers yourself, look facts up on the web (official sources first), write in your OWN words, never copy
text from a site or book, keep a source (title + URL) for every real fact.
Never invent exam rules. Never commit RCSC PDFs. Never put the founder's personal details in web requests.

## Your batch
You get a batch number N and a set of themes (English passage topic, Dzongkha text type, real-data DI areas). Deliver:
1. `scripts/past-papers/new_pe_batchN.py`  - model it EXACTLY on `scripts/past-papers/new_pe_batch39.py` (read it fully first, and skim
   `new_pe_batch38.py`). Same helper `add(...)`, same BATCH = "pe-batch-N", same `_balance()` (correct answer at a seeded random
   position), same `check_batchN()` assertions (recompute EVERY number of every maths/DI question in python; the check must pass).
   Layout: 100 MCQs, 4 options, 1 mark each: ENGLISH 25 (passage 5 + grammar 5 + vocabulary 5 + synonyms 5 + antonyms 5),
   APTITUDE 25 (spread: ordering/ranking, percentages, series, analogies, word puzzles, logic puzzles, counting, fractions, ratio,
   directions, time, 2-3 general awareness, 1-2 figure series pictures), DATA INTERPRETATION 25 (mostly reading real-looking charts
   and tables: bar 5-7, line 5-6, tables 4-5, pie/scatter/distance-time, a few averages/statistics, choose-the-graph, 1-2 figure
   series), DZONGKHA 25 (all in Dzongkha, no English answers: 5 comprehension on ONE passage of your assigned text type, 5 synonyms,
   5 antonyms, 5 word usage, 5 grammar and spelling).
2. `scripts/past-papers/charts_batchN.py` - model on `charts_batch39.py` (matplotlib, same styling). Run it as
   `python3 -I scripts/past-papers/charts_batchN.py public/papers/soma` so the PNGs land in `public/papers/soma/bN-*.png`
   (look at how batch 39's questions reference their picture, e.g. the `fig`/image keyword in new_pe_batch31.py, and copy the pattern).
3. DI: at least 6 questions (2-3 charts/tables) must use REAL published Bhutan figures from your assigned DI area, each with the source
   printed on the chart and named in the explanation, as batches 29-31 did. Prefer official sources (National Statistics Bureau,
   ministries, RMA, WHO, World Bank, Kuensel reporting an official release). Use WebSearch/WebFetch. If a figure cannot be confirmed from
   a source, DO NOT use it; use an illustrative chart instead and say "illustrative". Do not reuse a chart topic or figure already in an
   earlier batch: `grep -il "<keyword>" scripts/past-papers/charts_batch*.py scripts/past-papers/new_pe_batch*.py`.
4. English passage: ~150-200 words, about your assigned topic, original wording, facts web-checked (source in a code comment).
5. Dzongkha: use the founder's books. Staged copy: `$S/dzref/` where S=/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad
   (dictionary.tagged.txt has [HON] honorific, [OPP] opposite, [SYN] synonym tags; grammar.txt). Tool:
   `S=... python3 scripts/me/session-tools/dzref.py dict <word>` / `gram <term>`. READ docs/DZONGKHA_REFERENCE.md first. Every Dzongkha item
   must be backed by the dictionary or grammar; cite the printed page in the explanation (like batch 31's "The Grammar of Dzongkha, ch. 4").
   If a point cannot be confirmed in the books, replace the item. A fluent Dzongkha speaker will still check them: note that in the report.
6. Every question needs an explanation, a topic, a difficulty (foundation/standard/advanced - the database accepts only these three) and, where it is a twin of a real BCSE question,
   `parent=(year, "stem prefix")` like batch 31 (use only parents that exist; pe_clash checks them).
7. No near-duplicates: against all live PE stems AND against the other new batches. Run
   `S=/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad python3 scripts/me/session-tools/pe/pe_clash.py N`
   (exact and last-line clashes, parent resolution, answer spread) and fix everything it reports; use `--words w1 w2` to test whether
   a word/phrase is already heavily used in live PE stems before you pick it. Aim for fresh vocabulary words, fresh synonyms/antonyms,
   fresh maths scenarios (do not reuse names/numbers from batches 25-40).
8. Quality over speed: re-derive every answer twice; the explanation must show the working. Check every option set has exactly one
   correct answer and 4 distinct options. Do not use "all of the above"/"none of the above" more than twice.
9. If a web search or fetch is refused by the platform's safety check, do not retry it with different wording; replace that item.

## When done, reply with a SHORT report (under 250 words): files written; that check_batchN() and pe_clash pass (paste the last lines);
list of the real DI figures with sources (title + URL); the Dzongkha text type and any Dzongkha item you are unsure of; anything not done.

## Lessons from the PE audit of 17 Dec 2026 (docs/PE_AUDIT_2026-12-17.md) - batches 41+ MUST follow these
- Exactly ONE defensible answer. Watch odd-one-out sets where another option also differs (e.g. 2, 3, 5, 9, 11: 2 is the only
  even prime AND 9 is the only non-prime), grammar items where two options are both acceptable English, and DI options that tie
  after rounding. For every item ask: "could a careful student argue for another option?" If yes, change the options.
- No "a"/"an" right before a blank whose options start with different sounds; write "a(n)" or reword.
- Every Dzongkha word in a stem, option or answer must be in the DDC dictionary (cite the page) - 15 earlier items used words
  that are not in it. Spell place names as the books do (e.g. Sherubtse ཤེས་རབ་རྩེ, Punakha སྤུ་ན་ཁ).
- Explanations must be correct in every detail (an earlier explanation said "since 2017" wrongly; one gloss was wrong).
- A chart must match its question exactly (one earlier question pointed to a wrong chart). Open/inspect every PNG you make.
- Real figures: one value per fact across the bank (the 2017 census total appears as both 735,553 and 727,145 in old items; if you
  use it, use 727,145 = PHCB 2017 de jure total, and say "de jure"). Use the newest official figure and give its year.
- No near-duplicates: besides pe_clash, grep a distinctive phrase of each new stem in the live stems file
  ($S/pestems_all.json, written by pe_clash) before keeping it.
- Nothing time-sensitive that will go out of date within a year (office-holders' names, "current" prices) unless dated in the stem.
