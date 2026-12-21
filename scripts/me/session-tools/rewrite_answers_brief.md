# Brief for rewriting short model answers (founder, 21 Dec 2026)

Founder: "You've written very short answers for 10-15 marks questions ... answers should be good enough for the marks."
Target: 35-45 words per mark (never below 30) for written questions of 5+ marks without a paper word limit
(`src/lib/exam/answer-length.ts`). Measure a subject:

```sql
select status, marks, count(*), round(avg(array_length(regexp_split_to_array(trim(model_answer),'\s+'),1)/marks)) wpm
from public.questions where specialisation_id = '<id>' and question_type <> 'mcq' and marks >= 5
  and status in ('awaiting_review','published') group by 1,2 order by 1,2;
```

Steps: export id, marks, stem, key_points, model_answer to in_N.json (about 20 questions / 265 marks per helper,
passage groups kept together); give each helper its OWN scratch subfolder; helper writes out_N.json
[{id, model_answer, note}] with these rules: answer the exact numbered sub-question applied to the case; cover every
key point in order with depth by marks; calculations step by step with units; plain text (line breaks show, markdown
does not), numbered headings and "- " bullets, short opening and conclusion; own words, standard textbook level,
no invented Bhutan facts. Then check ids, words per mark and notes, spot-check calculations, and load with
`python3 scripts/me/session-tools/load_rewritten_answers.py "<label>" out_*.json` (updates model_answer only and
records `ai_review.answer_rewrite`).
