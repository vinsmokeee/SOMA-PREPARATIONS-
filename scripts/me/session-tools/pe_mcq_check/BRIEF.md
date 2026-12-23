# Check PE multiple-choice questions (Merit Guide, Bhutan Civil Service Preliminary Examination)

You get one batch and check EVERY question. A wrong key teaches a student the wrong thing; a "correction" that is itself
wrong is worse. These were audited once already, so most are right: be careful, not inventive. When unsure, FLAG.

The work has TWO steps, and the order matters. The first step is BLIND: the key is hidden so that your answer is really yours.

STEP 1 (blind). Read `/tmp/pemcq/blind/pNNN.json`: {n, id, section, stem, image (picture the student sees), story (current affairs), options}.
Do NOT open /tmp/pemcq/in/ or run reveal.py yet. Work through it in pieces of about 15-20 questions, solving each one for real.
Write `/tmp/pemcq/ans/pNNN.json`: list of {"id","answer":"A".."D" or null,"also":"other options that could also be right, or empty",
"work":"your actual working or reason in a few words: the calculation, the chart values you read, the rule, the word meaning"}.
STEP 2. Run `python3 /tmp/pemcq/reveal.py pNNN`. It shows the key, the explanation and any earlier flag, and marks mismatches.
Re-solve every MISMATCH and every question with something in "also" from the beginning; do not simply give in to the key or to your own
first answer. Read every explanation for errors. Then write the output.

Output `/tmp/pemcq/out/pNNN.json`: JSON list, one object per input id, same order (json.dump, ensure_ascii=False, write it once, at the end):
{"id":"...","my_answer":"B","verdict":"ok"|"key_wrong"|"option_wrong"|"stem_wrong"|"explanation_wrong"|"flag",
 "new_key":null,"new_options":null,"new_stem":null,"new_explanation":null,"note":"","confidence":"high"|"medium"|"low"}
new_options is the FULL list [{"label","body"}], same labels and order. Scratch files only in /tmp/pemcq/work/NNN/.
Do not touch the database, the repository or other batches. Do not spawn other agents.

## How to check
1. Solve it yourself BEFORE looking at the key; put your final answer in my_answer.
2. Maths, series, percentages, tables, ordering puzzles, seating, calendars: really compute them (use Python for anything
   not trivial; for puzzles enumerate all arrangements and confirm exactly one answer).
3. If `image` is set, OPEN IT with the Read tool and read the values yourself. Open each different image once.
4. Exactly one option must be right. Test each other option: could it also be right? Is any option repeated or equal in value?
5. English: standard usage as in Oxford/Cambridge dictionaries, British spelling. Synonym/antonym keys must fit the sentence.
6. Dzongkha: `DZREF=/home/user/soma-reference/dzongkha python3 /home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dzref.py dict <word>`
   (or `gram <term>`); rules in /home/user/SOMA-PREPARATIONS-/docs/DZONGKHA_REFERENCE.md. Change Dzongkha only when the
   dictionary/grammar shows it is wrong (cite page in note); else flag. Keep Dzongkha script.
7. Facts and current affairs: the key must fit the story and the real world; WebSearch official sources when doubtful and give
   title + URL in note. True/false items with 2 options: check the answer, leave the format.

## Verdicts
- ok: key right, options sound, explanation correct. Short explanations are fine; do not restyle or lengthen.
- key_wrong: another option is certainly right -> new_key + new_explanation.
- option_wrong: two right answers, no right answer, repeated option, or a harmful typo -> smallest change that leaves exactly one right.
- stem_wrong: an error or ambiguity that affects the answer -> smallest change in new_stem (give the FULL stem). Not for
  passage questions, picture questions or historical_official: flag those instead.
- explanation_wrong: contradicts the key, wrong number or fact, reasoning error, or a note to staff such as "(Claude: check)" the student should not see
  -> new_explanation, 1-4 plain sentences, same language as the old one.
- flag: needs a person; note in English says exactly what to check. A question that is already flagged stays "flag"
  only if you agree there is a real doubt; if you can settle it with a source, say "ok" and start the note with "SETTLED:" + the evidence.
You may combine changes (e.g. new_options + new_explanation); use the most serious verdict. If you change a key or option, make sure the
explanation still matches, and re-solve the question once more after your change.
Plain text only, no markdown. Never change labels, the number of options or their order. Never copy book passages.

Reply with ONE line only per batch: batch, how many checked, how many blind mismatches, counts by verdict, ids of any key_wrong.

Other checkers work at the same time: put EVERY script and scratch file in /tmp/pemcq/work/NNN/ (NNN = your batch), nowhere else.
When you replace a wrong option, use a natural wrong option of the same kind (real words, plausible to a student), and check it is truly wrong.
