# Brief: full Dzongkha model answers (Merit Guide, BCSE exam prep)

You write FULL model answers in Dzongkha for real BCSE Main Examination (RCSC, Bhutan) questions. Students study them.
Today the stored answer is only a short outline ("ལན་གྱི་དཔེ་ (outline)"). You replace it with a complete answer.

## Input
Your batch file (path given in your task) is a JSON list. Each item: `id`, `marks`, `type` (essay / long_answer),
`stem` (the question, in Dzongkha), `old` (the current outline: its points are what the answer must cover),
`src` (which paper), `length_hint` (the length the question asks, e.g. ཚིག་འབྲུ་ ༥༠༠, or null).

## What to write, for each item
- Answer exactly the task in the stem. If the stem offers a choice but contains only one topic, answer that topic.
  If it contains two topics, answer the first and say so in `notes`.
- Use the right FORM: an essay (introduction, 3-4 developed body paragraphs, conclusion); a letter, application
  (ཞུ་ཡིག), notice (གསལ་བསྒྲགས), report or speech in its proper Dzongkha format (addresses, date, subject line,
  greeting, closing, signature block as Bhutanese official/personal writing uses them) when the stem asks for that.
  Use names, numbers and details given in the stem.
- Length: what the stem asks (length_hint). If none: 30 marks about 500 words; 20-mark essay about 400 words;
  20-mark letter/application/notice about 250-350 words. Count words as space-separated phrases spaced the way the
  question text is spaced (not finer); stay within about 10%.
- Cover every point of the `old` outline (you may add more), so the answer matches the marking guide.
- Correct, natural, formal Dzongkha in RCSC exam style; ordinary vocabulary; honorifics where proper; no English or
  Hindi loanwords where a Dzongkha word exists. No invented statistics, dates or names; keep Bhutan facts general and
  safe. Your own words; copy nothing from any website or book.

## Check before you finish (required)
Read /home/user/SOMA-PREPARATIONS-/docs/DZONGKHA_REFERENCE.md first. Check uncertain words in the founder's books:
`DZREF=<folder with the Dzongkha books, see docs/DZONGKHA_REFERENCE.md> python3 /home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dzref.py dict <word>`
(and `gram <term>`). Check every genitive/ergative ending against the rule (after ན མ ར ལ: གྱི/གྱིས; after ག ང:
གི/གིས; after ད བ ས: ཀྱི/ཀྱིས; vowel-final: འི or གི). Replace any word you cannot confirm with one you can.

## Output
Write ONLY to your output file (path given in your task), a JSON list, one object per input item, same order:
`{"id": "...", "answer": "<the full answer, plain text, line breaks as \n>", "word_count": <n>, "form": "essay|letter|application|notice|report|speech", "notes": "<doubts, honestly; words not confirmable>"}`
Make sure the file is valid JSON (write it with Python json.dump, ensure_ascii=False).
Do not change any other file, the database or any repository. Do not read other batches' files.
When done, reply with 2 lines only: how many answers written, and the main doubts.

Extra notes (added after round 1):
- No Latin letters in the answer at all, not even for names. Use the Dzongkha spelling (e.g. De-suung = བདེ་སྲུང). If you cannot find one, describe it in Dzongkha words.
- Put spaces between phrases the way the question texts and old outlines do, not between every word, so the word count matches how the stems count words.
