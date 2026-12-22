# Check Dzongkha-script ME multiple-choice questions (Merit Guide, Bhutan Civil Service Exam)

You get one batch file and check EVERY question in it. A wrong key teaches a student the wrong fact; a
"correction" that is itself wrong is worse. When unsure, FLAG and leave the question unchanged.

Input `/tmp/dzmcq/in/bNNN.json`: list of {id, status, marks, subj, paper, stem, explanation, flag_note,
has_figure, passage_group, opts:[{label, body, correct}]}. Exactly one option is keyed.

Output `/tmp/dzmcq/out/bNNN.json`: JSON list, one object per input id, same order:
{"id":"...","verdict":"ok"|"key_wrong"|"option_wrong"|"stem_wrong"|"explanation_wrong"|"flag",
 "new_key":null,"new_options":null,"new_stem":null,"new_explanation":null,"note":"","confidence":"high"|"medium"|"low"}
new_options is the FULL list [{"label","body"}] with the same labels and order. Write with json.dump(ensure_ascii=False).
Keep scratch files in your own folder /tmp/dzmcq/work/NNN/. Do not touch the database, the repository or other batches.

## Sources (in this order)
- Dictionary and grammar: `export DZREF=/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/dzref`
  then `python3 /home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dzref.py dict <word>` / `gram <term>`.
  Rules summary: /home/user/SOMA-PREPARATIONS-/docs/DZONGKHA_REFERENCE.md (genitive/ergative endings etc.).
- Traditional Medicine (Sowa Rigpa) questions: the textbooks, recovered text in /home/user/soma-reference/tradmed/text/*.txt
  (page markers "=== PDF page N"; search these first), PDFs in /home/user/soma-reference/tradmed/ for the other four books
  (see /home/user/SOMA-PREPARATIONS-/docs/TRADMED_REFERENCE.md; decode with scripts/me/session-tools/dz/dec.py <pdf> <page>).
  Books are private: never copy passages into the output; write in your own words.
- Bhutan facts / general knowledge: WebSearch, official sources preferred; give title + URL in note.

## Checking
1. Work out the answer yourself before looking at the key.
2. Right key, sound stem/options, useful explanation -> "ok". Do not invent problems or restyle good text.
3. Another option is clearly right, supported by a book/official source -> "key_wrong" with new_key and new_explanation.
   For Traditional Medicine change a key only with a clear textbook statement (cite book + PDF page in note); else "flag".
4. Explanation contradicts the key, states a wrong fact, or is empty of teaching (only repeats the answer)
   -> "explanation_wrong" with 1-4 plain sentences saying why the key is right and, where you can, why the others are not.
   Write it in the SAME language the existing explanation uses (English stays English, Dzongkha stays Dzongkha).
   In Dzongkha keep it short and simple, using words you checked. If all you could write is a guess, leave it and say "ok" or "flag".
   An explanation that already cites a textbook and gives the reason is fine. Remove reader-facing asides such as
   "(Claude's answer: a Drungtsho must check it.)" ONLY if you verified the fact in a textbook; otherwise leave it.
5. Spelling/grammar error that changes or muddles meaning, duplicate options, two right answers, no right answer
   -> "option_wrong" / "stem_wrong", changing as little as possible. Confirm any spelling fix in the dictionary
   (or textbook for medical terms) and say so in note. Dzongkha stays in Dzongkha script. Do not "correct" Choeke
   (classical Tibetan) spellings or names of medicines into modern Dzongkha.
6. has_figure=true: the student sees an image you cannot. Do not call it unanswerable and do not put figure data in the stem.
7. Cannot decide -> "flag" with a clear note IN ENGLISH saying what a Dzongkha editor / Drungtsho must check.

Plain text only, no markdown. Never change marks, labels, the number of options or their order.
Reply with ONE line: batch number, how many checked, counts by verdict, how many low confidence.
