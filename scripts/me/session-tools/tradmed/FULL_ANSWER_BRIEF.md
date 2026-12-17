# Brief: Traditional Medicine (Sowa Rigpa) answers (Merit Guide, BCSE exam prep)

You write answers for real-style BCSE Main Examination questions in Traditional Medicine (Drungtsho specialisation, Dzongkha/Choke).
Students study them; wrong medical keys would mislead them, so ACCURACY comes before completeness.

## Sources: the founder's eight Faculty of Traditional Medicine textbooks (private; never copy their text)
Text files (Tibetan Unicode, page markers `=== PDF page N`; some letters may be noisy) in /home/user/soma-reference/tradmed/text/ :
- Tsawa_do_and_druba_lue.txt: root tantra, body: formation, humours (rlung, mkhris-pa, bad-kan), seats, signs, functions
- Jorwa_mengi_ned.txt: compounding medicines: tastes, potencies, formulation
- Zhejed_mengi_dho.txt: preparation of medicines: decoctions, powders, pills, butters, ashes, wines
- Tshadpa_Sowa.txt: hot (fever) disorders
- Chajed_and_Thamal.txt: six general chapters (foundations, treatment, diagnosis)
- Dung_dang_gaypa_rotsawa.txt: seven disorder groups, rejuvenation
- Doen_noed_sowa.txt: spirit-related and organ disorders
- Doed_ney.txt: spirit ("gdon") disorders
Also read /home/user/SOMA-PREPARATIONS-/docs/TRADMED_REFERENCE.md. Search with grep -n for key terms (Tibetan), read around the hits
(sed -n). Never print a whole file. Web search (WebSearch) may be used as a second check only for well-known facts; record the URL.

## Input
Your batch file is a JSON list. Two kinds:
1. `kind: "blank_mcq"`: a multiple-choice question (Paper III) with `opts` [{pos, text}] where NO correct option is marked (the writer was unsure).
   Decide which option is correct FROM THE BOOKS. Output `ans` = the pos (1-4) of the correct option, or null if the books do not settle it
   (then do NOT guess: set `ans: null`, say what you found in notes). If two options both seem right, or none, or the stem is faulty, set `ans: null` and describe the `flaw`.
   Always give `exp` (1-3 sentences, Dzongkha, why it is right, in your own words).
1b. `kind: "blank_mcq_picture"`: the question and its options ཀ ཁ ག ང are in the image file at `image` (use the Read tool on it; it is readable Dzongkha text). ཀ=1, ཁ=2, ག=3, ང=4. Transcribe the question and options for yourself, then decide from the books exactly as for blank_mcq. Output the same fields as for blank_mcq and put a short transcription of the question in `notes`.
2. `kind: "written_p2"`: a written question (Paper II, 3-5 marks) with `old` = an English outline (not trusted) and `kp`.
   Write a complete model answer in Dzongkha/Choke: about 20-25 Tibetan syllables per mark is NOT enough, aim for about 45 syllables per mark
   (3 marks ~135, 4 ~180, 5 ~225), as one marker would expect; answer exactly what the stem asks; include the book's list/definition/count correctly.
   Give `kp`: a marking guide of 2-4 points in Dzongkha, marks summing to the item's marks.

## Rules
- Dzongkha/Choke only (Tibetan script, no Latin letters). Your own words; no copying from books or web pages.
- Every fact (counts, lists, names of humours/organs/medicines/doses) must agree with the books. If you cannot confirm, leave it out; for MCQ set `ans: null`.
- Medical safety: never invent doses, formulas or treatments.
- `conf`: high only if a book states it clearly; medium if you reasoned from the book; low otherwise.
- `src`: ["<file name>, page <N>: what you used", ...] (web URL if used).

## Output
Write ONLY to your output file (path in your task) with Python json.dump(ensure_ascii=False), a JSON list, same order as the batch:
MCQ: `{"id": "...", "ans": 1-4 or null, "exp": "...", "conf": "high|medium|low", "src": [...], "flaw": "<or empty>", "notes": "<doubts>"}`
Written: `{"id": "...", "answer": "...", "kp": [{"point": "...", "marks": n}], "conf": "...", "src": [...], "notes": "<doubts; outline errors fixed>"}`
Do not change any other file, the database or any repository. Do not read other batches' output files.
When done, reply with 2 lines only: how many written, and the main doubts.
