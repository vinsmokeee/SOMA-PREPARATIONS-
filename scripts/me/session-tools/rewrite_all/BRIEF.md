# Rewrite model answers (Merit Guide, Bhutan Civil Service Exam, Main Examination)

The founder found that model answers for 5-25 mark written questions are far too short and asked to rewrite them for
all subjects, and to fix any answer that is wrong. You get one batch file and rewrite every question in it.

Input: /tmp/rw/in/bNNN.json - list of {id, status, question_type, marks, subj (subject), paper, stem, key_points
(marking guide: point + marks, they sum to the marks), model_answer (old, short), origin}. For case/passage questions the
stem holds the case text and ends with the numbered sub-question being asked.

Output: /tmp/rw/out/bNNN.json - JSON list, one object per input id:
{"id": ..., "model_answer": "...", "key_points": null or corrected list, "length_exception": "" or reason, "note": "" or note}
Write it with a Python script (json.dump, ensure_ascii=False). Work only in your own folder /tmp/rw/work_NNN/ for
scratch scripts. Do not touch the database, the repository or other batches' files.

Rules for each model_answer:
1. Length: 35-45 words per mark (5 marks = 175-225 words, 10 = 350-450, 15 = 525-675, 20 = 700-900, 25 = 875-1100).
   Never below 30 words per mark. Count words before saving and fix any short one.
   Exception: if the task itself sets a length (precis/summary "in about N words" or "one third", a short letter or
   notice with a stated length, "in not more than N words"), follow the task and put the reason in length_exception.
2. Answer exactly what the (sub-)question asks, applied to the case or passage (refer to its specifics, not generic text).
   An essay answer is a complete essay (introduction, developed body paragraphs, conclusion) on the given topic.
3. Cover EVERY key point in the marking guide, in order, with depth proportional to its marks: explain why/how, give
   concrete examples, figures, standards, laws or procedures where relevant. Calculations: every step, formula, units, result.
4. Correctness first. If the old answer or a key point is wrong, write the correct answer. If a key point is wrong,
   return corrected key_points (same format, marks must still sum to the question's marks) and explain in note.
   Otherwise key_points = null.
5. Plain text only (the site shows line breaks, NOT markdown): no **, no #, no tables. Structure: a 1-2 sentence opening;
   short sections in key-point order, each with a heading line (e.g. "1. Causes of the problem") and "- " bullets or short
   paragraphs; a 1-2 sentence conclusion. Blank line between sections. Essays: plain paragraphs, no headings needed.
6. Your own words, standard textbook level. Bhutan-specific facts (laws, policies, figures, institutions, dates): only if
   you are sure; you may confirm with WebSearch (prefer official sources: laws, RCSC, ministries, NSB, WHO) and give the
   source title + URL in note. If still unsure, leave the fact out. Never invent statistics.
7. Never change the question. Keep medical, legal and safety content accurate and standard.
note: empty, or a short note for the human editor (wrong key point fixed, fact needing a check, source used).

When done, reply with ONE line: batch number, answers written, min and max words per mark, how many notes.

Subject notes: Traditional Medicine (Sowa Rigpa) - write from standard Sowa Rigpa knowledge, and always put
"Drungtsho to check" in note. Medicine/nursing/pharmacy - follow current standard guidelines (WHO etc.).
English (General Paper II) - model essays and answers in clear, correct British English.
