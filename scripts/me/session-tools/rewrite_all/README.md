All-subjects model-answer rewrite (founder, 21 Dec 2026: "Do all the subjects now. Check in published questions also").
Selection (21 Dec): ME written questions, 5+ marks, awaiting_review or published, no `ai_review.answer_rewrite` yet,
under 30 words per mark (or under 80 % of a word limit), not Dzongkha script: 5,107 questions (4,617 published),
56,347 marks, cut into 277 batches in /tmp/rw/in/bNNN.json (one subject per batch, passage groups kept together).
Each helper: "Read /tmp/rw/BRIEF.md and follow it for batch NNN". Then `python3 process.py` validates and loads
finished batches (loader: ../load_rewritten_answers.py) and records them in /tmp/rw/loaded.txt.
If /tmp is lost: re-run the selection (questions already done carry ai_review.answer_rewrite, so they drop out).
Dzongkha-script questions (572) are left for a separate Dzongkha pass.
