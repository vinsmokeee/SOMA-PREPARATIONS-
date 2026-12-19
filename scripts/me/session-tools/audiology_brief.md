# Brief: Audiology and Speech Language Pathology Technical Paper III modules (Merit Guide, BCSE exam prep for Bhutan)

You are writing Python "batch modules" that load real RCSC (Royal Civil Service Commission, Bhutan) past papers for
the new Merit Guide subject **Audiology and Speech Language Pathology** (SPECIALISATION = "audiology") (Technical Paper III, Subject Specialisation Paper). Questions load as drafts that a
human editor and the founder check before publishing. Do NOT touch the live database, git, or any file outside the ones named.

## Files
- Repo: `/home/user/SOMA-PREPARATIONS-`
- Paper text (pdftotext -layout): `/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/aud/txt/<year>.txt`
- Paper PDFs: `.../scratchpad/aud/pdf/<year>.pdf` 
  Always look at the PDF pages too when the text is garbled (tables, structures, symbols).
- Template to copy (read it fully first): `scripts/me/me_technical3_optometry_2023.py` and the helpers `scripts/me/technical3_common.py`.
- Write: `scripts/me/me_technical3_audiology_<year>.py`, then build it:
  `cd /home/user/SOMA-PREPARATIONS- && python3 -I scripts/me/build_me_questions.py scripts/me/me_technical3_audiology_<year>.py supabase/data/me_technical3_audiology_<year>.sql`
  The build must succeed (it asserts marks etc.). Fix and rebuild until it does.

## Module header (exactly like the template)
```
BATCH = "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE <year>, batch 1"
GROUP_TAG = "aud<year>"
PAPER = "me-technical-3"; SUBJECT = "subject-specialisation"; SPECIALISATION = "audiology"
ADDS_TO_PAPER = True        # False ONLY in the 2022 module (2022 is the latest Audiology paper and sets the layout)
MIN_WORDS = 0
SOURCE = {"title": "BCSE <year> Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": <year>, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
  (The 2020 exam was held on 27 Feb 2021 but is the BCSE 2020 paper: use year 2020.)
TOPIC = "Audiology and Speech Language Pathology"
PATTERN = STANDARD
```
Docstring: what the paper is, every re-layout you made, every MCQ you replaced and why, every repeat left out, and the line
"Answer keys and model answers were written by Claude: an audiologist / speech-language pathologist must check them before publishing."

## Layout (latest RCSC layout = 2022; every year uses PATTERN = STANDARD)
- Section A Part I: 30 MCQs x 1 mark (4 options a-d).
- Section A Part II: 4 short answer questions x 5 marks (`saq`, marks=5) = 20 marks. 2019-2021 already have 4 x 5.
  2022 has 6 short answers (5, 5, 3, 3, 3, 1 marks = 20): keep Q1 and Q2 as 5-mark questions; make Q3 (NIHL, 3) + Q4
  (otosclerosis, 3) ONE 5-mark question with parts a) (3 marks) and b) (2 marks), and Q5 (functional hearing loss, 3) +
  Q6 (shadow curve, 1) ONE 5-mark question with parts a) (4 marks) and b) (1 mark). Put the part marks in the stem as
  "a) ... (3 marks)" and start each key point with "a) " / "b) " so the builder splits the parts (see how the builder's
  expand() reads parts, and copy a module that uses parts, e.g. grep -l 'a) ' scripts/me/me_technical3_*_2023.py).
  If parts are awkward, a single 5-mark question whose key points cover both is acceptable. Say what you did.
- Section B: case studies of 50 marks each (`case`); students answer ONE. Group a case's small questions into about 4-6
  items (like the template), each item's marks = sum of its printed sub-marks, and the items of a case must add up to
  EXACTLY 50. If printed marks do not add to 50, re-mark sensibly and say so in the docstring. Keep both cases.
- Copy the question text exactly as printed (you may fix obvious OCR breaks/hyphenation; keep the RCSC wording, typos noted in the docstring).

## Answers (the founder: "seek help from anywhere you can and write answers")
- Write the answer key + one-line explanation for every MCQ, and for every SAQ/case item: key points with marks (adding up
  to the item's marks) and a full model answer at the level a good Bhutanese audiology / speech-language pathology graduate would write. Your own words -
  never copy text from websites or books.
- Check facts on the web (WebSearch / WebFetch) whenever you are not certain: prefer official and standard sources -
  WHO (World report on hearing, ear and hearing care guidance), ASHA, standard audiology / speech-language
  pathology textbooks' widely published facts (Katz, Gelfand, Owens), Ministry of Health Bhutan where relevant. Put the source (title + URL) in that question's `issues=[...]` as "Source: <title> <url>".
- An MCQ whose answer you cannot confirm, that has two defensible answers, no correct option, garbled options, or an
  outdated fact: leave it OUT of KEY and add a `new_mcq` of the same kind and topic (so the paper still has 30 MCQs).
  Explain in the docstring.
- Bhutan-specific facts you cannot confirm (services, hospital names, local numbers): do not invent. Write the answer
  generally ("as per the current Bhutan guideline...") or leave that fact out, and list the question key in
  `UNCERTAIN = ["M5", "C1Q3", ...]` (module-level list; may be empty). Uncertain ones will be flagged for the expert.
- Questions that need a drawing/ flow chart/ graph: add `issues=DRAW` (define DRAW like the template).
- Figures printed in the paper (structures, tables needed to answer): crop them from the PDF (pdftoppm -r 150 -f N -l N
  -png, then PIL crop) to `public/papers/me/tech3-aud-<year>-<short-name>.png` and pass `image="/papers/me/tech3-aud-<year>-<short-name>.png"`.
  Tables that are plain text can stay as text in the stem instead.

## Repeats (RCSC repeats questions across years; a question is never loaded twice)
- Before writing a year, compare its questions with every NEWER Audiology year's paper text (the txt files).
  Newer years: 2022 > 2021 > 2020 > 2019. RCSC repeated MANY questions between these years (e.g. "The /n/ in snow" is
  in 2021 and 2022): check every MCQ, short answer and case question.
- If a question (MCQ, SAQ or a case question) is the same question as in a newer year (same question even with small
  wording changes), leave it OUT of this module and record it in
  `REPEATS = [("<first ~60 characters of the NEWER year's question text, exactly as printed there>", "<newer year>", "<this year> MCQ 7"), ...]`.
  For MCQs only: if the newer question differs in a way that changes the answer, it is not a repeat.
- Then fill the paper back up to 30 MCQs with `new_mcq` (marked new) so every year still offers a full 30.
  (Short answers/cases that repeat are simply left out; say so in the docstring.)

## New MCQs (new_mcq)
Same style and difficulty as RCSC audiology/SLP MCQs: anatomy and physiology of hearing and speech, acoustics and
psychoacoustics, pure tone and speech audiometry, immittance, OAE/ABR, hearing aids and cochlear implants, aural
rehabilitation, phonetics, language development and disorders, fluency, voice, dysphagia, motor speech, aphasia,
paediatric SLP, Bhutan services only where facts are confirmed. One clearly correct answer, 4 plausible options, a short explanation.
No near-duplicates of any real question in ANY Audiology year or of each other.

## Finish
Report back (short): for each year - MCQs real/replaced/new, SAQs, case items and marks, repeats left out, UNCERTAIN keys,
figures cropped, and that the build succeeded (paste the build's last line). Do not commit.

## Extra (Audiology)
- Text files: txt/2022.txt, txt/2021.txt, txt/2020.txt, txt/2019.txt (pdf/<year>.pdf for the same years).
- Audiograms, tables or figures printed in the paper that are needed to answer: crop them (see Answers section above).
- The builder now reads module-level `UNCERTAIN` and `REPEATS` lists (see scripts/me/build_me_questions.py).
- Finished examples to copy the style from: scripts/me/me_technical3_pharmacy_2023.py (latest, ADDS_TO_PAPER False) and
  scripts/me/me_technical3_pharmacy_2022.py (older year with REPEATS).
