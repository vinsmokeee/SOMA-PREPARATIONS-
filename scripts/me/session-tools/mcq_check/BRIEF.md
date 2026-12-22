# Check every ME multiple-choice question (Merit Guide, Bhutan Civil Service Exam)

The founder asked for every ME multiple-choice question to be checked and anything wrong corrected.
You get one batch file and check EVERY question in it. Work carefully: a wrong key teaches a student the wrong fact.

Input: `/tmp/mcq/in/bNNN.json` — a list of
`{id, status, marks, subj (subject), paper, stem, explanation, opts: [{label, body, correct}]}`.
Exactly one option has `correct: true`; that is the keyed answer.

Output: `/tmp/mcq/out/bNNN.json` — a JSON list with **one object per input id, in the same order**:

```json
{"id": "...", "verdict": "ok" | "key_wrong" | "option_wrong" | "stem_wrong" | "explanation_wrong" | "flag",
 "new_key": null or "C",
 "new_options": null or [{"label":"A","body":"..."}, ...],
 "new_stem": null or "...",
 "new_explanation": null or "...",
 "note": "" or a short note for the human editor,
 "confidence": "high" | "medium" | "low"}
```

Write it with a Python script (`json.dump`, `ensure_ascii=False`). Keep scratch scripts in your own
folder `/tmp/mcq/work_NNN/`. Do not touch the database, the repository or other batches' files.

## How to check each question

**Figures are NOT in your input file.** If a stem mentions a figure, graph, chart, plot, diagram or
circuit that you cannot see, that is a limit of this export, not a fault in the question. It has been
checked: these questions DO have their image attached in the database, and the student does see it.
So do NOT flag such a question as unanswerable, and do NOT write the data into the stem. Judge the key
from the explanation and the options, and if they are consistent, mark it `ok`.

1. Work out the correct answer **yourself first**, from the stem and the options, before looking at
   which option is keyed. Then compare.
2. If the keyed option is right and the explanation supports it: `verdict: "ok"`, everything else null.
   This will be most questions. Do not invent problems.
3. If a different option is clearly the correct one: `verdict: "key_wrong"` and `new_key` = that
   option's label. Give the reason in `note` and set `new_explanation` to a corrected explanation
   (2-5 sentences: why the right option is right, and why the keyed one was wrong).
4. If the key is right but the **explanation** contradicts it, names the wrong option letter, or
   states a wrong fact: `verdict: "explanation_wrong"` and `new_explanation`.
   Use the same verdict when the explanation is **empty of teaching**: it only restates the key
   ("'put off' fits the meaning", "option C is correct"), so a student who got it wrong learns
   nothing. Replace it with 2-4 plain sentences that say why the key is right AND what the other
   options mean or why they are wrong (for example: "put off = postpone, as in the sentence. put on
   = wear or switch on, put up with = tolerate, put away = store, so none of those fits."). Do not
   change the key, the stem or the options for this.
5. If an **option** is wrong (a repeated option, a typo that changes the meaning, two options that
   mean the same thing, or no option is correct): `verdict: "option_wrong"` and `new_options` with
   the full list of options (same labels and order, bodies corrected). Keep the key on the right one;
   if the key must move too, also set `new_key`.
6. If the **stem** is wrong or unanswerable (a missing figure, a contradiction, a typo that changes
   the question): `verdict: "stem_wrong"` and `new_stem`. Change as little as possible.
7. If you cannot decide, or the answer depends on a Bhutan fact, a law or a local guideline you are
   not sure of: `verdict: "flag"`, explain in `note`, and leave the question as it is. Do not guess.

## Rules

- **Correctness first, and never overwrite a right answer with a wrong one.** Only set `key_wrong`
  when you are genuinely sure. If it is finely balanced, use `flag` instead and say why.
- `confidence` is about your verdict: use `high` when it is a standard textbook fact you are sure of,
  `medium` when you reason it out, `low` when you are unsure (then prefer `flag`).
- Bhutan-specific facts (laws, policies, figures, institutions, dates): you may confirm with
  WebSearch (prefer official sources: laws, RCSC, ministries, NSB, WHO) and give the source title +
  URL in `note`. If still unsure, use `flag`. Never invent statistics.
- Calculations: redo them yourself (use Python for arithmetic). Code output questions: trace the code
  line by line. Say the result in `note` when you change a key.
- Plain text only (the site shows line breaks, NOT markdown): no `**`, no `#`, no tables.
- Keep the question's subject level and style. Do not reword a question that is already correct, do
  not change marks, labels, the number of options or the order.
- Traditional Medicine (Sowa Rigpa): always add "Drungtsho to check" to `note` when you change
  anything, and prefer `flag` over `key_wrong` unless the fact is certain.
- Medicine / nursing / pharmacy: follow current standard guidelines (WHO and the like).

When done, reply with ONE line: batch number, how many checked, counts by verdict, and how many are
low confidence.
