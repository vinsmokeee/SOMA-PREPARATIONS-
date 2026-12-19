# Brief: Fishery Science Technical Paper III modules (Merit Guide, BCSE exam prep for Bhutan)

You are writing Python "batch modules" that load real RCSC (Royal Civil Service Commission, Bhutan) past papers for
the new Merit Guide subject **Fishery Science** (SPECIALISATION = "fishery") (Technical Paper III, Subject Specialisation Paper). Questions load as drafts that a
human editor and the founder check before publishing. Do NOT touch the live database, git, or any file outside the ones named.

## Files
- Repo: `/home/user/SOMA-PREPARATIONS-`
- Paper text (pdftotext -layout): `/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/fish/txt/<year>.txt`
- Paper PDFs: `.../scratchpad/fish/pdf/<year>.pdf` 
  Always look at the PDF pages too when the text is garbled (tables, structures, symbols).
- Template to copy (read it fully first): `scripts/me/me_technical3_optometry_2023.py` and the helpers `scripts/me/technical3_common.py`.
- Write: `scripts/me/me_technical3_fishery_<year>.py`, then build it:
  `cd /home/user/SOMA-PREPARATIONS- && python3 -I scripts/me/build_me_questions.py scripts/me/me_technical3_fishery_<year>.py supabase/data/me_technical3_fishery_<year>.sql`
  The build must succeed (it asserts marks etc.). Fix and rebuild until it does.

## Module header (exactly like the template)
```
BATCH = "ME Paper III (Technical, Fishery Science): BCSE <year>, batch 1"
GROUP_TAG = "fish<year>"
PAPER = "me-technical-3"; SUBJECT = "subject-specialisation"; SPECIALISATION = "fishery"
ADDS_TO_PAPER = True        # False ONLY in the 2023 module (2023 is the latest Fishery paper and sets the layout)
MIN_WORDS = 0
SOURCE = {"title": "BCSE <year> Main Examination, Technical Paper III, Fishery Science", "year": <year>, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
  (The 2020 exam was held on 27 Feb 2021 but is the BCSE 2020 paper: use year 2020.)
  (2012 is a SCAN with no text: read pdf/2012.pdf page by page with the Read tool, `pages` parameter.)
TOPIC = "Fishery Science"
PATTERN = STANDARD
```
Docstring: what the paper is, every re-layout you made, every MCQ you replaced and why, every repeat left out, and the line
"Answer keys and model answers were written by Claude: a fisheries expert must check them before publishing."

## Layout (latest RCSC layout = 2023; every year uses PATTERN = STANDARD)
- Section A Part I: 30 MCQs x 1 mark (4 options a-d).
- Section A Part II: 4 short answer questions x 5 marks (`saq`, marks=5) = 20 marks. 2023 and 2019 already have 4 x 5
  (2023's instruction line says "5 questions, 4 marks each" but the printed questions are 4 x 5: follow the questions).
  Other years: regroup into exactly 4 questions of 5 marks, keeping all printed content where possible:
  2020 has 3 (Q1 "short notes 5 x 2 marks" = 10 -> split into two 5-mark questions); 2012 has 3 totalling 20; 2011 has
  Q1 (define any 3 of 4 terms, 2x3=6), Q2 (short notes on any 3 of 6, 3x3=9), Q3 (5) -> make 4 x 5 sensibly
  (e.g. Q1 -> 5 marks, Q2 split into two 5-mark questions, Q3 5), re-marking and saying so in the docstring.
  Use parts a)/b) with marks in the stem and key points starting "a) " / "b) " when a question has parts (the builder
  splits them; parts of one question share one group). "Any 3 of" choices: ask for all items you keep, or keep the
  choice wording, and say what you did.
- Section B: case studies of 50 marks each (`case`); students answer ONE. Group a case's small questions into about 4-6
  items (like the template), each item's marks = sum of its printed sub-marks, and the items of a case must add up to
  EXACTLY 50. If printed marks do not add to 50, re-mark sensibly and say so in the docstring. Keep both cases.
- Copy the question text exactly as printed (you may fix obvious OCR breaks/hyphenation; keep the RCSC wording, typos noted in the docstring).

## Answers (the founder: "seek help from anywhere you can and write answers")
- Write the answer key + one-line explanation for every MCQ, and for every SAQ/case item: key points with marks (adding up
  to the item's marks) and a full model answer at the level a good Bhutanese fisheries science graduate would write. Your own words -
  never copy text from websites or books.
- Check facts on the web (WebSearch / WebFetch) whenever you are not certain: prefer official and standard sources -
  FAO (fisheries and aquaculture, Code of Conduct for Responsible Fisheries), WorldFish, textbook facts
  (fish biology, limnology, aquaculture, fish nutrition/diseases, fishing gear, processing), Bhutan's Department of
  Livestock / National Research and Development Centre for Aquaculture and National Centre for Riverine and Lake
  Fisheries, Forest and Nature Conservation Act/Rules for fishing in Bhutan, only where confirmed.
- An MCQ whose answer you cannot confirm, that has two defensible answers, no correct option, garbled options, or an
  outdated fact: leave it OUT of KEY and add a `new_mcq` of the same kind and topic (so the paper still has 30 MCQs).
  Explain in the docstring.
- Bhutan-specific facts you cannot confirm (services, hospital names, local numbers): do not invent. Write the answer
  generally ("as per the current Bhutan guideline...") or leave that fact out, and list the question key in
  `UNCERTAIN = ["M5", "C1Q3", ...]` (module-level list; may be empty). Uncertain ones will be flagged for the expert.
- Questions that need a drawing/ flow chart/ graph: add `issues=DRAW` (define DRAW like the template).
- Figures printed in the paper (structures, tables needed to answer): crop them from the PDF (pdftoppm -r 150 -f N -l N
  -png, then PIL crop) to `public/papers/me/tech3-fish-<year>-<short-name>.png` and pass `image="/papers/me/tech3-fish-<year>-<short-name>.png"`.
  Tables that are plain text can stay as text in the stem instead.

## Repeats (RCSC repeats questions across years; a question is never loaded twice)
- Before writing a year, compare its questions with every NEWER Fishery year's paper text (the txt files).
  Newer years: 2023 > 2020 > 2019 > 2012 > 2011. RCSC repeats questions (e.g. "Explain the principle of aquaculture"
  is in 2019 and 2023; the hatchery "daily routine" case is in 2019 and 2023): check every MCQ, short answer and case
  question.
- If a question (MCQ, SAQ or a case question) is the same question as in a newer year (same question even with small
  wording changes), leave it OUT of this module and record it in
  `REPEATS = [("<first ~60 characters of the NEWER year's question text, exactly as printed there>", "<newer year>", "<this year> MCQ 7"), ...]`.
  For MCQs only: if the newer question differs in a way that changes the answer, it is not a repeat.
- Then fill the paper back up to 30 MCQs with `new_mcq` (marked new) so every year still offers a full 30.
  (Short answers/cases that repeat are simply left out; say so in the docstring.)

## New MCQs (new_mcq)
Same style and difficulty as RCSC fishery MCQs: fish biology and taxonomy, limnology and water quality, carp and
trout culture, breeding and hatchery, fish nutrition and feeds, fish diseases, fishing gear and methods, capture
fisheries and management, processing and preservation, aquatic ecology and conservation, Bhutan fisheries only where
facts are confirmed.
No near-duplicates of any real question in ANY Fishery year or of each other.

## Finish
Report back (short): for each year - MCQs real/replaced/new, SAQs, case items and marks, repeats left out, UNCERTAIN keys,
figures cropped, and that the build succeeded (paste the build's last line). Do not commit.

## Extra (Fishery)
- Text files: txt/2023.txt, txt/2020.txt, txt/2019.txt, txt/2011.txt (2012: pdf/2012.pdf scan only; pdf/<year>.pdf for all).
- Tables, maps or figures printed in the paper that are needed to answer: crop them (see Answers section above).
- The builder now reads module-level `UNCERTAIN` and `REPEATS` lists (see scripts/me/build_me_questions.py).
- Finished examples to copy the style from: scripts/me/me_technical3_pharmacy_2023.py (latest, ADDS_TO_PAPER False) and
  scripts/me/me_technical3_pharmacy_2022.py (older year with REPEATS); scripts/me/me_technical3_audiology_2022.py (parts a/b in
  short answers).
- A case must total exactly 50 marks in a mock. If repeats leave a case short, re-mark the remaining items to 50 if at
  least about 30 marks of real content remain; otherwise merge leftover real items with another case's leftovers, or add
  ONE new item (new=True, same group) to reach 50, and say so. Never leave a case under or over 50.
