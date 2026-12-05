# Brief for helpers writing NEW ME questions (fresh-mock work, founder 5 Dec 2026)

Repo /home/user/SOMA-PREPARATIONS- (read CLAUDE.md first; obey it). S=/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f
(or your session's scratchpad; `spstems.json` there lists live stems per specialisation/group - refresh with
`bash scripts/me/session-tools/q.sh scripts/me/session-tools/spstems.sql > $S/spstems.new`).

Goal: write NEW questions WITH answers so every ME paper has 10 fresh mocks. Pilot example: `scripts/me/me_technical3_cse_new1.py`
(70 MCQ + 8 short answers + 2 cases, ~2.8 KB per question). Technical Paper II example module: `scripts/me/me_technical2_nursing_2025.py`
(helpers in `technical2_common.py`: build_q / new MCQ tuples); Paper III: `technical3_common.py` (`new_mcq(..., issues=[..])`, `saq_new`, `case_new`).

Module rules: new file `scripts/me/<paper>_<subject>_new<N>.py`; `ADDS_TO_PAPER = True`; unique BATCH and GROUP_TAG; PATTERN, SUBJECT_GROUP/
SPECIALISATION, PAPER, SUBJECT copied from the newest module of that subject; SOURCE title "Merit Guide new questions" with year None
(no repeat-appearance rows); every question new (`new=True`, never `real`). Keys unique inside the module. Do NOT load to a database,
do NOT commit or push. Build with `python3 -I scripts/me/build_me_questions.py <module.py> $S/<name>.sql`; run
`python3 scripts/me/session-tools/hashcheck.py <module.py>` (no exact clashes) and the near-duplicate check against spstems.json
(logic in `session-tools/t3check.py`, ratio > 0.75 on the first 200 chars = clash; zero allowed). Write large modules in chunks (50 questions
at a time) so nothing is lost.

Quality rules (strict): follow the real papers' style, difficulty, section blueprint and marks; read the subject's existing modules first
and choose topics the existing questions cover LEAST; spread evenly. MCQ: 4 options, exactly one defensible answer, plausible distractors,
one-line explanation; vary the correct position (the build shuffles anyway). Calculations/code outputs: work them out (python3) and
check. Data-interpretation MCQs: put the table/chart data INTO the stem (no pictures). Facts: look up doubtful or Bhutan-specific facts
(laws, agencies, WHO/standards, doses, lab ranges, dates) with WebSearch/WebFetch on official sources; write everything in your OWN words
(never copy text); for each looked-up fact add `issues=["Source: <title> <url>"]`; if a fact cannot be confirmed, drop the question and write another.
WebFetch may be blocked: then say honestly that only search summaries were used. Textbooks cannot be opened - never claim otherwise.
At least every Bhutan-specific fact, drug dose, normal value or legal/standard citation must carry a source. Final report (short): counts by
type/section, file path, dropped questions, number web-checked, SQL bytes per question.
