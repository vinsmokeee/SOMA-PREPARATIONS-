-- Claude-written PE practice questions, loaded as drafts (awaiting review) for /admin/ai/review.

begin;

insert into public.topics (subject_id, slug, name) select id, 'averages', 'Averages' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'bar-charts', 'Bar charts' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'choosing-graphs', 'Choosing graphs' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'distance-time-graphs', 'Distance–time graphs' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'figure-series', 'Figure series' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'line-charts', 'Line charts' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'statistics-basics', 'Statistics basics' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'tables', 'Tables' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'antonyms', 'Antonyms' from public.subjects where slug = 'dzongkha-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'comprehension', 'Comprehension' from public.subjects where slug = 'dzongkha-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'grammar-and-spelling', 'Grammar and spelling' from public.subjects where slug = 'dzongkha-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'synonyms', 'Synonyms' from public.subjects where slug = 'dzongkha-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'word-usage', 'Word usage' from public.subjects where slug = 'dzongkha-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'antonyms', 'Antonyms' from public.subjects where slug = 'english-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'comprehension', 'Comprehension' from public.subjects where slug = 'english-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'grammar', 'Grammar' from public.subjects where slug = 'english-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'synonyms', 'Synonyms' from public.subjects where slug = 'english-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'vocabulary', 'Vocabulary' from public.subjects where slug = 'english-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'analogies', 'Analogies' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'counting', 'Counting' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'directions', 'Directions' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'figure-series', 'Figure series' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'fractions', 'Fractions' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'general-awareness', 'General awareness' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'letter-series', 'Letter series' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'logical-puzzles', 'Logical puzzles' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'number-patterns', 'Number patterns' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'number-series', 'Number series' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'odd-one-out', 'Odd one out' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'ordering-and-ranking', 'Ordering and ranking' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'percentages', 'Percentages' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'quantitative-comparison', 'Quantitative comparison' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'rates-and-cost', 'Rates and cost' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'ratio-and-proportion', 'Ratio and proportion' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'time-and-calendars', 'Time and calendars' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'word-puzzles', 'Word puzzles' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Late every October, black-necked cranes fly south over the Himalayas from the Tibetan Plateau to spend the winter in Bhutan. Most of them settle in Phobjikha, a broad, marshy valley about 3,000 metres above sea level in Wangdue Phodrang. Through the cold months the birds feed in the wetlands and in fallow potato fields, and around the middle of February they set off on the long journey north again.

The people of the valley treat the tall grey birds with great affection. Since 1998, a festival has been held every year on 11 November in the courtyard of Gangtey Monastery to welcome them, with songs and dances that carry a message about protecting the cranes.

Care for the birds also shaped the way the valley received electricity. Instead of stringing wires on poles, the power cables were laid underground, because cranes can be killed when they fly into overhead lines. In the winter of 2024–25, about 700 cranes were counted across Bhutan, and most of them stayed in Phobjikha.

From where do the cranes fly to Bhutan, according to the passage?', '“Black-necked cranes fly south over the Himalayas from the Tibetan Plateau.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-english', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The forests of southern Bhutan', false, 1), ('B', 'The plains of India', false, 2), ('C', 'The coast of Bangladesh', false, 3), ('D', 'The Tibetan Plateau', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Late every October, black-necked cranes fly south over the Himalayas from the Tibetan Plateau to spend the winter in Bhutan. Most of them settle in Phobjikha, a broad, marshy valley about 3,000 metres above sea level in Wangdue Phodrang. Through the cold months the birds feed in the wetlands and in fallow potato fields, and around the middle of February they set off on the long journey north again.

The people of the valley treat the tall grey birds with great affection. Since 1998, a festival has been held every year on 11 November in the courtyard of Gangtey Monastery to welcome them, with songs and dances that carry a message about protecting the cranes.

Care for the birds also shaped the way the valley received electricity. Instead of stringing wires on poles, the power cables were laid underground, because cranes can be killed when they fly into overhead lines. In the winter of 2024–25, about 700 cranes were counted across Bhutan, and most of them stayed in Phobjikha.

When do the cranes leave Phobjikha?', '“Around the middle of February they set off on the long journey north again.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-english', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'On 11 November', false, 1), ('B', 'Around the middle of February', true, 2), ('C', 'In the middle of summer', false, 3), ('D', 'Late in October', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Late every October, black-necked cranes fly south over the Himalayas from the Tibetan Plateau to spend the winter in Bhutan. Most of them settle in Phobjikha, a broad, marshy valley about 3,000 metres above sea level in Wangdue Phodrang. Through the cold months the birds feed in the wetlands and in fallow potato fields, and around the middle of February they set off on the long journey north again.

The people of the valley treat the tall grey birds with great affection. Since 1998, a festival has been held every year on 11 November in the courtyard of Gangtey Monastery to welcome them, with songs and dances that carry a message about protecting the cranes.

Care for the birds also shaped the way the valley received electricity. Instead of stringing wires on poles, the power cables were laid underground, because cranes can be killed when they fly into overhead lines. In the winter of 2024–25, about 700 cranes were counted across Bhutan, and most of them stayed in Phobjikha.

Why were the valley’s power cables laid underground?', '“The power cables were laid underground, because cranes can be killed when they fly into overhead lines.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-english', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Poles were too costly to carry up the valley', false, 1), ('B', 'Snow breaks overhead wires every winter', false, 2), ('C', 'The festival needed an open courtyard', false, 3), ('D', 'Cranes can be killed by flying into overhead lines', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Late every October, black-necked cranes fly south over the Himalayas from the Tibetan Plateau to spend the winter in Bhutan. Most of them settle in Phobjikha, a broad, marshy valley about 3,000 metres above sea level in Wangdue Phodrang. Through the cold months the birds feed in the wetlands and in fallow potato fields, and around the middle of February they set off on the long journey north again.

The people of the valley treat the tall grey birds with great affection. Since 1998, a festival has been held every year on 11 November in the courtyard of Gangtey Monastery to welcome them, with songs and dances that carry a message about protecting the cranes.

Care for the birds also shaped the way the valley received electricity. Instead of stringing wires on poles, the power cables were laid underground, because cranes can be killed when they fly into overhead lines. In the winter of 2024–25, about 700 cranes were counted across Bhutan, and most of them stayed in Phobjikha.

The word “fallow” in the first paragraph most nearly means', 'A fallow field is one left without a crop for a while; the cranes feed in such fields in winter.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-english', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'fenced off', false, 1), ('B', 'freshly ploughed', false, 2), ('C', 'flooded with water', false, 3), ('D', 'left unplanted for a season', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Late every October, black-necked cranes fly south over the Himalayas from the Tibetan Plateau to spend the winter in Bhutan. Most of them settle in Phobjikha, a broad, marshy valley about 3,000 metres above sea level in Wangdue Phodrang. Through the cold months the birds feed in the wetlands and in fallow potato fields, and around the middle of February they set off on the long journey north again.

The people of the valley treat the tall grey birds with great affection. Since 1998, a festival has been held every year on 11 November in the courtyard of Gangtey Monastery to welcome them, with songs and dances that carry a message about protecting the cranes.

Care for the birds also shaped the way the valley received electricity. Instead of stringing wires on poles, the power cables were laid underground, because cranes can be killed when they fly into overhead lines. In the winter of 2024–25, about 700 cranes were counted across Bhutan, and most of them stayed in Phobjikha.

Which statement is supported by the passage?', '“About 700 cranes were counted across Bhutan, and most of them stayed in Phobjikha.” The festival began in 1998.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-english', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The cranes stay in Phobjikha all year round.', false, 1), ('B', 'Most of the cranes counted in Bhutan in 2024–25 stayed in Phobjikha.', true, 2), ('C', 'Only about 70 cranes reach Bhutan each winter.', false, 3), ('D', 'The crane festival began in 2024.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Neither the nurse nor the doctors ______ told about the change in duty hours.', 'With “neither … nor”, the verb agrees with the nearer subject, “the doctors”, which is plural.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

I asked the children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'were', true, 1), ('B', 'was', false, 2), ('C', 'is', false, 3), ('D', 'has been', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Karma has worked at the district hospital ______ 2019.', '“Since” is used with a point in time (2019); “for” is used with a length of time.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

The poverty rates%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'by', false, 1), ('B', 'from', false, 2), ('C', 'since', true, 3), ('D', 'for', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What does “migratory” mean?', 'Migratory birds, such as the black-necked crane, move between regions with the seasons.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What does “equestrian” mean?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Moving from one region to another with the seasons', true, 1), ('B', 'Hunting only at night', false, 2), ('C', 'Living in one place all its life', false, 3), ('D', 'Feeding only on fish', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

By the time we reached the hall, the prize-giving ______.', 'An action finished before another past action takes the past perfect: “had ended”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word or phrase that correctly completes the sentence.

The government%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'already ends', false, 1), ('B', 'was already end', false, 2), ('C', 'has already ended', false, 3), ('D', 'had already ended', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Herders in the high valleys are used to ______ in very cold weather.', '“Be used to” (be accustomed to) is followed by the -ing form.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'worked', false, 1), ('B', 'be work', false, 2), ('C', 'work', false, 3), ('D', 'working', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The cranes arrived ______ the end of October.', 'The fixed phrase is “at the end of”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'on', false, 1), ('B', 'at', true, 2), ('C', 'in', false, 3), ('D', 'to', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following makes a correct distinction between “eligible” and “legible”?', 'Only graduates are eligible for the exam; the doctor’s handwriting was hardly legible.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following makes a correct distinction between “adverse” and “averse”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Eligible means qualified or allowed to do something; legible means clear enough to be read.', true, 1), ('B', 'Both mean qualified to apply.', false, 2), ('C', 'Both mean easy to read.', false, 3), ('D', 'Legible means qualified; eligible means easy to read.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following usages of the word “hibernate” is correct?', 'To hibernate is to spend the winter in a deep sleep or rest.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following usages of the word “tortuous” is correct?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Some bears hibernate in caves through the winter.', true, 1), ('B', 'The hibernate river flooded the fields.', false, 2), ('C', 'The bus hibernated quickly down the hill.', false, 3), ('D', 'She hibernated her friend with a gift.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The selection board will ______ every application closely before choosing the candidates.', 'To scrutinise is to examine something carefully and in detail.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word that will correctly complete the sentence.

Cultivation is%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'scribble', false, 1), ('B', 'scatter', false, 2), ('C', 'scorch', false, 3), ('D', 'scrutinise', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose one word for: “a doctor who treats diseases of the skin”.', 'A dermatologist treats skin; a cardiologist treats the heart; a dentist the teeth; an optician makes glasses.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Optician', false, 1), ('B', 'Cardiologist', false, 2), ('C', 'Dermatologist', true, 3), ('D', 'Dentist', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Handle the old manuscript gently; its pages are FRAGILE.', 'Fragile means delicate and easily broken or damaged.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'valuable', false, 1), ('B', 'colourful', false, 2), ('C', 'heavy', false, 3), ('D', 'easily broken', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The lake was PLACID in the early morning.', 'Placid means calm and not disturbed.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'calm', true, 1), ('B', 'deep', false, 2), ('C', 'muddy', false, 3), ('D', 'frozen', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The TENACIOUS student solved the problem after many attempts.', 'Tenacious means holding firmly to a purpose; not giving up.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'noisy', false, 1), ('B', 'lazy', false, 2), ('C', 'determined', true, 3), ('D', 'careless', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The cranes are CONSPICUOUS against the brown fields.', 'Conspicuous means standing out and easy to notice.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'silent', false, 1), ('B', 'afraid', false, 2), ('C', 'hidden', false, 3), ('D', 'easy to see', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The seeds lay DORMANT in the soil until the rains came.', 'Dormant means alive but not active for a time.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'inactive', true, 1), ('B', 'rotten', false, 2), ('C', 'growing fast', false, 3), ('D', 'burnt', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “vacant”?', 'A vacant seat is empty; an occupied one is taken.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'free', false, 1), ('B', 'occupied', true, 2), ('C', 'empty', false, 3), ('D', 'unused', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “frequent”?', 'Frequent means happening often; rare means seldom happening.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'usual', false, 1), ('B', 'rare', true, 2), ('C', 'common', false, 3), ('D', 'regular', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “gradual”?', 'A gradual change happens slowly; a sudden one happens all at once.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'slow', false, 1), ('B', 'steady', false, 2), ('C', 'gentle', false, 3), ('D', 'sudden', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “visible”?', 'Visible means able to be seen; invisible means unable to be seen.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'invisible', true, 1), ('B', 'clear', false, 2), ('C', 'obvious', false, 3), ('D', 'seen', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “stingy”?', 'A stingy person does not like to give; a generous person gives freely.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'generous', true, 1), ('B', 'miserly', false, 2), ('C', 'careful', false, 3), ('D', 'mean', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In a queue of 41 patients at a hospital, Ugyen is 17th from the front. What is his position from the back?', '41 − 17 + 1 = 25th.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'In a horse race%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '26th', false, 1), ('B', '23rd', false, 2), ('C', '24th', false, 3), ('D', '25th', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In a race, Pelden finished first. Tandin finished before Yangchen but after Lhamo. Kezang finished after Yangchen. Who finished third?', 'The order is Pelden, Lhamo, Tandin, Yangchen, Kezang, so Tandin is third.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Karma is heavier than Sonam%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Kezang', false, 1), ('B', 'Tandin', true, 2), ('C', 'Lhamo', false, 3), ('D', 'Yangchen', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A school’s enrolment rose from 480 to 552 students. What was the percentage increase?', 'Increase = 552 − 480 = 72; 72 ÷ 480 × 100 = 15%.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A number increases from 20 to 30%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '72%', false, 1), ('B', '13%', false, 2), ('C', '15%', true, 3), ('D', '12%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '35% of a number is 84. What is the number?', '84 ÷ 0.35 = 240.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like '3 is 80\% of what number?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '294', false, 1), ('B', '210', false, 2), ('C', '240', true, 3), ('D', '250', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A health assistant gives 18 vaccinations an hour. How many does she give in 6½ hours?', '18 × 6.5 = 117.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'rates-and-cost'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '126', false, 1), ('B', '108', false, 2), ('C', '113', false, 3), ('D', '117', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which letter comes next in the series?

D  G  K  P  ?', 'The gaps grow by one: +3, +4, +5, +6. P (16) + 6 = V (22).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

a  z  b%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'U', false, 1), ('B', 'T', false, 2), ('C', 'V', true, 3), ('D', 'W', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Seven health workers meet, and each shakes hands once with every other. How many handshakes are there?', '7 × 6 ÷ 2 = 21.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'counting'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Five teams from Thimphu%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '49', false, 1), ('B', '14', false, 2), ('C', '21', true, 3), ('D', '42', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which pair of letters comes next in the series?

AZ  BY  CX  ?', 'The first letter moves forward (A, B, C, D) and the second moves back from the end (Z, Y, X, W): DW.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

b  e  h%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'DV', false, 1), ('B', 'XD', false, 2), ('C', 'DW', true, 3), ('D', 'EW', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

2, 7, 14, 23, 34, ?', 'Each term is two less than a square: 2²−2, 3²−2, 4²−2, 5²−2, 6²−2, so next is 7² − 2 = 47.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '46', false, 1), ('B', '47', true, 2), ('C', '45', false, 3), ('D', '49', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

6, 11, 21, 41, 81, ?', 'Each term is doubled and 1 is taken away: 81 × 2 − 1 = 161.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '160', false, 1), ('B', '121', false, 2), ('C', '161', true, 3), ('D', '162', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If:
4 ★ 3 = 19
5 ★ 2 = 27
2 ★ 7 = 11
then 6 ★ 4 = ?', 'Rule: square the first number and add the second. 16 + 3 = 19, 25 + 2 = 27, 4 + 7 = 11, so 36 + 4 = 40.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-patterns'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If:
2, 3 = 10%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '36', false, 1), ('B', '24', false, 2), ('C', '40', true, 3), ('D', '28', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Crane is to bird as trout is to:', 'A crane is a kind of bird; a trout is a kind of fish.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Fish', true, 1), ('B', 'Water', false, 2), ('C', 'River', false, 3), ('D', 'Net', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Stethoscope is to doctor as chisel is to:', 'A stethoscope is a doctor’s tool; a chisel is a carpenter’s tool.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Tailor', false, 1), ('B', 'Pilot', false, 2), ('C', 'Carpenter', true, 3), ('D', 'Farmer', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If you unscramble the letters NARCE, you get the name of a:', 'NARCE unscrambles to CRANE.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'word-puzzles'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If you unscramble the letters YKANE%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Bird', true, 1), ('B', 'River', false, 2), ('C', 'Tool', false, 3), ('D', 'Fruit', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which word is the odd one out: kilometre, metre, litre, centimetre?', 'Kilometre, metre and centimetre measure length; a litre measures volume.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'odd-one-out'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which letter combination is the odd one out?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Kilometre', false, 1), ('B', 'Litre', true, 2), ('C', 'Centimetre', false, 3), ('D', 'Metre', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Statements: All nurses at the hospital wear white uniforms. Sonam wears a white uniform.

Conclusions:
I. Sonam is a nurse at the hospital.
II. Some people who wear white uniforms are nurses.', 'Others besides nurses may wear white, so I does not follow; since the nurses wear white, some people in white are nurses, so II follows.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Both follow', false, 1), ('B', 'Only conclusion I follows', false, 2), ('C', 'Only conclusion II follows', true, 3), ('D', 'Neither follows', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If three days after tomorrow is Sunday, what day was yesterday?', 'Three days after tomorrow is four days from today, so today is Wednesday and yesterday was Tuesday.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Pema Dorji and Kesang Choden are two children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Thursday', false, 1), ('B', 'Tuesday', true, 2), ('C', 'Monday', false, 3), ('D', 'Wednesday', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is 2/5 of 3/4 of 200?', '3/4 of 200 = 150; 2/5 of 150 = 60.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'fractions'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Sonam and Pema were each given an apple pie%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '75', false, 1), ('B', '60', true, 2), ('C', '80', false, 3), ('D', '150', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Nu. 4,500 is shared between Dawa and Choden in the ratio 4 : 5. How much does Choden get?', '4 + 5 = 9 parts; one part = 4,500 ÷ 9 = 500; Choden gets 5 × 500 = Nu. 2,500.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ratio-and-proportion'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'There are 24 students in a class%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 2,000', false, 1), ('B', 'Nu. 2,500', true, 2), ('C', 'Nu. 2,250', false, 3), ('D', 'Nu. 900', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Compare Column A and Column B.

Column A: 2⁶
Column B: 6²', '2⁶ = 64 and 6² = 36.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'quantitative-comparison'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Compare Column A and Column B.

Column A: 27%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Column B is greater', false, 1), ('B', 'The two quantities are equal', false, 2), ('C', 'The relationship cannot be determined', false, 3), ('D', 'Column A is greater', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Jigme walks 5 km north and then 12 km east. How far is he from his starting point in a straight line?', '5² + 12² = 25 + 144 = 169, and √169 = 13 km.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'directions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which two statements are needed%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '13 km', true, 1), ('B', '7 km', false, 2), ('C', '17 km', false, 3), ('D', '15 km', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A bus leaves Thimphu at 9:45 a.m. and the journey takes 3 hours 40 minutes. When does it arrive?', '9:45 + 3 h = 12:45; + 40 min = 1:25 p.m.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'I am a time of the day%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1:25 p.m.', true, 1), ('B', '12:25 p.m.', false, 2), ('C', '1:15 p.m.', false, 3), ('D', '1:35 p.m.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which vitamin does the human skin make when it is exposed to sunlight?', 'Sunlight on the skin lets the body make vitamin D, which helps keep bones strong.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Vitamin C', false, 1), ('B', 'Vitamin D', true, 2), ('C', 'Vitamin A', false, 3), ('D', 'Vitamin B12', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which is the longest bone in the human body?', 'The femur, in the thigh, is the longest bone in the body.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Femur (thigh bone)', true, 1), ('B', 'Tibia (shin bone)', false, 2), ('C', 'Spine', false, 3), ('D', 'Humerus (upper-arm bone)', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figures and answer the question.

Each figure is a triangle of dots. How many dots will Figure 5 have?', '1, 3, 6, 10: each new row adds one more dot than the last (+2, +3, +4), so Figure 5 has 10 + 5 = 15.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'figure-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which spiral figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b32-dots.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '16', false, 1), ('B', '12', false, 2), ('C', '14', false, 3), ('D', '15', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Statistics Bureau, Population and Housing Census 2005 and 2017) and answer the question.

By how many years did the total life expectancy rise from 2005 to 2017?', '70.2 − 66.3 = 3.9 years. Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005 and 2017 (reported by Kuensel).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-life.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '4.9 years', false, 1), ('B', '2.9 years', false, 2), ('C', '3.9 years', true, 3), ('D', '3.1 years', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Statistics Bureau, Population and Housing Census 2005 and 2017) and answer the question.

In 2017, how many more years could a woman expect to live than a man?', '71.7 − 68.8 = 2.9 years. Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005 and 2017 (reported by Kuensel).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-life.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3.9 years', false, 1), ('B', '1.2 years', false, 2), ('C', '4.8 years', false, 3), ('D', '2.9 years', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Statistics Bureau, Population and Housing Census 2005 and 2017) and answer the question.

Which group gained the most years of life expectancy between 2005 and 2017, and by how much?', 'Females 71.7 − 66.9 = 4.8; males 68.8 − 65.7 = 3.1; total 70.2 − 66.3 = 3.9. Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005 and 2017 (reported by Kuensel).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-life.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Males, by 3.1 years', false, 1), ('B', 'Females, by 4.8 years', true, 2), ('C', 'Females, by 2.9 years', false, 3), ('D', 'Total, by 3.9 years', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Statistics Bureau, Population and Housing Census 2005 and 2017) and answer the question.

By what percentage did the total life expectancy rise from 2005 to 2017 (to the nearest whole number)?', '3.9 ÷ 66.3 × 100 ≈ 5.9%, about 6%. Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005 and 2017 (reported by Kuensel).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-life.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '5%', false, 1), ('B', '8%', false, 2), ('C', '4%', false, 3), ('D', '6%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Ministry of Health, Annual Health Bulletin 2024) and answer the question.

How many health facilities of the three kinds were there altogether?', '55 + 187 + 557 = 799. Source: Ministry of Health, Annual Health Bulletin 2024 (as cited in The Druk Journal and The Lancet Regional Health – Southeast Asia).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-facilities.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '799', true, 1), ('B', '789', false, 2), ('C', '742', false, 3), ('D', '612', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Ministry of Health, Annual Health Bulletin 2024) and answer the question.

How many more primary health centres than hospitals were there?', '187 − 55 = 132. Source: Ministry of Health, Annual Health Bulletin 2024 (as cited in The Druk Journal and The Lancet Regional Health – Southeast Asia).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-facilities.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '370', false, 1), ('B', '142', false, 2), ('C', '132', true, 3), ('D', '122', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Ministry of Health, Annual Health Bulletin 2024) and answer the question.

The number of outreach clinics was about how many times the number of primary health centres?', '557 ÷ 187 ≈ 2.98, about 3 times. Source: Ministry of Health, Annual Health Bulletin 2024 (as cited in The Druk Journal and The Lancet Regional Health – Southeast Asia).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-facilities.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 3 times', true, 1), ('B', 'About 10 times', false, 2), ('C', 'About 2 times', false, 3), ('D', 'About 4 times', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Ministry of Health, Annual Health Bulletin 2024) and answer the question.

The hospitals had 1,660 in-patient beds in all. On average, about how many beds did each hospital have?', '1,660 ÷ 55 ≈ 30.2, about 30 beds. Source: Ministry of Health, Annual Health Bulletin 2024 (as cited in The Druk Journal and The Lancet Regional Health – Southeast Asia).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'advanced', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-facilities.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 3', false, 1), ('B', 'About 30', true, 2), ('C', 'About 55', false, 3), ('D', 'About 9', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the information (real figure; source: Ministry of Health data, quoted by UNICEF in April 2024) and answer the question.

In 2023, 99.6% of Bhutanese children under one year of age received all three doses of the pentavalent vaccine. At this rate, how many of 11,000 such children would NOT have received all three doses?', '100% − 99.6% = 0.4%; 0.4% of 11,000 = 44. Source: UNICEF press release “UNICEF commends Bhutan for vaccinating almost all children with life-saving vaccines”, April 2024, quoting Ministry of Health data.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '44', true, 1), ('B', '4', false, 2), ('C', '440', false, 3), ('D', '96', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

In which month did the centre see the most patients?', '210 patients in May.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-clinic.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'May', true, 1), ('B', 'February', false, 2), ('C', 'June', false, 3), ('D', 'April', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

How many more patients were seen in May than in January?', '210 − 120 = 90.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-clinic.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '90', true, 1), ('B', '75', false, 2), ('C', '45', false, 3), ('D', '60', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

What was the mean number of patients per month over the six months?', '(120 + 150 + 135 + 180 + 210 + 165) ÷ 6 = 960 ÷ 6 = 160.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-clinic.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '165', false, 1), ('B', '160', true, 2), ('C', '150', false, 3), ('D', '155', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

Between which two months was the largest fall in patients?', 'May to June fell by 210 − 165 = 45; February to March fell by only 15.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-clinic.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'April and May', false, 1), ('B', 'February and March', false, 2), ('C', 'March and April', false, 3), ('D', 'May and June', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

In how many months were more than 150 patients seen?', 'April (180), May (210) and June (165); February had exactly 150.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-clinic.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '4', false, 1), ('B', '3', true, 2), ('C', '2', false, 3), ('D', '5', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

For how long did the health worker rest during the walk?', 'The line is flat (8 km) from 2 to 3 hours: a rest of 1 hour.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'distance-time-graphs'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-walk.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3 hours', false, 1), ('B', '2 hours', false, 2), ('C', '30 minutes', false, 3), ('D', '1 hour', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

What was her speed during the first 2 hours?', '8 km ÷ 2 h = 4 km/h.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'distance-time-graphs'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-walk.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2 km/h', false, 1), ('B', '6 km/h', false, 2), ('C', '4 km/h', true, 3), ('D', '8 km/h', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

What was her average speed for the whole 4 hours, including the rest?', '12 km ÷ 4 h = 3 km/h.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'distance-time-graphs'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, '/papers/soma/b32-walk.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '12 km/h', false, 1), ('B', '2 km/h', false, 2), ('C', '3 km/h', true, 3), ('D', '4 km/h', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Donors at a blood donation camp, by blood group

| Blood group | Men | Women | Total |
|---|---|---|---|
| O | 34 | 26 | 60 |
| A | 18 | 14 | 32 |
| B | 25 | 21 | 46 |
| AB | 7 | 5 | 12 |

How many people gave blood at the camp?', '60 + 32 + 46 + 12 = 150.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '84', false, 1), ('B', '160', false, 2), ('C', '140', false, 3), ('D', '150', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Donors at a blood donation camp, by blood group

| Blood group | Men | Women | Total |
|---|---|---|---|
| O | 34 | 26 | 60 |
| A | 18 | 14 | 32 |
| B | 25 | 21 | 46 |
| AB | 7 | 5 | 12 |

What percentage of the donors had blood group O?', '60 ÷ 150 × 100 = 40%.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '45%', false, 1), ('B', '34%', false, 2), ('C', '60%', false, 3), ('D', '40%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Donors at a blood donation camp, by blood group

| Blood group | Men | Women | Total |
|---|---|---|---|
| O | 34 | 26 | 60 |
| A | 18 | 14 | 32 |
| B | 25 | 21 | 46 |
| AB | 7 | 5 | 12 |

How many more men than women gave blood?', 'Men 34 + 18 + 25 + 7 = 84; women 26 + 14 + 21 + 5 = 66; 84 − 66 = 18.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '18', true, 1), ('B', '66', false, 2), ('C', '12', false, 3), ('D', '84', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Donors at a blood donation camp, by blood group

| Blood group | Men | Women | Total |
|---|---|---|---|
| O | 34 | 26 | 60 |
| A | 18 | 14 | 32 |
| B | 25 | 21 | 46 |
| AB | 7 | 5 | 12 |

Each donor gave 450 ml of blood. How much blood was collected from group B donors?', '46 × 450 ml = 20,700 ml = 20.7 litres.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '14.4 litres', false, 1), ('B', '20.7 litres', true, 2), ('C', '2.07 litres', false, 3), ('D', '207 litres', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is the median of 12, 7, 3, 9, 15 and 10?', 'In order: 3, 7, 9, 10, 12, 15. With six values the median is the mean of the middle two: (9 + 10) ÷ 2 = 9.5.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '10', false, 1), ('B', '9', false, 2), ('C', '11', false, 3), ('D', '9.5', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The mean weight of five newborn babies is 3.2 kg. A sixth baby weighing 3.8 kg is born. What is the new mean weight?', '5 × 3.2 = 16 kg; 16 + 3.8 = 19.8 kg; 19.8 ÷ 6 = 3.3 kg.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'averages'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A participant in Druk Super Star%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3.25 kg', false, 1), ('B', '3.4 kg', false, 2), ('C', '3.5 kg', false, 3), ('D', '3.3 kg', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which type of graph best shows how a hospital’s yearly budget is divided among medicines, salaries, equipment and other costs?', 'Parts of one whole are shown with a pie chart.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'choosing-graphs'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which type of graph would you use%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Distance–time graph', false, 1), ('B', 'Line graph', false, 2), ('C', 'Pie chart', true, 3), ('D', 'Scatter graph', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figure and answer the question.

Each triangle uses the same rule to get the number in its centre from its three corner numbers. What is the missing number?', 'The centre is the product of the corners: 2 × 3 × 4 = 24, 1 × 5 × 6 = 30, so 3 × 3 × 5 = 45.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which flag figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b32-triangles.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '45', true, 1), ('B', '40', false, 2), ('C', '11', false, 3), ('D', '35', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཡི་གུ།
ཨ་པ་ལུ།
ང་ སློབ་གྲྭ་ནང་ ལེགས་ཤོམ་སྦེ་ སྡོད་དེ་ཡོད། ཚེས་ ༥ ལས་ ང་བཅས་ཀྱི་ རྒྱུགས་ འགོ་བཙུགས་འོང་། དེ་འབདཝ་ལས་ ང་ ཉིནམ་རེ་ ཆུ་ཚོད་ ༣ ལྷབ་དོ་ཡོད། ང་གི་ ཆ་རོགས་ བདེ་ཆེན་གྱིས་ ང་ལུ་ རྩིས་ སླབ་བྱིན་དོ་ཡོད། རྒྱུགས་ ཚར་ཞིནམ་ལས་ ང་ ཚེས་ ༢༠ ལུ་ ཁྱིམ་ནང་ ལོག་འོང་། ཨ་མ་ལུ་ ང་གི་ བཀྲ་ཤིས་བདེ་ལེགས་ ཞུ་གནང་།
བུམོ་ བཀྲ་ཤིས་སྒྲོལ་མ།

ཡི་གུ་འདི་ ག་ལུ་ བྲིས་ཡི་ག?

(To whom is the letter written?)', 'To her father (ཨ་པ་ལུ།).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-dzongkha', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བདེ་ཆེན', false, 1), ('B', 'སློབ་དཔོན', false, 2), ('C', 'ཨ་མ', false, 3), ('D', 'ཨ་པ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཡི་གུ།
ཨ་པ་ལུ།
ང་ སློབ་གྲྭ་ནང་ ལེགས་ཤོམ་སྦེ་ སྡོད་དེ་ཡོད། ཚེས་ ༥ ལས་ ང་བཅས་ཀྱི་ རྒྱུགས་ འགོ་བཙུགས་འོང་། དེ་འབདཝ་ལས་ ང་ ཉིནམ་རེ་ ཆུ་ཚོད་ ༣ ལྷབ་དོ་ཡོད། ང་གི་ ཆ་རོགས་ བདེ་ཆེན་གྱིས་ ང་ལུ་ རྩིས་ སླབ་བྱིན་དོ་ཡོད། རྒྱུགས་ ཚར་ཞིནམ་ལས་ ང་ ཚེས་ ༢༠ ལུ་ ཁྱིམ་ནང་ ལོག་འོང་། ཨ་མ་ལུ་ ང་གི་ བཀྲ་ཤིས་བདེ་ལེགས་ ཞུ་གནང་།
བུམོ་ བཀྲ་ཤིས་སྒྲོལ་མ།

རྒྱུགས་ ཚེས་ ག་དེམ་ཅིག་ལས་ འགོ་བཙུགས་འོང་ག?

(From which date will the exams start?)', 'From the 5th (ཚེས་ ༥ ལས་).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-dzongkha', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '༣', false, 1), ('B', '༥', true, 2), ('C', '༡༥', false, 3), ('D', '༢༠', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཡི་གུ།
ཨ་པ་ལུ།
ང་ སློབ་གྲྭ་ནང་ ལེགས་ཤོམ་སྦེ་ སྡོད་དེ་ཡོད། ཚེས་ ༥ ལས་ ང་བཅས་ཀྱི་ རྒྱུགས་ འགོ་བཙུགས་འོང་། དེ་འབདཝ་ལས་ ང་ ཉིནམ་རེ་ ཆུ་ཚོད་ ༣ ལྷབ་དོ་ཡོད། ང་གི་ ཆ་རོགས་ བདེ་ཆེན་གྱིས་ ང་ལུ་ རྩིས་ སླབ་བྱིན་དོ་ཡོད། རྒྱུགས་ ཚར་ཞིནམ་ལས་ ང་ ཚེས་ ༢༠ ལུ་ ཁྱིམ་ནང་ ལོག་འོང་། ཨ་མ་ལུ་ ང་གི་ བཀྲ་ཤིས་བདེ་ལེགས་ ཞུ་གནང་།
བུམོ་ བཀྲ་ཤིས་སྒྲོལ་མ།

བཀྲ་ཤིས་སྒྲོལ་མ་ ཉིནམ་རེ་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ ལྷབ་དོ་ཡོདཔ་སྨོ?

(How many hours a day does Tashi Drolma study?)', 'Three hours a day.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-dzongkha', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '༣', true, 1), ('B', '༢༠', false, 2), ('C', '༢', false, 3), ('D', '༥', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཡི་གུ།
ཨ་པ་ལུ།
ང་ སློབ་གྲྭ་ནང་ ལེགས་ཤོམ་སྦེ་ སྡོད་དེ་ཡོད། ཚེས་ ༥ ལས་ ང་བཅས་ཀྱི་ རྒྱུགས་ འགོ་བཙུགས་འོང་། དེ་འབདཝ་ལས་ ང་ ཉིནམ་རེ་ ཆུ་ཚོད་ ༣ ལྷབ་དོ་ཡོད། ང་གི་ ཆ་རོགས་ བདེ་ཆེན་གྱིས་ ང་ལུ་ རྩིས་ སླབ་བྱིན་དོ་ཡོད། རྒྱུགས་ ཚར་ཞིནམ་ལས་ ང་ ཚེས་ ༢༠ ལུ་ ཁྱིམ་ནང་ ལོག་འོང་། ཨ་མ་ལུ་ ང་གི་ བཀྲ་ཤིས་བདེ་ལེགས་ ཞུ་གནང་།
བུམོ་ བཀྲ་ཤིས་སྒྲོལ་མ།

བདེ་ཆེན་གྱིས་ བཀྲ་ཤིས་སྒྲོལ་མ་ལུ་ ག་ཅི་ སླབ་བྱིན་དོ་ཡོདཔ་སྨོ?

(What is Dechen teaching Tashi Drolma?)', 'Mathematics (རྩིས).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-dzongkha', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྩིས', true, 1), ('B', 'རྫོང་ཁ', false, 2), ('C', 'ཚན་རིག', false, 3), ('D', 'ལོ་རྒྱུས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཡི་གུ།
ཨ་པ་ལུ།
ང་ སློབ་གྲྭ་ནང་ ལེགས་ཤོམ་སྦེ་ སྡོད་དེ་ཡོད། ཚེས་ ༥ ལས་ ང་བཅས་ཀྱི་ རྒྱུགས་ འགོ་བཙུགས་འོང་། དེ་འབདཝ་ལས་ ང་ ཉིནམ་རེ་ ཆུ་ཚོད་ ༣ ལྷབ་དོ་ཡོད། ང་གི་ ཆ་རོགས་ བདེ་ཆེན་གྱིས་ ང་ལུ་ རྩིས་ སླབ་བྱིན་དོ་ཡོད། རྒྱུགས་ ཚར་ཞིནམ་ལས་ ང་ ཚེས་ ༢༠ ལུ་ ཁྱིམ་ནང་ ལོག་འོང་། ཨ་མ་ལུ་ ང་གི་ བཀྲ་ཤིས་བདེ་ལེགས་ ཞུ་གནང་།
བུམོ་ བཀྲ་ཤིས་སྒྲོལ་མ།

བཀྲ་ཤིས་སྒྲོལ་མ་ ཁྱིམ་ནང་ ནམ་ ལོག་འོང་ག?

(When will Tashi Drolma come home?)', 'After the exams, on the 20th.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b32-dzongkha', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚེས་ ༡༥ ལུ', false, 1), ('B', 'རྒྱུགས་ མ་འགོ་བཙུགས་པའི་ ཧེ་མ་ ཚེས་ ༣ ལུ', false, 2), ('C', 'ཚེས་ ༥ ལུ', false, 3), ('D', 'རྒྱུགས་ ཚར་ཞིནམ་ལས་ ཚེས་ ༢༠ ལུ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཉི་ཟེར” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཉི་ཟེར”?)', '“ཉི་ཟེར” (sunshine, sun rays) and “ཉི་འོད” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 288.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐར་མ', false, 1), ('B', 'ཉི་འོད', true, 2), ('C', 'ཟླཝ', false, 3), ('D', 'མུན་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ངོ་ཚ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ངོ་ཚ”?)', '“ངོ་ཚ” (shame, shyness) and “སྐྱེངས” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 209.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ན་ཚ', false, 1), ('B', 'ཚན་རིག', false, 2), ('C', 'སྐྱེངས', true, 3), ('D', 'སྒོ་ར', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ནུས་ཤུགས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ནུས་ཤུགས”?)', '“ནུས་ཤུགས” (strength, energy) and “ནུས་སྟོབས” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 491.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ནུས་སྟོབས', true, 1), ('B', 'ལོ་རྒྱུས', false, 2), ('C', 'ཉེས་པ', false, 3), ('D', 'ངལ་གསོ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“སྐྱེ་ཡུལ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “སྐྱེ་ཡུལ”?)', '“སྐྱེ་ཡུལ” (birthplace, homeland) and “སྐྱེ་ས” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 43.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལམ་ཁ', false, 1), ('B', 'སྐྱེ་ས', true, 2), ('C', 'ཐབ་ཚང', false, 3), ('D', 'ཚོང་ཁང', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དམ་བཅའ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “དམ་བཅའ”?)', '“དམ་བཅའ” (promise, vow) and “ཁས་བླངས” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 427.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཞུ་ཡིག', false, 1), ('B', 'ཁས་བླངས', true, 2), ('C', 'དྲི་བ', false, 3), ('D', 'བཀག་ཆ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ང་བཅས་ སློབ་གྲྭ་ལུ་ གཅིག་ཁར་ འགྱོཝ་ཨིན། ཁྱིམ་ལུ་ ______ ལོག་འོངམ་ཨིན།

(Fill the blank with the opposite: “We go to school TOGETHER. We come back home ___.”)', 'The opposite of གཅིག་ཁར (together) is སོ་སོར (separately). Source: DDC Dzongkha-English Dictionary, p. 229.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གཅིག་ཁར', false, 1), ('B', 'ཧ་ལས', false, 2), ('C', 'ནངས་པ', false, 3), ('D', 'སོ་སོར', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ཨ་པ་ ཉི་ཤར་ལུ་ ལོངམ་ཨིན། ______ ལུ་ ཉལཝ་ཨིན།

(Fill the blank with the opposite: “Father gets up at SUNRISE. He goes to bed at ___.”)', 'The opposite of ཉི་ཤར (sunrise) is ཉི་ནུབ (sunset). Source: DDC Dzongkha-English Dictionary, p. 288.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ནངས་པ', false, 1), ('B', 'ཉི་ནུབ', true, 2), ('C', 'ཉི་མ', false, 3), ('D', 'ཉི་ཤར', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“གཤིན་པོ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “གཤིན་པོ”?)', '“གཤིན་པོ” and “གསོན་པོ” are opposites (dead / alive). Source: DDC Dzongkha-English Dictionary, p. 994.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གསོན་པོ', true, 1), ('B', 'རོ', false, 2), ('C', 'ན་ཚ', false, 3), ('D', 'ངན་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“གོང་མ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “གོང་མ”?)', '“གོང་མ” and “འོག་མ” are opposites (higher, upper / lower). Source: DDC Dzongkha-English Dictionary, p. 114.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འོག་མ', true, 1), ('B', 'ཆེ་བ', false, 2), ('C', 'བར་མ', false, 3), ('D', 'མཐོ་བ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ངན་སྤྱོད” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “ངན་སྤྱོད”?)', '“ངན་སྤྱོད” and “བཟང་སྤྱོད” are opposites (bad conduct / good conduct). Source: DDC Dzongkha-English Dictionary, p. 203.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བཟང་སྤྱོད', true, 1), ('B', 'ཉེས་པ', false, 2), ('C', 'དྲི་བ', false, 3), ('D', 'ངན་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་ལུ་ བླམ་གྱི་ ______ ཐོབ་ཅི།

(I received the lama''s ___ (written message).)', 'A written message from a lama is called གསུང་འཕྲིན, the honorific of ཡིག་འཕྲིན. Source: DDC Dzongkha-English Dictionary, p. 879.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དྲི་བ', false, 1), ('B', 'ཡིག་འཕྲིན', false, 2), ('C', 'གསུང་འཕྲིན', true, 3), ('D', 'ཞུ་ཡིག', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

སློབ་དཔོན་གྱི་ ______ ཚེས་ ༡༠ ལུ་ ཨིན།

(The teacher''s ___ (birthday) is on the 10th.)', 'For a respected person, the honorific of སྐྱེས་ཚེས (birthday) is འཁྲུངས་ཚེས. Source: DDC Dzongkha-English Dictionary, p. 45.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐྱེས་ཚེས', false, 1), ('B', 'ཟླཝ', false, 2), ('C', 'སྐྱེས་ལོ', false, 3), ('D', 'འཁྲུངས་ཚེས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གི་ ______ ཚེས་ ༡༨ ལུ་ ཨིན།

(My ___ (birthday) is on the 18th.)', 'Honorific words are never used for oneself, so the plain word སྐྱེས་ཚེས is correct. Source: DDC Dzongkha-English Dictionary, p. 45.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འཁྲུངས་ཚེས', false, 1), ('B', 'སྐྱེས་ལོ', false, 2), ('C', 'སྐྱེས་ཚེས', true, 3), ('D', 'གཟིམ་ས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱི་ ______ བསིལ་ཡི།

(The lama shed ___ (tears).)', 'For a lama, the honorific of མིག་ཆུ (tear) is སྤྱན་ཆབ; “to cry” (hon.) is སྤྱན་ཆབ་བསིལ. Source: DDC Dzongkha-English Dictionary, p. 684.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མིག་ཆུ', false, 1), ('B', 'ན་ཚ', false, 2), ('C', 'ཆུ', false, 3), ('D', 'སྤྱན་ཆབ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་ ______ ནང་ བཞུགས་ཡོད།

(The lama is in his ___ (bedroom).)', 'A lama''s bedroom is called གཟིམ་ས, the honorific of ཉལ་ས. Source: DDC Dzongkha-English Dictionary, p. 287.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཉལ་ས', false, 1), ('B', 'གཟིམ་ས', true, 2), ('C', 'ཐབ་ཚང', false, 3), ('D', 'སྒོ་ར', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཆོས་______་དཔེ་དེབ།

(Choose the correct genitive particle: “a book of the dharma (religion)”.)', 'The genitive particle is written ཀྱི after ད, བ and ས. “ཆོས” ends in ས, so: ཆོས་ཀྱི་དཔེ་དེབ། (The Grammar of Dzongkha, ch. 4, p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འི', false, 1), ('B', 'ཀྱི', true, 2), ('C', 'གི', false, 3), ('D', 'གྱི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཀུན་ལེགས་______་ཡི་གུ་ བྲིས་ཡི།

(Choose the correct ergative particle: “Kuenleg wrote a letter.”)', 'The ergative particle is written ཀྱིས after ད, བ and ས. “ཀུན་ལེགས” ends in ས, so: ཀུན་ལེགས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གིས', false, 1), ('B', 'གྱིས', false, 2), ('C', 'ཡིས', false, 3), ('D', 'ཀྱིས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ང་ ཐིམ་ཕུ་ ______ ཡི་གུ་ བྲིས་དོ།

(Choose the correct word: “I am writing a letter FROM Thimphu.”)', '“From” is shown by the ablative suffix ལས, e.g. ཕུན་ཚོགས་གླིང་ལས་ “from Phuentsholing” (The Grammar of Dzongkha, ch. 4, p. 104).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གི', false, 1), ('B', 'དང', false, 2), ('C', 'ལུ', false, 3), ('D', 'ལས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “written message” is correct?)', 'Written message is spelt ཡིག་འཕྲིན. Source: DDC Dzongkha-English Dictionary, p. 879.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡིགས་འཕྲིན', false, 1), ('B', 'ཡིག་ཕྲིན', false, 2), ('C', 'ཡིག་འཕྲེན', false, 3), ('D', 'ཡིག་འཕྲིན', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “crane” (the bird) is correct?)', 'Crane is spelt བྱ་ཁྲུང་ཁྲུང. Source: DDC Dzongkha-English Dictionary, p. 607.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-32"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བྱ་ཁྲུང་ཁྲུངས', false, 1), ('B', 'བྱ་ཁྲུན་ཁྲུང', false, 2), ('C', 'བྱ་ཀྲུང་ཀྲུང', false, 3), ('D', 'བྱ་ཁྲུང་ཁྲུང', true, 4)) as v(label, body, ok, pos);

commit;
