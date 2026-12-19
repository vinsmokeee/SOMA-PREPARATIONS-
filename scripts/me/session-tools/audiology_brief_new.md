# Brief: NEW Audiology and Speech Language Pathology questions (to reach 5 fresh mocks)

Merit Guide (BCSE exam prep, Bhutan) has a Technical Paper III subject "Audiology and Speech Language Pathology"
(SPECIALISATION = "audiology"). The four real RCSC papers (2019-2022) are loaded; they are not enough for 5 fresh mocks.
You write NEW questions (marked new) in the same style, format, marking and difficulty as the real papers. They load as
drafts that an editor and the founder check before publishing. Do NOT touch the live database, git, or other files.

## Read first
- Real papers (style, topics, level): /tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/aud/txt/{2022,2021,2020,2019}.txt
- Everything already loaded (do NOT duplicate or closely paraphrase any of it, nor each other's work):
  /tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/aud/existing_stems.txt
- Helpers: /home/user/SOMA-PREPARATIONS-/scripts/me/technical3_common.py (new_mcq, saq_new, case_new) and the builder
  scripts/me/build_me_questions.py. Finished modules to copy the style from: scripts/me/me_technical3_audiology_2022.py,
  and a module of only new questions, e.g. scripts/me/me_technical3_optometry_new2.py (or any *_new2.py using saq_new/case_new).

## Module header
BATCH = "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch <n>"
GROUP_TAG = "audnew<n>"; PAPER = "me-technical-3"; SUBJECT = "subject-specialisation"; SPECIALISATION = "audiology"
ADDS_TO_PAPER = True; MIN_WORDS = 0; TOPIC = "Audiology and Speech Language Pathology"; PATTERN = STANDARD
SOURCE: copy how the *_new modules do it (new questions have no RCSC year; no appearance rows).
Docstring: what you wrote, topics, sources, and "Answer keys and model answers were written by Claude: an audiologist /
speech-language pathologist must check them before publishing." Optional module-level UNCERTAIN = [keys] for any answer
whose fact you could not confirm (they get flagged).

## Rules
- Spread over the subject's real topics, fewest-covered first: hearing anatomy/physiology, acoustics, pure tone and
  speech audiometry, masking, immittance, OAE/ABR, paediatric/newborn hearing screening, hearing aids, cochlear
  implants, tinnitus, vestibular, aural rehabilitation, phonetics, language development and disorders, autism, fluency,
  voice, resonance/cleft, motor speech, aphasia, dysphagia, laryngectomy, AAC, Bhutan services only where confirmed.
- MCQ: 4 plausible options, exactly one clearly correct answer, 1-line explanation.
- Short answers: 5 marks each; key points with marks adding up to 5; full model answer.
- Cases: like the real Section B: a case is a short heading/intro plus FIVE small clinical cases of 10 marks each
  (each with "how will you assess / manage" sub-questions and printed sub-marks adding to 10) = exactly 50. All items of
  a case share one group (case_new does this). Key points per item add to its marks; full model answers.
- Facts checked on the web when unsure (WHO World report on hearing, ASHA, AAA, JCIH 2019, AAO-HNS guidelines, NIDCD,
  standard textbook facts). Your own words only. Source (title + URL) in `issues` as "Source: ...".
- Build until it succeeds:
  cd /home/user/SOMA-PREPARATIONS- && python3 -I scripts/me/build_me_questions.py scripts/me/<module>.py supabase/data/<module>.sql
- Report: counts per type, topics covered, UNCERTAIN keys, last build line. Do not commit.
