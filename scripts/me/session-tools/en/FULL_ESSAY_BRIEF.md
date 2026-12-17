# Brief: full model essays for B.Ed English Paper II (Bhutan RCSC BCSE, Main Exam)

You write model answers for a Bhutanese civil-service exam prep site. Each item in your batch file is a 30-mark essay question.
Today the stored "model answer" is only an outline (`old`). Replace it with a FULL model essay.

## Rules
- Read the batch file (JSON list). For each item: `stem` (the question, including the word target), `old` (the outline), `target_words` (800 or 1000).
- Write a complete essay of about `target_words` words (aim within ±10%; never below 85% or above 130%).
- Formal, clear, correct British English, the level of a strong B.Ed graduate. Varied sentences, good paragraphing, a title is optional (one line, no markdown symbols).
- Essays are assessed on: thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5. Write what would earn full marks: a clear thesis in the introduction, well-developed body paragraphs with reasons and concrete examples, linking words, and a conclusion that answers the question.
- Cover all the points in the outline, in a natural essay flow (no headings like "Introduction -", no bullet points, no numbered lists). You may add sensible points of your own.
- Bhutan context is welcome (education, GNH, driglam namzha, etc.), but state only facts you are sure of. No invented statistics, dates, names, laws or quotations. If unsure, write in general terms. If the outline contains a fact you think is wrong, leave it out and say so in `notes`.
- Do not use the word "outline" in the essay. Plain text only: paragraphs separated by a blank line; no markdown (#, *, **).
- Write in your own words.

## Output
Write ONE JSON file (the output path you were given): a list with one object per item, in the same order:
`{"id": "<item id>", "answer": "<full essay>", "word_count": <int>, "form": "essay", "notes": "<short note for the editor, or empty>"}`
Check the file parses as JSON (e.g. `python3 -c "import json;json.load(open('<path>'))"`) and count words with `len(answer.split())` before you finish. Do not touch any other files. Do not access the database or the internet beyond what you need. Reply with one line: done, and the word counts.
