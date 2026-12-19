# Brief: Occupational Therapy Technical Paper III modules (Merit Guide, BCSE exam prep for Bhutan)

You are writing Python "batch modules" that load real RCSC (Royal Civil Service Commission, Bhutan) past papers for
the new Merit Guide subject **Occupational Therapy** (SPECIALISATION = "occupational-therapy"), Technical Paper III,
Subject Specialisation Paper. This is REHABILITATION occupational therapy (paediatrics, sensory integration, hand therapy,
splinting, stroke/neuro rehab, mental health, CBR). It is NOT "OT Technology" (operation theatre). Questions load as
drafts that a human editor and the founder check before publishing. Do NOT touch the live database, git, or any file
outside the ones named.

## Files
- Repo: `/home/user/SOMA-PREPARATIONS-`
- Paper text (pdftotext -layout): `/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/occ/txt/<year>.txt`
  for 2022, 2021, 2020, 2018. PDFs: `.../scratchpad/occ/pdf/<year>.pdf` (look at the PDF pages when text is garbled).
- 2019: there is NO PDF. Its full content (all questions, options, keys, answers) is in the existing module
  `scripts/me/me_technical3_ottech_2019.py` (built for the wrong subject and re-marked to another layout; its docstring
  records the ORIGINAL printed marks).
- Helpers: `scripts/me/technical3_common.py` (saq, case, mcqs, new_mcq, STANDARD). Builder: `scripts/me/build_me_questions.py`
  (reads module-level `UNCERTAIN` and `REPEATS`).
- Finished examples to copy the style from (read one fully first): `scripts/me/me_technical3_fishery_2023.py` (latest
  year, ADDS_TO_PAPER False), `scripts/me/me_technical3_pharmacy_2022.py` (older year with REPEATS),
  `scripts/me/me_technical3_audiology_2022.py` (short answers with parts a/b).
- Write: `scripts/me/me_technical3_occtherapy_<year>.py`, then build it:
  `cd /home/user/SOMA-PREPARATIONS- && python3 -I scripts/me/build_me_questions.py scripts/me/me_technical3_occtherapy_<year>.py supabase/data/me_technical3_occtherapy_<year>.sql`
  The build must succeed (it asserts marks etc.). Fix and rebuild until it does.

## Module header
```
BATCH = "ME Paper III (Technical, Occupational Therapy): BCSE <year>, batch 1"
GROUP_TAG = "occth<year>"
PAPER = "me-technical-3"; SUBJECT = "subject-specialisation"; SPECIALISATION = "occupational-therapy"
ADDS_TO_PAPER = True        # False ONLY in the 2022 module (2022 is the latest paper and sets the layout)
MIN_WORDS = 0
SOURCE = {"title": "BCSE <year> Main Examination, Technical Paper III, Occupational Therapy", "year": <year>, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
  (The 2020 exam was held on 27 Feb 2021 but is the BCSE 2020 paper: use year 2020. The 2019 exam: 13 Oct 2019.)
TOPIC = "Occupational Therapy"
PATTERN = STANDARD
```
Docstring: what the paper is (note RCSC lists it as "Occupational Technology" but the paper is headed Occupational
Therapy), every re-layout, every MCQ replaced and why, every repeat left out, and the line
"Answer keys and model answers were written by Claude: an occupational therapist must check them before publishing."

## Layout (every year 2018-2022 already has this layout; PATTERN = STANDARD)
- Section A Part I: 30 MCQs x 1 mark (4 options a-d).
- Section A Part II: 4 short answer questions x 5 marks (`saq`, marks=5). Use parts a)/b) with marks in the stem and key
  points starting "a) " / "b) " only when a question has printed parts.
- Section B: two case studies of 50 marks each (`case`); students answer ONE. The papers print many small questions per
  case (up to 18, of 1-10 marks). Group them into about 5-8 items, each item = consecutive printed questions whose
  marks add up (e.g. "1. ... (1 mark)\n2. ... (1 mark)\n3. ... (2 marks)" as one 4-mark item), keeping the printed
  numbering and printed sub-marks inside the item text. IMPORTANT: `case()` appends " (N marks)" with the item total
  itself, so the item text must NOT end with its own total marks (printed sub-marks of the grouped questions inside the
  text are fine, but if an item is a single printed question, drop its trailing "(N marks)"). Items of a case must add
  up to EXACTLY 50. If printed marks do not add to 50, re-mark sensibly and say so.
- Copy question text exactly as printed (fix obvious OCR breaks; keep RCSC wording; note typos in the docstring).
- Patient names in cases are fictional exam names: keep them.

## Answers
- Write the answer key + one-line explanation for every MCQ, and for every SAQ/case item: key points with marks (adding
  up to the item's marks) and a full model answer at the level of a good occupational therapy graduate. Your own words -
  never copy text from websites or books.
- Check facts on the web (WebSearch / WebFetch) whenever you are not certain: prefer standard sources - AOTA
  (Occupational Therapy Practice Framework, OTPF-4), WFOT, WHO (ICF, stroke, CBR guidelines), AHA 2020 CPR guidelines,
  DSM-5 criteria, standard OT/rehab textbook facts (Pedretti, Case-Smith, Willard & Spackman, Brunnstrom, Rood, Bobath,
  PNF, sensory integration - Ayres, Dunn), developmental milestones (e.g. CDC), anatomy (Gray's). Record the source
  (title + URL) in the item's issues / the MCQ explanation as the examples do.
- An MCQ whose answer you cannot confirm, that has two defensible answers, no correct option, garbled options, or an
  outdated fact: leave it OUT of KEY and add a `new_mcq` of the same kind and topic (so the paper still has 30 MCQs).
- Bhutan-specific facts you cannot confirm: do not invent; answer generally, and list the key in
  `UNCERTAIN = [...]` (module-level list; may be empty). Uncertain ones are flagged for the expert.
- Questions that need a drawing/ diagram ("illustrate", circle of Willis, tracts): add `issues=DRAW` (define DRAW like
  the examples).
- Figures printed in the paper that are needed to answer: crop them (pdftoppm -r 150 -f N -l N -png, then PIL crop) to
  `public/papers/me/tech3-occth-<year>-<short-name>.png` and pass `image="/papers/me/tech3-occth-<year>-<short-name>.png"`.

## Repeats (a question is never loaded twice)
- Newer years: 2022 > 2021 > 2020 > 2019 > 2018. Before writing a year, compare every MCQ, short answer and case question
  with every NEWER year (txt files; for 2019 use the ottech_2019 module's text). Example: the 2018 Case II (stroke,
  circle of Willis, MMT grades, neuroplasticity, OT rehab plan) looks very like the 2019 Case II - check item by item.
- If a question is the same as in a newer year (small wording changes allowed), leave it OUT and record it in
  `REPEATS = [("<first ~60 characters of the NEWER year's question text, exactly as it appears in that year's module stem>", "<newer year>", "<this year> MCQ 7"), ...]`.
  For MCQs: if the newer question differs in a way that changes the answer, it is not a repeat.
  The prefix is matched with strpos against the newer year's loaded stem, so copy it exactly (no line breaks; for a
  case question the stem starts with the case text, so use a distinctive phrase from the question itself).
- Refill to 30 MCQs with `new_mcq` (marked new). Short answers that repeat are left out (the paper then has fewer).
- A case must total exactly 50. If repeats leave a case short: re-mark remaining items to 50 if at least about 30 marks of
  real content remain; otherwise add new items (new=True, same group) to reach 50, and say so.

## New MCQs (new_mcq)
Same style and difficulty as the RCSC OT MCQs: anatomy/kinesiology of the upper limb, neuro rehab (stroke, SCI, TBI),
paediatrics and development, sensory integration, cerebral palsy, splinting and hand therapy, psychiatry/mental health
OT, ADL and assistive devices, frames of reference, activity analysis, CPR/first aid. No near-duplicates of any real
question in ANY OT year or of each other.

## Finish
Report back (short): MCQs real/replaced/new, SAQs, case items and marks, repeats left out (with REPEATS lines), UNCERTAIN
keys, figures cropped, and the build's last line. Do not commit.
