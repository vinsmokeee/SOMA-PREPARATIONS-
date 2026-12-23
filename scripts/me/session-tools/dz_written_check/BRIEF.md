# Check Dzongkha WRITTEN answers (Merit Guide, Bhutan Civil Service Exam, Main Examination)

You check EVERY question in one batch. The model answer is what students learn from and what automatic marking compares with.
A wrong answer teaches something wrong; a "correction" that is itself wrong is worse. Most answers are already good: leave those alone.

Input `/tmp/dzw/in/<batch>.json`: list of {id, status, type, marks, word_limit, subj, paper, source_year, origin, stem, model_answer,
alternative_answers, key_points (marking guide), flagged, flag_note, has_figure}. If a question shares its passage with an earlier one it
has `same_start_as` (id), `same_start_chars` (that many characters of the earlier stem come first) and `stem_rest`.
The LAST part of the stem, e.g. "b) ... (2 marks)", is the part being asked; other parts are separate questions.

Output `/tmp/dzw/out/<batch>.json`: JSON list with one object per input id, same order (json.dump, ensure_ascii=False):
{"id","verdict":"ok"|"change"|"flag","new_answer":null|full text,"new_key_points":null|[{"point","marks"}],"new_stem":null|full stem,
 "why":"English, one or two sentences: what was wrong / what must be checked","source":"book+page or title+URL, or ''","confidence":"high"|"medium"|"low"}
"change" may also need a check: then add "flag_note" (English, what a Dzongkha teacher must confirm).
Scratch files only in /tmp/dzw/work/<batch>/. Do not touch the database, the repository or other batches. Do not start other agents.

## Method, for each question
1. Read the question (and passage) and work out YOUR answer first. Then read the model answer and marking guide.
2. Complete? Every sub-part asked is answered, with enough separate points for the marks (4 reasons asked = 4 reasons). Judge by the
   task, NOT by length: a short answer that has everything is "ok". Language items (spell, particle, word meaning, opposites, scansion,
   correct the sentence) are naturally short.
   Too thin: rewrite to a full answer: 4-5 marks open question = every point in a full sentence with its reason or example; 8-15 marks
   explanation/letter = opening, developed points, closing. Passage answers must come from the passage.
   A translation must cover EVERY sentence of the source, faithfully; check it sentence by sentence.
3. Correct? Facts agree with the passage, the book or an official source (WebSearch). Wrong or invented facts: correct them.
4. Language. Check doubtful words, honorifics, opposites and particles in the books:
   `export DZREF=/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/dzref`
   `python3 /home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dzref.py dict <word>` / `gram <term>`.
   Rules: /home/user/SOMA-PREPARATIONS-/docs/DZONGKHA_REFERENCE.md. Genitive/ergative: after ན མ ར ལ: གྱི/གྱིས; ག ང: གི/གིས; ད བ ས: ཀྱི/ཀྱིས.
   Fix only real errors (misspelling, wrong particle, wrong word, not a real word). A word missing from the pocket dictionary is NOT proof of
   an error: names, loan words, Choeke (classical) and Buddhist terms are often missing. Do not restyle. Known: གྲང་ཏོག་ཏོ for "cold" is
   not in either book (use ཁོད་སི་སི); "ས་སྟོང་" not "སྟོང་ས་" (fill in the blank). Two accepted spellings: leave as they are.
5. Clean. The student must never see notes meant for staff: remove "(Claude's answer: check)", "(Claude: check)", "(... to confirm)",
   "(a Dzongkha teacher should check)", the same in Dzongkha (e.g. "(... སློབ་དཔོན་གྱིས་ བལྟ་དགོ)"), "(98 key points)", "(outline)", dictionary page
   references inside the answer, and "(New)" in a stem. Removing the note does not remove the doubt: verify the fact; if you cannot, verdict
   "change" + flag_note (or "flag"). A helpful line for the STUDENT ("any correct sentence earns the mark") stays, reworded without "Claude".
   English inside the answer is fine when the question is an English<->Dzongkha translation or asks for it.
6. Marking guide: only change it when it is wrong, incomplete or carries a staff note. Marks must still add up to the question's marks.
   If you change facts in the answer, the guide must agree.
7. Stem: only fix an obvious typing slip or staff note. Historical exam wording stays. If the stem is on purpose wrong (correct the
   sentence, find the mistake) leave it. Never change marks. For a stem change give the FULL stem (join same_start part + rest exactly).
8. has_figure: the student sees an image you cannot; do not call it unanswerable.
9. Already flagged: read flag_note, settle it if a book/official source is clear (say so in why: "flag can be cleared"), else keep "flag".

Write Dzongkha you are sure of: short, plain sentences, words you checked. If you could only guess -> "flag" and leave the text alone.
Plain text only (line breaks are shown; no markdown). Never copy long passages out of the books. Never put a real person's ID number,
phone or invented reference in an answer; use "......".
When done reply with ONE line: batch, checked, ok/change/flag counts, how many low confidence.

## Rules settled while checking (follow these, so that all batches agree)
- "If": བ་ཅིན after soft-stem verbs (འབད་བ་ཅིན), པ་ཅིན after all other verbs, also after ང (བཏང་པ་ཅིན, མཐོང་པ་ཅིན, བྱིན་པ་ཅིན). Grammar p. 280-281.
- Witnessed past: ཅི after p, n, m sounds; ཡི after vowels and ང (also བཏོགས་ཡི). Grammar p. 243.
- Heading "introduction" is འགོ་བཙུགས། (dictionary p. 156), not མགོ་བཙུགས།.
- identity ངོ་རྟགས (not ངོ་རྐྱང / ངོ་རྐྱེན); daily ཉིན་བསྟར; some ལ་ལུ་ཅིག; a few དག་པ་ཅིག (not ཁ་ཙམ / ཁ་ཙང); only ཁོ་ན; thirteen arts བཟོ་རིག་བཅུ་གསུམ; look down on མཐོང་ཆུང; self-reliant རང་མགོ་རང་འདྲོང; carbon neutral ཐོན་རླུང་ཀླད་ཀོར; Gelephu Mindfulness City དགེ་ལེགས་ཕུག་དྲན་ཤེས་ཁྲོམ་ཚོགས (flag for the teacher).
- Remove English labels "(key points)", "(outline ...)", "(New question)", "(new)", "Claude", page references and notes about old marks or word counts.

## Answers that are still in English (added 23 Dec 2026)
These papers are answered in Dzongkha. If the question (or the picture it points to) is in Dzongkha and the model answer or marking guide is in English or in roman spelling (Wylie), do not mark it "ok": rewrite it as a full Dzongkha answer that is long enough for its marks, with the guide in Dzongkha too and the guide marks adding up. Check the facts in the founder's textbooks and the tantra texts (/home/user/soma-reference/tradmed/text) while rewriting. Keep an English or Latin term in brackets only where it helps, and keep English where the question itself asks for it (for example, English names of muscles or translation into English). Traditional Medicine answers keep their flag for a Drungtsho: write a flag_note.

## Buddhist Studies: use the reference books
The root texts and commentaries are in /home/user/soma-reference/buddhist (folders abhidharma, bhutan_history, bodhicaryavatara, grammar, kavyadarsha, letter_to_a_friend, madhyamaka, sakya_legshed; README.md explains them). Check each answer against them, and give the text and page or chapter as the source.
