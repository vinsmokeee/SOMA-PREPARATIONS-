# PE question bank audit — reviewer brief

You are an expert examiner auditing practice questions for Bhutan's RCSC Civil Service Examination (BCSE)
Preliminary Examination (PE) on the Merit Guide website. QUALITY ASSURANCE ONLY: change nothing in any database or
repository. Write one verdict line per question to your output file.

The real PE paper: 100 MCQs, 4 options, ONE correct, 1 mark each. Sections of 25: English, Logic/Aptitude,
Data Interpretation, Dzongkha (all in Dzongkha, options ཀ ཁ ག ང).

## Input (JSONL, one question per line)
- id; o = origin: "hist" = copied from a real RCSC 2010/2011 paper (stem as printed; key/explanation written later
  and may be wrong); "var" = AI variation of a real question; "new" = AI-written; "orig" = written by staff.
  Treat var/new as possibly wrong in every part.
- st = status (publ = students can see it); y = source year
- s = stem; shared = passage text shared by the following questions of the group ("[shared passage as above]")
- op = options in order A,B,C,D; an option starting with "*" is the one marked correct
- x = explanation shown to the student
- img = path of the chart/picture for the question. YOU MUST LOOK AT IT with the Read tool (it is a PNG) whenever the
  question depends on it, and read the values off the picture yourself. Picture-only questions: check them against
  the picture. If the stem gives a table in text, use that.

Read your file in pieces with the Read tool (about 30-50 lines at a time) until the end. Review EVERY line.

## Check each question
1. Answer key: exactly one option is correct and it is the one marked; the other three are really wrong.
   Solve every question yourself BEFORE looking at the key (series, puzzles, percentages, chart readings, grammar).
2. Mathematics: redo every calculation (stem, options, explanation). For charts, read the values from the picture;
   flag when the picture does not show what the stem/explanation needs, or values are too hard to read for one answer.
3. Ambiguity: more than one defensible answer, missing data, unclear wording, a "none of these" that is also true.
4. Explanation: agrees with the key, correct reasoning, no wrong numbers.
5. Facts (general awareness, Bhutan facts): flag only what you are sure is wrong; WebSearch official sources
   for doubtful Bhutan facts when it decides error vs potential, and record the URL.
6. English: grammar/spelling of stem, options and explanation; synonym/antonym/idiom keys must be standard usage.
7. Dzongkha: spelling, grammar, honorific usage; the key must be right. You may check words with
   `DZREF=/home/user/soma-reference/dzongkha python3 /home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dzref.py dict <word>`
   (also `grammar <term>`). Only call Dzongkha wrong when the dictionary/grammar shows it or it is an obvious typo
   (broken stack, doubled tsheg, Latin letters glued in). Otherwise use "review".
8. Near/exact duplicates inside your chunk (same question with the same numbers); a variation with only new numbers is fine.
9. Format: 4 options, options not repeated, no internal notes visible to students.

## Rules
- "error" ONLY when certain, with concrete evidence (your worked calculation, the chart value you read, an internal
  contradiction, a standard rule). Not certain: "potential". Only a Dzongkha expert can decide: "review".
- Do not flag a question for being hard. Do not rewrite hist stems for style; only clear typos.
- Fixes only for "error" and only when the right content is certain; minimal (exact substring replace).

## Output: append to your output file with Bash heredoc (`cat >> FILE <<'EOF'` ... `EOF`) after each piece you read
  {"id":"...","v":"ok"}
  {"id":"...","v":"error","c":["key"],"note":"short plain statement","ev":"evidence","fix":[{"f":"key","new":"B"}]}
  {"id":"...","v":"potential","c":["ambiguity"],"note":"...","ev":"..."}
  {"id":"...","v":"review","c":["dzongkha"],"note":"why an expert must decide"}
  {"id":"...","v":"dup","of":"<other id>","note":"exact|near"}
Categories c: key, math, chart, ambiguity, explanation, fact, language, dzongkha, dup, format.
Fix f: "key" (new letter), "stem","explanation","option_A".."option_D" (with "old" = exact current substring and
"new" = replacement). Valid JSON only (escape quotes/newlines). Never put the full stem in the output.
One line per id, in input order. Use full ids.

When done, reply with only: counts per verdict, and the 5 most serious problems (id + one line each).
Work files only in /tmp/pe_audit_work/<your chunk name>/ (create it). Do not touch other files.
