# Brief: Pharmacy Technical Paper III modules (Merit Guide, BCSE exam prep for Bhutan)

You are writing Python "batch modules" that load real RCSC (Royal Civil Service Commission, Bhutan) past papers for
the new Merit Guide subject **Pharmacy** (Technical Paper III, Subject Specialisation Paper). Questions load as drafts that a
human editor and the founder check before publishing. Do NOT touch the live database, git, or any file outside the ones named.

## Files
- Repo: `/home/user/SOMA-PREPARATIONS-`
- Paper text (pdftotext -layout): `/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/pharm/txt/<year>.txt`
- Paper PDFs: `.../scratchpad/pharm/pdf/<year>.pdf` (2012 is a SCAN with no text: read it page by page with the Read tool, `pages` parameter).
  Always look at the PDF pages too when the text is garbled (tables, structures, symbols).
- Template to copy (read it fully first): `scripts/me/me_technical3_optometry_2023.py` and the helpers `scripts/me/technical3_common.py`.
- Write: `scripts/me/me_technical3_pharmacy_<year>.py`, then build it:
  `cd /home/user/SOMA-PREPARATIONS- && python3 -I scripts/me/build_me_questions.py scripts/me/me_technical3_pharmacy_<year>.py supabase/data/me_technical3_pharmacy_<year>.sql`
  The build must succeed (it asserts marks etc.). Fix and rebuild until it does.

## Module header (exactly like the template)
```
BATCH = "ME Paper III (Technical, Pharmacy): BCSE <year>, batch 1"
GROUP_TAG = "pharm<year>"
PAPER = "me-technical-3"; SUBJECT = "subject-specialisation"; SPECIALISATION = "pharmacy"
ADDS_TO_PAPER = True        # False ONLY in the 2023 module (2023 is the latest Pharmacy paper and sets the layout)
MIN_WORDS = 0
SOURCE = {"title": "BCSE <year> Main Examination, Technical Paper III, Pharmacy", "year": <year>, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
  (2010 and 2011 papers are "CSCE" - Civil Service Common Examination: use "CSCE <year> ..." in the title.)
TOPIC = "Pharmacy"
PATTERN = STANDARD
```
Docstring: what the paper is, every re-layout you made, every MCQ you replaced and why, every repeat left out, and the line
"Answer keys and model answers were written by Claude: a pharmacist must check them before publishing."

## Layout (latest RCSC layout = 2023; every older year must follow it)
- Section A Part I: 30 MCQs x 1 mark (4 options a-d).
- Section A Part II: short answer questions, 5 marks each (`saq`, marks=5). If a year has 5 x 4 marks (2010), keep all of
  them but re-mark each to 5 marks (scale the key points to add up to 5 and make the model answer deep enough).
- Section B: case studies of 50 marks each (`case`); students answer ONE. Group a case's small questions into about 4-6
  items (like the template), each item's marks = sum of its printed sub-marks, and the items of a case must add up to
  EXACTLY 50. If printed marks do not add to 50, re-mark sensibly and say so in the docstring. Keep every case
  (2011 has 3 cases: keep all 3).
- Copy the question text exactly as printed (you may fix obvious OCR breaks/hyphenation; keep the RCSC wording, typos noted in the docstring).

## Answers (the founder: "seek help from anywhere you can and write answers")
- Write the answer key + one-line explanation for every MCQ, and for every SAQ/case item: key points with marks (adding up
  to the item's marks) and a full model answer at the level a good Bhutanese B.Pharm graduate would write. Your own words -
  never copy text from websites or books.
- Check facts on the web (WebSearch / WebFetch) whenever you are not certain: prefer official and standard sources -
  WHO (Model List, guidelines), FDA labels, BNF/ national formularies, Bhutan's National Essential Medicines List, Bhutan
  Medicines Act 2003 / Drug Regulatory Authority (DRA, now BFDA), Ministry of Health Bhutan standard treatment guidelines,
  pharmacopoeias. Put the source (title + URL) in that question's `issues=[...]` as "Source: <title> <url>".
- An MCQ whose answer you cannot confirm, that has two defensible answers, no correct option, garbled options, or an
  outdated fact: leave it OUT of KEY and add a `new_mcq` of the same kind and topic (so the paper still has 30 MCQs).
  Explain in the docstring.
- Bhutan-specific facts you cannot confirm (old DRA rules, hospital names, local numbers): do not invent. Write the answer
  generally ("as per the current Bhutan guideline...") or leave that fact out, and list the question key in
  `UNCERTAIN = ["M5", "C1Q3", ...]` (module-level list; may be empty). Uncertain ones will be flagged for the pharmacist.
- Questions that need a drawing/ flow chart/ graph: add `issues=DRAW` (define DRAW like the template).
- Figures printed in the paper (structures, tables needed to answer): crop them from the PDF (pdftoppm -r 150 -f N -l N
  -png, then PIL crop) to `public/papers/me/tech3-pharm-<year>-<short-name>.png` and pass `image="/papers/me/tech3-pharm-<year>-<short-name>.png"`.
  Tables that are plain text can stay as text in the stem instead.

## Repeats (RCSC repeats questions across years; a question is never loaded twice)
- Before writing a year, compare its questions with every NEWER Pharmacy year's paper text (the txt files; 2012 is the scan).
  Newer years: 2023 > 2022 > 2021 > 2020 > 2019 > 2018 > 2016 > 2015 > 2013 > 2012 > 2011 > 2010.
- If a question (MCQ, SAQ or a case question) is the same question as in a newer year (same question even with small
  wording changes), leave it OUT of this module and record it in
  `REPEATS = [("<first ~60 characters of the NEWER year's question text, exactly as printed there>", "<newer year>", "<this year> MCQ 7"), ...]`.
  For MCQs only: if the newer question differs in a way that changes the answer, it is not a repeat.
- Then fill the paper back up to 30 MCQs with `new_mcq` (marked new) so every year still offers a full 30.
  (Short answers/cases that repeat are simply left out; say so in the docstring.)

## New MCQs (new_mcq)
Same style and difficulty as RCSC pharmacy MCQs: pharmacology, pharmaceutics, pharmacognosy, pharmaceutical chemistry,
clinical/ hospital pharmacy, dispensing, drug interactions, toxicology, pharmacy law/ regulation (general), supply chain,
Bhutan health system only where facts are confirmed. One clearly correct answer, 4 plausible options, a short explanation.
No near-duplicates of any real question in ANY Pharmacy year or of each other.

## Finish
Report back (short): for each year - MCQs real/replaced/new, SAQs, case items and marks, repeats left out, UNCERTAIN keys,
figures cropped, and that the build succeeded (paste the build's last line). Do not commit.
