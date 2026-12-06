# Brief: write Traditional Medicine (Sowa Rigpa) Paper II questions from a founder's textbook

Goal: new MCQs (and a few written questions) for the Technical Paper II Traditional Medicine (Drungtsho) group, written FROM A TEXTBOOK in Dzongkha/Choeke.
Rules (founder, 6 Dec 2026): your own words (never copy sentences); every question must be answerable from the textbook passage you used;
record the book and PDF page in the explanation; all questions are drafts flagged for a Drungtsho; if a passage is unclear, skip it - never guess.

Input: the book text is in /tmp/tm/<Book>.txt. Pages are marked `=== PDF page N`. Read ONLY your assigned page range, in chunks (e.g. 3-4 pages at a time) with the Read tool (offset/limit by line) or grep -n "=== PDF page" to find lines. The text is recovered Tibetan; occasional odd spelling is possible - when unsure of a word, skip that item.

Output: ONE python module, scripts/me/me_technical2_tradmed_new<N>.py (N given in your task). Start by copying /home/user/SOMA-PREPARATIONS-/scripts/me/me_technical2_tradmed_new1.py header (everything before "# ---- Four Tantras") and change: the docstring, BATCH "... new questions, batch <N>", GROUP_TAG "tmnew<N>", and ISS to cite your book:
 ISS = ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook <Book> (founder's reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook <Book> (ftm.edu.bt)"]
Then add questions with q(stem, right, [wrong1, wrong2, wrong3], exp) for MCQs (exp = short English note ending "Source: <Book> PDF p.N") and, for written questions, w(stem, model) with the tail loop from me_technical2_tradmed_new3.py (type descriptive, 3 marks, stem + " (སྐུགས་ ༣)"). Copy the Q-building tail of new1 (MCQ) and new3 (written) so the module defines Q with keys unique to your module (use prefix TM<N>_ and TD<N>_).
Check existing batches first so you do not repeat their stems: scripts/me/me_technical2_tradmed_new1.py, _new2.py, _new3.py, and the real 2025 paper me_technical2_tradmed_2025.py.

Quality: stems in clear Dzongkha/Choeke ending with ཨིན་ན། or similar; four options; exactly one right option per the book; wrong options plausible but clearly wrong according to the book; no "all of the above"; spread answers; no two questions with the same stem; options of similar length. Vary the type: definitions, lists (which is NOT in the list), numbers, functions, causes, signs, treatments. Do not write a question whose answer is a matter of opinion.
Target: 90 MCQs and 8 written questions from your range (fewer if the range does not support that many good ones).
Check: run `cd /home/user/SOMA-PREPARATIONS- && python3 -I scripts/me/build_me_questions.py scripts/me/me_technical2_tradmed_new<N>.py /tmp/out_<N>.sql` (must say N questions built). Do NOT load to any database, do not commit, do not touch other files. Report: module path, counts, and any passages you skipped as unclear.
