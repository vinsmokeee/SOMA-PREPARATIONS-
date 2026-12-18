-- Claude-written PE practice questions, loaded as drafts (awaiting review) for /admin/ai/review.

begin;

insert into public.topics (subject_id, slug, name) select id, 'averages', 'Averages' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'bar-charts', 'Bar charts' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'choosing-graphs', 'Choosing graphs' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'figure-series', 'Figure series' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'line-charts', 'Line charts' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'pie-charts', 'Pie charts' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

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

insert into public.topics (subject_id, slug, name) select id, 'ratio-and-proportion', 'Ratio and proportion' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'time-and-calendars', 'Time and calendars' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'time-and-work', 'Time and work' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'word-puzzles', 'Word puzzles' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The red panda is a small, reddish-brown mammal with a long, ringed tail. In Bhutan it is found mostly in cool mountain forests of fir between about 2,400 and 3,700 metres above sea level, where bamboo grows thickly beneath the trees. In spite of its name, it is not a close cousin of the giant panda, but like the giant panda it lives mainly on bamboo leaves and shoots.

Bhutan’s first nationwide survey of the animal, published in 2024, did not depend on catching or even seeing it. Instead, researchers collected droppings in the forest and studied them in the laboratory. In this way they identified at least 302 different red pandas, although they had searched only about six percent of the country. Many of the animals were living outside protected areas.

The red panda still faces serious threats. New roads and the cutting of timber and bamboo break up its forest home, while grazing cattle and village dogs disturb it, and a warmer climate may change the forests it needs. The animal is protected under Schedule I of Bhutan’s Forest and Nature Conservation Act of 1995.

According to the passage, at about what height above sea level is the red panda mostly found in Bhutan?', '“found mostly in cool mountain forests of fir between about 2,400 and 3,700 metres above sea level”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-english', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Between about 4,000 and 5,000 metres', false, 1), ('B', 'Below 1,000 metres', false, 2), ('C', 'Between about 2,400 and 3,700 metres', true, 3), ('D', 'Only near the snowline', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The red panda is a small, reddish-brown mammal with a long, ringed tail. In Bhutan it is found mostly in cool mountain forests of fir between about 2,400 and 3,700 metres above sea level, where bamboo grows thickly beneath the trees. In spite of its name, it is not a close cousin of the giant panda, but like the giant panda it lives mainly on bamboo leaves and shoots.

Bhutan’s first nationwide survey of the animal, published in 2024, did not depend on catching or even seeing it. Instead, researchers collected droppings in the forest and studied them in the laboratory. In this way they identified at least 302 different red pandas, although they had searched only about six percent of the country. Many of the animals were living outside protected areas.

The red panda still faces serious threats. New roads and the cutting of timber and bamboo break up its forest home, while grazing cattle and village dogs disturb it, and a warmer climate may change the forests it needs. The animal is protected under Schedule I of Bhutan’s Forest and Nature Conservation Act of 1995.

How did the researchers identify the red pandas in the survey?', '“researchers collected droppings in the forest and studied them in the laboratory”; the survey “did not depend on catching or even seeing it”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-english', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'By counting them from aircraft', false, 1), ('B', 'By catching and tagging the animals', false, 2), ('C', 'By asking villagers how many they had seen', false, 3), ('D', 'By studying droppings collected in the forest', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The red panda is a small, reddish-brown mammal with a long, ringed tail. In Bhutan it is found mostly in cool mountain forests of fir between about 2,400 and 3,700 metres above sea level, where bamboo grows thickly beneath the trees. In spite of its name, it is not a close cousin of the giant panda, but like the giant panda it lives mainly on bamboo leaves and shoots.

Bhutan’s first nationwide survey of the animal, published in 2024, did not depend on catching or even seeing it. Instead, researchers collected droppings in the forest and studied them in the laboratory. In this way they identified at least 302 different red pandas, although they had searched only about six percent of the country. Many of the animals were living outside protected areas.

The red panda still faces serious threats. New roads and the cutting of timber and bamboo break up its forest home, while grazing cattle and village dogs disturb it, and a warmer climate may change the forests it needs. The animal is protected under Schedule I of Bhutan’s Forest and Nature Conservation Act of 1995.

Why may the real number of red pandas in Bhutan be higher than 302?', '“at least 302 … although they had searched only about six percent of the country”: most of the country was not searched, so more animals may live there.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-english', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Red pandas are larger than giant pandas', false, 1), ('B', 'The survey counted only young animals', false, 2), ('C', 'The droppings were lost before they could be studied', false, 3), ('D', 'Only about six percent of the country was searched', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The red panda is a small, reddish-brown mammal with a long, ringed tail. In Bhutan it is found mostly in cool mountain forests of fir between about 2,400 and 3,700 metres above sea level, where bamboo grows thickly beneath the trees. In spite of its name, it is not a close cousin of the giant panda, but like the giant panda it lives mainly on bamboo leaves and shoots.

Bhutan’s first nationwide survey of the animal, published in 2024, did not depend on catching or even seeing it. Instead, researchers collected droppings in the forest and studied them in the laboratory. In this way they identified at least 302 different red pandas, although they had searched only about six percent of the country. Many of the animals were living outside protected areas.

The red panda still faces serious threats. New roads and the cutting of timber and bamboo break up its forest home, while grazing cattle and village dogs disturb it, and a warmer climate may change the forests it needs. The animal is protected under Schedule I of Bhutan’s Forest and Nature Conservation Act of 1995.

The phrase “break up” in the third paragraph most nearly means', 'Roads and the cutting of trees break up the forest, that is, they divide it into separate patches.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-english', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'divide into separate pieces', true, 1), ('B', 'repair and join', false, 2), ('C', 'make warmer', false, 3), ('D', 'burn down', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The red panda is a small, reddish-brown mammal with a long, ringed tail. In Bhutan it is found mostly in cool mountain forests of fir between about 2,400 and 3,700 metres above sea level, where bamboo grows thickly beneath the trees. In spite of its name, it is not a close cousin of the giant panda, but like the giant panda it lives mainly on bamboo leaves and shoots.

Bhutan’s first nationwide survey of the animal, published in 2024, did not depend on catching or even seeing it. Instead, researchers collected droppings in the forest and studied them in the laboratory. In this way they identified at least 302 different red pandas, although they had searched only about six percent of the country. Many of the animals were living outside protected areas.

The red panda still faces serious threats. New roads and the cutting of timber and bamboo break up its forest home, while grazing cattle and village dogs disturb it, and a warmer climate may change the forests it needs. The animal is protected under Schedule I of Bhutan’s Forest and Nature Conservation Act of 1995.

Which of the following is NOT mentioned in the passage as a threat to the red panda?', 'The passage names roads, timber and bamboo cutting, grazing cattle, village dogs and a warmer climate; forest fires are not mentioned.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-english', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'New roads', false, 1), ('B', 'Forest fires', true, 2), ('C', 'Village dogs', false, 3), ('D', 'A warmer climate', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

By the end of this year, the new factory ______ more than 10,000 bags of cement.', '“By the end of this year” looks back from a point in the future at a finished action, so it takes the future perfect: “will have produced”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

The poverty rates%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'is producing', false, 1), ('B', 'will have produced', true, 2), ('C', 'produced', false, 3), ('D', 'has produced', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The supervisor insisted ______ checking every machine himself.', 'The verb “insist” is followed by the preposition “on” (insist on doing something).', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'on', true, 1), ('B', 'for', false, 2), ('C', 'in', false, 3), ('D', 'at', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The manager, together with his two assistants, ______ visiting the plant today.', 'The subject is “the manager” (singular); a phrase beginning “together with” does not change the number of the subject, so the verb is “is”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

I asked the children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'are', false, 1), ('B', 'have been', false, 2), ('C', 'were', false, 3), ('D', 'is', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The worker ______ machine broke down was given a new one.', 'The blank shows possession (the worker’s machine), so the relative pronoun is “whose”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word or phrase that correctly completes the sentence.

The government%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'which', false, 1), ('B', 'whom', false, 2), ('C', 'who', false, 3), ('D', 'whose', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The weaving centre has been running ______ 2015.', 'A point in time (2015) after the present perfect continuous takes “since”; “for” is used with a length of time (for ten years).', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'since', true, 1), ('B', 'for', false, 2), ('C', 'during', false, 3), ('D', 'at', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following makes a correct distinction between “raise” and “rise”?', 'The company will raise wages (raise takes an object); prices rise every year (rise takes no object).', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following makes a correct distinction between “adverse” and “averse”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Both mean to sell goods.', false, 1), ('B', 'To raise is to lift or increase something; to rise is to go up by itself.', true, 2), ('C', 'To rise is to lift something; to raise is to go up by itself.', false, 3), ('D', 'Both mean to fall down.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following usages of the word “canopy” is correct?', 'A canopy is a covering overhead; the forest canopy is the layer formed by the tops of the trees.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following usages of the word “tortuous” is correct?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The canopy of the river was very deep.', false, 1), ('B', 'The red panda rested high in the forest canopy, hidden by the leaves.', true, 2), ('C', 'She canopied the answer quickly.', false, 3), ('D', 'He drank a canopy of tea.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What does “apprentice” mean?', 'An apprentice learns a craft or trade, such as carpentry, from an experienced worker.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What does “equestrian” mean?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'A tax paid on goods', false, 1), ('B', 'A machine that cuts wood', false, 2), ('C', 'A person who learns a trade by working under a skilled worker', true, 3), ('D', 'A person who owns a factory', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Lower taxes were offered as an ______ to firms that set up factories in the south.', 'An incentive is something that encourages a person or firm to do something; an incident is an event, insistence is a firm demand, and an ingredient is part of a mixture.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word that will correctly complete the sentence.

Cultivation is%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'incident', false, 1), ('B', 'ingredient', false, 2), ('C', 'insistence', false, 3), ('D', 'incentive', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose one word for: “a person who starts and runs a business, taking on the financial risk in the hope of profit”.', 'An entrepreneur sets up and runs a business and takes the risk; an employee works for someone else, a consumer buys goods, and an auditor checks accounts.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Auditor', false, 1), ('B', 'Employee', false, 2), ('C', 'Consumer', false, 3), ('D', 'Entrepreneur', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The red panda is an ELUSIVE animal that few visitors ever see.', 'Elusive means difficult to find, see or catch.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'noisy', false, 1), ('B', 'common', false, 2), ('C', 'dangerous', false, 3), ('D', 'hard to find or catch', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The family lives in a SECLUDED valley far from the main road.', 'Secluded means quiet, private and away from other people.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'dry', false, 1), ('B', 'flat', false, 2), ('C', 'crowded', false, 3), ('D', 'quiet and hidden away', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

At dusk the animals come down from the trees to FORAGE.', 'To forage is to search widely for food.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'play', false, 1), ('B', 'search for food', true, 2), ('C', 'fight', false, 3), ('D', 'sleep', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Good roads are CRUCIAL for small industries in the east.', 'Crucial means extremely important; deciding success or failure.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'very important', true, 1), ('B', 'harmful', false, 2), ('C', 'useless', false, 3), ('D', 'costly', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

New orders helped the AILING factory to recover.', 'Ailing means unwell or in difficulty; an ailing firm is doing badly.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'successful', false, 1), ('B', 'newly built', false, 2), ('C', 'very large', false, 3), ('D', 'in poor condition', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “bold”?', 'Bold means brave and confident; timid means shy and easily frightened.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'daring', false, 1), ('B', 'timid', true, 2), ('C', 'brave', false, 3), ('D', 'fearless', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “diligent”?', 'Diligent means hardworking and careful; lazy means unwilling to work.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'conscientious', false, 1), ('B', 'hardworking', false, 2), ('C', 'industrious', false, 3), ('D', 'lazy', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “robust”?', 'Robust means strong and healthy; frail means weak and easily hurt.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'frail', true, 1), ('B', 'vigorous', false, 2), ('C', 'sturdy', false, 3), ('D', 'strong', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “obscure”?', 'Obscure means not well known or hard to see; its opposite is well known.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'unknown', false, 1), ('B', 'well known', true, 2), ('C', 'hidden', false, 3), ('D', 'little known', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “feeble”?', 'Feeble means weak; powerful means having great strength.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'faint', false, 1), ('B', 'powerful', true, 2), ('C', 'weak', false, 3), ('D', 'flimsy', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'At a morning assembly the workers stand in one row. Karma is 11th from the left and 17th from the right. How many workers are in the row?', '11 + 17 − 1 = 27 (Karma is counted twice).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'In a horse race%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '27', true, 1), ('B', '29', false, 2), ('C', '28', false, 3), ('D', '26', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In one day, machine P makes more bottles than machine Q but fewer than machine R. Machine S makes fewer than Q, and machine T makes the most. Which machine makes the fewest bottles?', 'Order from most to fewest: T, R, P, Q, S. Machine S makes the fewest.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Karma is heavier than Sonam%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'P', false, 1), ('B', 'S', true, 2), ('C', 'R', false, 3), ('D', 'Q', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is 45% of 380?', '0.45 × 380 = 171 (50% = 190 and 5% = 19; 190 − 19 = 171).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like '3 is 80\% of what number?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '181', false, 1), ('B', '171', true, 2), ('C', '161', false, 3), ('D', '190', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A cement plant produced 2,800 tonnes in March and 3,136 tonnes in April. By what percentage did production rise?', 'Rise = 3,136 − 2,800 = 336; 336 ÷ 2,800 × 100 = 12%. (10.7% is 336 ÷ 3,136, the wrong base.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A number increases from 20 to 30%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '10.7%', false, 1), ('B', '33.6%', false, 2), ('C', '15%', false, 3), ('D', '12%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A workshop sells a table for Nu. 4,680 after giving a 10% discount on the marked price. What is the marked price?', 'Selling price = 90% of the marked price, so the marked price = 4,680 ÷ 0.9 = Nu. 5,200. (Adding 10% of 4,680 gives 5,148, which is wrong.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 5,148', false, 1), ('B', 'Nu. 4,212', false, 2), ('C', 'Nu. 5,200', true, 3), ('D', 'Nu. 5,000', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A machine fills 450 bottles in 30 minutes. Working at the same rate, how many bottles does it fill in 2 hours 10 minutes?', '450 ÷ 30 = 15 bottles a minute; 2 hours 10 minutes = 130 minutes; 15 × 130 = 1,950.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-work'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1,950', true, 1), ('B', '2,100', false, 2), ('C', '1,650', false, 3), ('D', '1,800', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which letter comes next in the series?

Y  U  P  J  ?', 'The letters move back 4, 5, 6 places, so next they move back 7: J (10) − 7 = C (3).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

a  z  b%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'C', true, 1), ('B', 'D', false, 2), ('C', 'E', false, 3), ('D', 'B', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which pair of letters comes next in the series?

CY  FV  IS  ?', 'The first letter moves forward three places (C, F, I, L) and the second moves back three places (Y, V, S, P), giving LP.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

b  e  h%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'LP', true, 1), ('B', 'MP', false, 2), ('C', 'LQ', false, 3), ('D', 'KP', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

4, 5, 9, 18, 34, ?', 'The differences are 1, 4, 9, 16 (the square numbers), so the next difference is 25: 34 + 25 = 59.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '50', false, 1), ('B', '61', false, 2), ('C', '52', false, 3), ('D', '59', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If:
3, 4 = 25
5, 12 = 169
6, 8 = 100
then 8, 15 = ?', 'Rule: add the squares of the two numbers. 9 + 16 = 25, 25 + 144 = 169, 36 + 64 = 100, so 64 + 225 = 289.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-patterns'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If:
2, 3 = 10%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '289', true, 1), ('B', '23', false, 2), ('C', '120', false, 3), ('D', '17', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Anvil is to blacksmith as easel is to:', 'A blacksmith shapes metal on an anvil; a painter rests the canvas on an easel while working.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Painter', true, 1), ('B', 'Tailor', false, 2), ('C', 'Carpenter', false, 3), ('D', 'Potter', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Factory is to manufacture as farm is to:', 'Goods are manufactured in a factory; crops are cultivated on a farm.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Borrow', false, 1), ('B', 'Repair', false, 2), ('C', 'Teach', false, 3), ('D', 'Cultivate', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If you unscramble the letters GENNIE, you get the name of a(n):', 'GENNIE unscrambles to ENGINE, a machine.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'word-puzzles'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If you unscramble the letters YKANE%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Bird', false, 1), ('B', 'Fruit', false, 2), ('C', 'Machine', true, 3), ('D', 'River', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which word is the odd one out: hammer, chisel, saw, timber?', 'A hammer, a chisel and a saw are tools; timber is the material that is worked on.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'odd-one-out'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which letter combination is the odd one out?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Chisel', false, 1), ('B', 'Saw', false, 2), ('C', 'Timber', true, 3), ('D', 'Hammer', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Statements: All machines in the hall are electric. Some electric machines are noisy.

Conclusions:
I. Some machines in the hall are noisy.
II. Some noisy things are electric.', 'The noisy electric machines need not be in the hall, so I does not follow. “Some electric machines are noisy” means some noisy things are electric, so II follows.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Only conclusion I follows', false, 1), ('B', 'Neither conclusion follows', false, 2), ('C', 'Both follow', false, 3), ('D', 'Only conclusion II follows', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If today is Thursday, what day of the week will it be 45 days from today?', '45 = 6 × 7 + 3, so 45 days on is the same as 3 days on: Thursday + 3 = Sunday.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Pema Dorji and Kesang Choden are two children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Friday', false, 1), ('B', 'Monday', false, 2), ('C', 'Sunday', true, 3), ('D', 'Saturday', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A factory labels its crates with one letter from A, B and C followed by one digit from 1 to 5 (for example B4). How many different labels are possible?', 'Each of the 3 letters can go with each of the 5 digits: 3 × 5 = 15.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'counting'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Five teams from Thimphu%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '10', false, 1), ('B', '15', true, 2), ('C', '8', false, 3), ('D', '30', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In a factory, 2/5 of the workers pack goods and 1/4 work on the machines. The remaining 84 workers drive and load trucks. How many workers are there in all?', '2/5 + 1/4 = 13/20, so the remaining 7/20 of the workers = 84; 1/20 = 12, and the total is 20 × 12 = 240.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'fractions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Sonam and Pema were each given an apple pie%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '210', false, 1), ('B', '240', true, 2), ('C', '280', false, 3), ('D', '336', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Two partners share a profit of Nu. 72,000 in the ratio 5 : 3. How much is the larger share?', '5 + 3 = 8 parts; one part = 72,000 ÷ 8 = 9,000; the larger share is 5 × 9,000 = Nu. 45,000.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ratio-and-proportion'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'There are 24 students in a class%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 48,000', false, 1), ('B', 'Nu. 40,000', false, 2), ('C', 'Nu. 45,000', true, 3), ('D', 'Nu. 27,000', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Compare Column A and Column B.

Column A: the number of seconds in 2 hours
Column B: the number of minutes in 5 days', 'Column A: 2 × 60 × 60 = 7,200. Column B: 5 × 24 × 60 = 7,200. They are equal.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'quantitative-comparison'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Compare Column A and Column B.

Column A: 27%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Column B is greater', false, 1), ('B', 'The relationship cannot be determined', false, 2), ('C', 'Column A is greater', false, 3), ('D', 'The two quantities are equal', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A delivery van leaves the factory, drives 5 km north and then 12 km west. How far is it from the factory in a straight line?', 'The two legs are at right angles: √(5² + 12²) = √(25 + 144) = √169 = 13 km.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'directions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which two statements are needed%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '13 km', true, 1), ('B', '7 km', false, 2), ('C', '17 km', false, 3), ('D', '15 km', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A night shift starts at 9:40 p.m. and lasts 8 hours 35 minutes. At what time does it end?', '9:40 p.m. + 8 hours = 5:40 a.m.; 5:40 + 35 minutes = 6:15 a.m.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'I am a time of the day%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '5:15 a.m.', false, 1), ('B', '6:05 a.m.', false, 2), ('C', '6:15 a.m.', true, 3), ('D', '6:25 a.m.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following is the main raw material used to make cement?', 'Cement is made mainly by heating limestone (with a smaller amount of clay); coal is burnt as the fuel, not used as the raw material.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Copper ore', false, 1), ('B', 'Coal', false, 2), ('C', 'Limestone', true, 3), ('D', 'Granite', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which gas, linked to global warming, is mainly released into the air when coal is burnt in a factory boiler?', 'Burning coal (mostly carbon) produces carbon dioxide, the main greenhouse gas from burning fuels; oxygen is used up, not released, and helium and neon are not produced.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Carbon dioxide', true, 1), ('B', 'Helium', false, 2), ('C', 'Oxygen', false, 3), ('D', 'Neon', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figures and answer the question.

On each clock face the hand moves on by a rule. To which number will the hand point in Figure 5?', 'The hand points to 12, 2, 5 and 9: it moves on 2, 3, 4 hours, so next it moves 5 hours: 9 + 5 = 14, which is 2 on a clock face.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which spiral figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b47-clocks.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1', false, 1), ('B', '12', false, 2), ('C', '2', true, 3), ('D', '3', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (real figures; source: National Statistics Bureau, National Accounts Statistics 2025) and answer the question.

What angle at the centre does the “Secondary sector” slice make?', '31.67% of 360° = 0.3167 × 360 ≈ 114.0°. Source: National Statistics Bureau, National Accounts Statistics 2025 (shares of GDP by sector, 2024), as reported by Bhutan Today and BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-sectors.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 120°', false, 1), ('B', 'About 104°', false, 2), ('C', 'About 114°', true, 3), ('D', 'About 51°', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (real figures; source: National Statistics Bureau, National Accounts Statistics 2025) and answer the question.

About how many times the share of the primary sector is the share of the services sector?', '54.18 ÷ 14.15 ≈ 3.83, about 3.8 times. (1.7 times is services compared with the secondary sector: 54.18 ÷ 31.67 ≈ 1.71.) Source: National Statistics Bureau, National Accounts Statistics 2025 (shares of GDP by sector, 2024), as reported by Bhutan Today and BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-sectors.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 2.8 times', false, 1), ('B', 'About 4.8 times', false, 2), ('C', 'About 3.8 times', true, 3), ('D', 'About 1.7 times', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (real figures; source: National Statistics Bureau, National Accounts Statistics 2025) and answer the question.

Bhutan’s GDP in 2024 was about Nu. 280 billion. About how much of it came from the secondary sector?', '31.67% of 280 = 0.3167 × 280 ≈ Nu. 88.7 billion (the NSB gives Nu. 88,682.47 million). Source: National Statistics Bureau, National Accounts Statistics 2025 (shares of GDP by sector, 2024), as reported by Bhutan Today and BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-sectors.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About Nu. 31.7 billion', false, 1), ('B', 'About Nu. 88.7 billion', true, 2), ('C', 'About Nu. 151.7 billion', false, 3), ('D', 'About Nu. 39.6 billion', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (real figures; source: National Statistics Bureau, National Accounts Statistics 2025) and answer the question.

In 2023 the secondary sector’s share of GDP was 29.40%. By how many percentage points did its share rise in 2024?', '31.67 − 29.40 = 2.27 percentage points. Source: National Statistics Bureau, National Accounts Statistics 2025 (shares of GDP by sector, 2024), as reported by Bhutan Today and BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-sectors.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2.27', true, 1), ('B', '1.27', false, 2), ('C', '2.37', false, 3), ('D', '7.72', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Department of Industry, Annual Industry Report 2024–2025) and answer the question.

By how many did the number of active cottage industry licences increase from 2023 to 2025?', '11,154 − 9,738 = 1,416. (676 is the rise from 2024 to 2025 and 740 the rise from 2023 to 2024.) Source: Department of Industry (Ministry of Industry, Commerce and Employment), Annual Industry Report 2024–2025, as reported by BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-licences.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1,316', false, 1), ('B', '740', false, 2), ('C', '676', false, 3), ('D', '1,416', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Department of Industry, Annual Industry Report 2024–2025) and answer the question.

By about what percentage did the number of active cottage licences grow from 2024 to 2025?', 'Rise = 11,154 − 10,478 = 676; 676 ÷ 10,478 × 100 ≈ 6.45%, about 6.5%. (6.1% uses 2025 as the base; 7.6% is the 2023–2024 growth; 14.5% is 2023–2025.) Source: Department of Industry (Ministry of Industry, Commerce and Employment), Annual Industry Report 2024–2025, as reported by BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-licences.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 14.5%', false, 1), ('B', 'About 6.1%', false, 2), ('C', 'About 7.6%', false, 3), ('D', 'About 6.5%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Department of Industry, Annual Industry Report 2024–2025) and answer the question.

By about what percentage did the number of active medium industry licences fall from 2023 to 2024?', 'Fall = 911 − 777 = 134; 134 ÷ 911 × 100 ≈ 14.7%. (17.2% divides by 777 instead of 911.) Source: Department of Industry (Ministry of Industry, Commerce and Employment), Annual Industry Report 2024–2025, as reported by BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'advanced', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-licences.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 17.2%', false, 1), ('B', 'About 14.7%', true, 2), ('C', 'About 5.7%', false, 3), ('D', 'About 9.9%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Department of Industry, Annual Industry Report 2024–2025) and answer the question.

Active industrial licences in Bhutan

| Year | All active licences | Licences in the services sector |
|---|---|---|
| 2024 | 29,819 | 23,954 |
| 2025 | 30,666 | 24,463 |

By about what percentage did the number of all active licences grow from 2024 to 2025?', 'Rise = 30,666 − 29,819 = 847; 847 ÷ 29,819 × 100 ≈ 2.84%, about 2.8% (the report says “nearly three per cent”). 2.1% is the growth of services licences (509 ÷ 23,954). Source: Department of Industry (Ministry of Industry, Commerce and Employment), Annual Industry Report 2024–2025, as reported by BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 2.1%', false, 1), ('B', 'About 2.8%', true, 2), ('C', 'About 4.2%', false, 3), ('D', 'About 8.5%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Department of Industry, Annual Industry Report 2024–2025) and answer the question.

Active industrial licences in Bhutan

| Year | All active licences | Licences in the services sector |
|---|---|---|
| 2024 | 29,819 | 23,954 |
| 2025 | 30,666 | 24,463 |

In 2025, about what percentage of all active licences were in the services sector?', '24,463 ÷ 30,666 × 100 ≈ 79.8%, about 80% (“nearly 80 percent” in the report). Source: Department of Industry (Ministry of Industry, Commerce and Employment), Annual Industry Report 2024–2025, as reported by BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 90%', false, 1), ('B', 'About 70%', false, 2), ('C', 'About 60%', false, 3), ('D', 'About 80%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Department of Industry, Annual Industry Report 2024–2025) and answer the question.

Active industrial licences in Bhutan

| Year | All active licences | Licences in the services sector |
|---|---|---|
| 2024 | 29,819 | 23,954 |
| 2025 | 30,666 | 24,463 |

How many active licences in 2025 were NOT in the services sector?', '30,666 − 24,463 = 6,203. (5,865 is the 2024 figure: 29,819 − 23,954.) Source: Department of Industry (Ministry of Industry, Commerce and Employment), Annual Industry Report 2024–2025, as reported by BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '7,203', false, 1), ('B', '5,865', false, 2), ('C', '6,203', true, 3), ('D', '6,103', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Output of four workshops in one day

| Workshop | Workers | Items made |
|---|---|---|
| W | 12 | 300 |
| X | 15 | 345 |
| Y | 8 | 216 |
| Z | 10 | 240 |

Which workshop made the most items per worker?', 'Items per worker: W 300 ÷ 12 = 25, X 345 ÷ 15 = 23, Y 216 ÷ 8 = 27, Z 240 ÷ 10 = 24. Workshop Y is the highest.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Y', true, 1), ('B', 'W', false, 2), ('C', 'Z', false, 3), ('D', 'X', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Output of four workshops in one day

| Workshop | Workers | Items made |
|---|---|---|
| W | 12 | 300 |
| X | 15 | 345 |
| Y | 8 | 216 |
| Z | 10 | 240 |

How many items did the four workshops make altogether?', '300 + 345 + 216 + 240 = 1,101.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1,011', false, 1), ('B', '1,201', false, 2), ('C', '1,110', false, 3), ('D', '1,101', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

What was the average (mean) number of mats woven by the five workers?', '42 + 36 + 48 + 30 + 39 = 195; 195 ÷ 5 = 39.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-output.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '40', false, 1), ('B', '42', false, 2), ('C', '39', true, 3), ('D', '38', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

How many of the five workers wove MORE than the average number of mats?', 'The average is 39. Only Dorji (42) and Sonam (48) are above it; Kinga (39) is equal to it, not above.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-output.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2', true, 1), ('B', '3', false, 2), ('C', '4', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

Between which two months did the factory’s electricity use increase the most?', 'Changes: Jan–Feb +150, Feb–Mar −250, Mar–Apr +400, Apr–May +150, May–Jun −250. The biggest rise is March to April (+400 units).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-power.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'May and June', false, 1), ('B', 'January and February', false, 2), ('C', 'April and May', false, 3), ('D', 'March and April', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

What was the average monthly electricity use over the six months?', '1,200 + 1,350 + 1,100 + 1,500 + 1,650 + 1,400 = 8,200; 8,200 ÷ 6 ≈ 1,366.7, about 1,367 units.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-power.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 1,375 units', false, 1), ('B', 'About 1,333 units', false, 2), ('C', 'About 1,367 units', true, 3), ('D', 'About 1,410 units', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

In how many of the six months did the factory use more than 1,300 units?', 'February (1,350), April (1,500), May (1,650) and June (1,400): 4 months.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-power.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3', false, 1), ('B', '2', false, 2), ('C', '4', true, 3), ('D', '5', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

For how long did the truck stand still?', 'The line is flat at 60 km from 8:30 to 9:15, a stop of 45 minutes.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-truck.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1 hour 30 minutes', false, 1), ('B', '45 minutes', true, 2), ('C', '30 minutes', false, 3), ('D', '1 hour 15 minutes', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

What was the truck’s speed after the stop?', 'From 9:15 to 10:45 (1.5 hours) it went from 60 km to 150 km, i.e. 90 km: 90 ÷ 1.5 = 60 km/h. (40 km/h is the speed before the stop.)', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, '/papers/soma/b47-truck.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '90 km/h', false, 1), ('B', '60 km/h', true, 2), ('C', '40 km/h', false, 3), ('D', '45 km/h', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The weekly wages (Nu.) of seven workers are 3,200; 2,800; 3,500; 2,900; 3,100; 4,000 and 2,800. What is the median wage?', 'In order: 2,800; 2,800; 2,900; 3,100; 3,200; 3,500; 4,000. The middle (4th) value is Nu. 3,100.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 3,100', true, 1), ('B', 'Nu. 2,800', false, 2), ('C', 'Nu. 2,900', false, 3), ('D', 'Nu. 3,200', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The weekly wages (Nu.) of seven workers are 3,200; 2,800; 3,500; 2,900; 3,100; 4,000 and 2,800. What is the range of the wages?', 'Range = highest − lowest = 4,000 − 2,800 = Nu. 1,200.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 4,000', false, 1), ('B', 'Nu. 1,200', true, 2), ('C', 'Nu. 1,100', false, 3), ('D', 'Nu. 700', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The average daily output of five workers is 46 items. A sixth worker who makes 58 items a day joins them. What is the new average?', 'Total for five = 5 × 46 = 230; with the sixth worker 230 + 58 = 288; 288 ÷ 6 = 48.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'averages'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A participant in Druk Super Star%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '50', false, 1), ('B', '48', true, 2), ('C', '52', false, 3), ('D', '47', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A factory pays 20 workers Nu. 500 a day and 30 workers Nu. 600 a day. What is the average daily wage of all 50 workers?', 'Total = 20 × 500 + 30 × 600 = 10,000 + 18,000 = 28,000; 28,000 ÷ 50 = Nu. 560 (not the simple average 550, because there are more workers on Nu. 600).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'averages'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A participant in Druk Super Star%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 580', false, 1), ('B', 'Nu. 540', false, 2), ('C', 'Nu. 550', false, 3), ('D', 'Nu. 560', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which type of graph best shows how a company’s total spending in one year was divided between wages, raw materials, electricity and transport?', 'Parts of one whole are best shown with a pie chart.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'choosing-graphs'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which type of graph would you use%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Line graph', false, 1), ('B', 'Scatter graph', false, 2), ('C', 'Pie chart', true, 3), ('D', 'Pictogram', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figure and answer the question.

In each circle the number in the lower half comes from the two numbers in the upper half by the same rule. Which number replaces the question mark?', 'Rule: multiply the two upper numbers and subtract their sum. 4 × 6 − (4 + 6) = 14; 5 × 7 − (5 + 7) = 23; so 8 × 3 − (8 + 3) = 24 − 11 = 13.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which flag figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b47-circles.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '11', false, 1), ('B', '24', false, 2), ('C', '13', true, 3), ('D', '21', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ང་གི་གཡུས།
ང་གི་གཡུས་འདི་ ལུང་པ་ ཆུང་བ་ཅིག་ནང་ ཡོད། གཡུས་ཀྱི་ བྱང་ཕྱོགས་ལུ་ རི་ མཐོ་བ་ཅིག་ ཡོད། རི་གུ་ ནགས་ཚལ་ སྟུག་པོ་ ཡོད། གཡུས་ཀྱི་ ལྷོ་ཕྱོགས་ལུ་ གཙང་ཆུ་ཅིག་ ཡོད། གཙང་ཆུ་གུ་ ཟམ་པ་ཅིག་ ཡོད།
གཡུས་ནང་ ཁྱིམ་ ཉི་ཤུ་ཙམ་ ཡོད། ལྷ་ཁང་ རྙིངམ་ཅིག་ གཡུས་ཀྱི་ ལྟག་ལུ་ ཡོད། གཡུས་མི་ མང་ཤོས་ཅིག་ སོ་ནམ་པ་ ཨིན། ཞིང་ནང་ འབྲུ་དང་ ཨེ་མ་ སྐྱེ། སྟོན་ཀ་ ཞིང་ཚུ་ སེརཔོ་ ཨིན།

གཡུས་ཀྱི་ བྱང་ཕྱོགས་ལུ་ ག་ཅི་ ཡོདཔ་སྨོ?

(What is to the north of the village?)', 'The passage says a high mountain (རི་ མཐོ་བ) is to the north; the river and the bridge are to the south, and no shop is mentioned (ཚོང་ཁང shop, DDC Dictionary p. 769). (Description of a place; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-dzongkha', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚོང་ཁང་ཅིག', false, 1), ('B', 'རི་ མཐོ་བ་ཅིག', true, 2), ('C', 'གཙང་ཆུ་ཅིག', false, 3), ('D', 'ཟམ་པ་ཅིག', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ང་གི་གཡུས།
ང་གི་གཡུས་འདི་ ལུང་པ་ ཆུང་བ་ཅིག་ནང་ ཡོད། གཡུས་ཀྱི་ བྱང་ཕྱོགས་ལུ་ རི་ མཐོ་བ་ཅིག་ ཡོད། རི་གུ་ ནགས་ཚལ་ སྟུག་པོ་ ཡོད། གཡུས་ཀྱི་ ལྷོ་ཕྱོགས་ལུ་ གཙང་ཆུ་ཅིག་ ཡོད། གཙང་ཆུ་གུ་ ཟམ་པ་ཅིག་ ཡོད།
གཡུས་ནང་ ཁྱིམ་ ཉི་ཤུ་ཙམ་ ཡོད། ལྷ་ཁང་ རྙིངམ་ཅིག་ གཡུས་ཀྱི་ ལྟག་ལུ་ ཡོད། གཡུས་མི་ མང་ཤོས་ཅིག་ སོ་ནམ་པ་ ཨིན། ཞིང་ནང་ འབྲུ་དང་ ཨེ་མ་ སྐྱེ། སྟོན་ཀ་ ཞིང་ཚུ་ སེརཔོ་ ཨིན།

གཙང་ཆུ་ ཕྱོགས་ ག་ཏེ་ལུ་ ཡོདཔ་སྨོ?

(On which side of the village is the river?)', 'The river (གཙང་ཆུ) is to the south (ལྷོ་ཕྱོགས, p. 1079). East ཤར་ཕྱོགས p. 979, west ནུབ་ཕྱོགས p. 489; ག་ཏེ ''where'' p. 103. (Description of a place; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-dzongkha', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ནུབ་ཕྱོགས', false, 1), ('B', 'བྱང་ཕྱོགས', false, 2), ('C', 'ཤར་ཕྱོགས', false, 3), ('D', 'ལྷོ་ཕྱོགས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ང་གི་གཡུས།
ང་གི་གཡུས་འདི་ ལུང་པ་ ཆུང་བ་ཅིག་ནང་ ཡོད། གཡུས་ཀྱི་ བྱང་ཕྱོགས་ལུ་ རི་ མཐོ་བ་ཅིག་ ཡོད། རི་གུ་ ནགས་ཚལ་ སྟུག་པོ་ ཡོད། གཡུས་ཀྱི་ ལྷོ་ཕྱོགས་ལུ་ གཙང་ཆུ་ཅིག་ ཡོད། གཙང་ཆུ་གུ་ ཟམ་པ་ཅིག་ ཡོད།
གཡུས་ནང་ ཁྱིམ་ ཉི་ཤུ་ཙམ་ ཡོད། ལྷ་ཁང་ རྙིངམ་ཅིག་ གཡུས་ཀྱི་ ལྟག་ལུ་ ཡོད། གཡུས་མི་ མང་ཤོས་ཅིག་ སོ་ནམ་པ་ ཨིན། ཞིང་ནང་ འབྲུ་དང་ ཨེ་མ་ སྐྱེ། སྟོན་ཀ་ ཞིང་ཚུ་ སེརཔོ་ ཨིན།

གཡུས་ནང་ ཁྱིམ་ ག་དེམ་ཅིག་ ཡོདཔ་སྨོ?

(About how many houses are there in the village?)', 'The passage says about twenty houses (ཁྱིམ་ ཉི་ཤུ་ཙམ). Ten བཅུ p. 233, thirty སུམ་ཅུ p. 1011, fifty ལྔ་བཅུ p. 221. (Description of a place; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-dzongkha', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལྔ་བཅུ་ཙམ', false, 1), ('B', 'སུམ་ཅུ་ཙམ', false, 2), ('C', 'ཉི་ཤུ་ཙམ', true, 3), ('D', 'བཅུ་ཙམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ང་གི་གཡུས།
ང་གི་གཡུས་འདི་ ལུང་པ་ ཆུང་བ་ཅིག་ནང་ ཡོད། གཡུས་ཀྱི་ བྱང་ཕྱོགས་ལུ་ རི་ མཐོ་བ་ཅིག་ ཡོད། རི་གུ་ ནགས་ཚལ་ སྟུག་པོ་ ཡོད། གཡུས་ཀྱི་ ལྷོ་ཕྱོགས་ལུ་ གཙང་ཆུ་ཅིག་ ཡོད། གཙང་ཆུ་གུ་ ཟམ་པ་ཅིག་ ཡོད།
གཡུས་ནང་ ཁྱིམ་ ཉི་ཤུ་ཙམ་ ཡོད། ལྷ་ཁང་ རྙིངམ་ཅིག་ གཡུས་ཀྱི་ ལྟག་ལུ་ ཡོད། གཡུས་མི་ མང་ཤོས་ཅིག་ སོ་ནམ་པ་ ཨིན། ཞིང་ནང་ འབྲུ་དང་ ཨེ་མ་ སྐྱེ། སྟོན་ཀ་ ཞིང་ཚུ་ སེརཔོ་ ཨིན།

གཡུས་མི་ མང་ཤོས་ཅིག་ ག་ཅི་ ཨིནམ་སྨོ?

(What are most of the villagers?)', 'Most villagers are farmers (སོ་ནམ་པ, p. 1023). Merchant ཚོང་པ p. 770, teacher སློབ་དཔོན p. 1037, forest guard ནགས་སྲུངཔ p. 481. (Description of a place; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-dzongkha', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ནགས་སྲུངཔ', false, 1), ('B', 'སློབ་དཔོན', false, 2), ('C', 'ཚོང་པ', false, 3), ('D', 'སོ་ནམ་པ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ང་གི་གཡུས།
ང་གི་གཡུས་འདི་ ལུང་པ་ ཆུང་བ་ཅིག་ནང་ ཡོད། གཡུས་ཀྱི་ བྱང་ཕྱོགས་ལུ་ རི་ མཐོ་བ་ཅིག་ ཡོད། རི་གུ་ ནགས་ཚལ་ སྟུག་པོ་ ཡོད། གཡུས་ཀྱི་ ལྷོ་ཕྱོགས་ལུ་ གཙང་ཆུ་ཅིག་ ཡོད། གཙང་ཆུ་གུ་ ཟམ་པ་ཅིག་ ཡོད།
གཡུས་ནང་ ཁྱིམ་ ཉི་ཤུ་ཙམ་ ཡོད། ལྷ་ཁང་ རྙིངམ་ཅིག་ གཡུས་ཀྱི་ ལྟག་ལུ་ ཡོད། གཡུས་མི་ མང་ཤོས་ཅིག་ སོ་ནམ་པ་ ཨིན། ཞིང་ནང་ འབྲུ་དང་ ཨེ་མ་ སྐྱེ། སྟོན་ཀ་ ཞིང་ཚུ་ སེརཔོ་ ཨིན།

ཞིང་ཚུ་ ནམ་ སེརཔོ་ ཨིནམ་སྨོ?

(When are the fields yellow?)', 'The fields are yellow in autumn (སྟོན་ཀ, p. 342). Winter དགུན p. 142, summer དབྱར p. 634, spring སོ་ཁ p. 1022; ནམ ''when'' p. 488. (Description of a place; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b47-dzongkha', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དགུན', false, 1), ('B', 'སོ་ཁ', false, 2), ('C', 'སྟོན་ཀ', true, 3), ('D', 'དབྱར', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཐབས་བྱུས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཐབས་བྱུས”?)', '“ཐབས་བྱུས” (strategy, policy) and “སྲིད་བྱུས” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 355 and 1029 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁ་བ', false, 1), ('B', 'མེ་ཏོག', false, 2), ('C', 'སྲིད་བྱུས', true, 3), ('D', 'ཟམ་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཆུ་ཚ་ཏོམ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཆུ་ཚ་ཏོམ”?)', '“ཆུ་ཚ་ཏོམ” (hot water) and “ཆུ་ཚན” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 253 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཤིང་ཏོག', false, 1), ('B', 'ཆུ་ཚན', true, 2), ('C', 'ཟམ་པ', false, 3), ('D', 'ཨེ་མ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཆུ་གཏེར” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཆུ་གཏེར”?)', '“ཆུ་གཏེར” (ocean) and “རྒྱ་མཚོ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 251 and 169 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ནགས་ཚལ', false, 1), ('B', 'ཁ་བ', false, 2), ('C', 'ཤིང', false, 3), ('D', 'རྒྱ་མཚོ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཟུར་གསུམ་མ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཟུར་གསུམ་མ”?)', '“ཟུར་གསུམ་མ” (triangle) and “གྲུ་གསུམ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 842 and 123 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྟ', false, 1), ('B', 'ཨེ་མ', false, 2), ('C', 'ལྷ་ཁང', false, 3), ('D', 'གྲུ་གསུམ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“སྦྲང་རྩི” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “སྦྲང་རྩི”?)', '“སྦྲང་རྩི” (honey) and “སྦྱང” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 657 and 654 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚྭ', false, 1), ('B', 'ཁྱི', false, 2), ('C', 'ཤིང', false, 3), ('D', 'སྦྱང', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ཁྱི་འདི་ གཏུམ་པོ་ མེན། ______ ཨིན།

(Fill the blank with the opposite: “This dog is not FIERCE. It is ___.”)', 'The opposite of གཏུམ་པོ (fierce) is ཞི་བ (calm, peaceful). Source: DDC Dzongkha-English Dictionary, pp. 323 and 810 (marked OPP); ཁྱི dog p. 78.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གཏུམ་པོ', false, 1), ('B', 'ཞི་བ', true, 2), ('C', 'སེརཔོ', false, 3), ('D', 'སྟུག་པོ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ཤིང་འདི་ ཕྲ་ མེན། ______ ཨིན།

(Fill the blank with the opposite: “This tree is not SMALL. It is ___.”)', 'The opposite of ཕྲ (small, thin) is སྦོམ (big). Source: DDC Dzongkha-English Dictionary, pp. 585 and 653 (marked OPP); ཤིང tree p. 980.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕྲ', false, 1), ('B', 'སེརཔོ', false, 2), ('C', 'རྙིངམ', false, 3), ('D', 'སྦོམ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཡར་ངོ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “ཡར་ངོ”?)', '“ཡར་ངོ” and “མར་ངོ” are opposites (waxing (bright) half of the month / waning (dark) half of the month). Source: DDC Dzongkha-English Dictionary, pp. 874 and 671 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཉི་ཤུ', false, 1), ('B', 'མར་ངོ', true, 2), ('C', 'ཟམ་པ', false, 3), ('D', 'སྟོན་ཀ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“རྗེས་མ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “རྗེས་མ”?)', '“རྗེས་མ” and “སྔོན་མ” are opposites (later, following / former, earlier). Source: DDC Dzongkha-English Dictionary, pp. 275 and 225 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྙིངམ', false, 1), ('B', 'མང་ཤོས', false, 2), ('C', 'སྔོན་མ', true, 3), ('D', 'ཆུང་བ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དད་པ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “དད་པ”?)', '“དད་པ” and “ལོག་ལྟ” are opposites (faith, belief / wrong view). Source: DDC Dzongkha-English Dictionary, pp. 386 and 969 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལོག་ལྟ', true, 1), ('B', 'ཁ་བ', false, 2), ('C', 'ཟམ་པ', false, 3), ('D', 'ཨེ་མ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱི་ ______ ལྷ་ཁང་ནང་ ཡོད།

(The lama''s ___ (hat) is in the temple.)', 'For a lama the honorific of ཞྭམོ (hat) is དབུ་ཞྭ. Source: DDC Dzongkha-English Dictionary, pp. 817 and 631.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕྱག་སྒམ', false, 1), ('B', 'ཞྭམོ', false, 2), ('C', 'དབུ་ཞྭ', true, 3), ('D', 'བཞུགས་ཁྲི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གི་ ______ ཁྱིམ་ནང་ ཡོད།

(My ___ (hat) is in the house.)', 'Honorific words are not used for oneself, so the plain word ཞྭམོ is correct. Source: DDC Dzongkha-English Dictionary, p. 817; honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཞྭམོ', true, 1), ('B', 'བཞུགས་ཁྲི', false, 2), ('C', 'དབུ་ཞྭ', false, 3), ('D', 'ཕྱག་ཤུབས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་ ______ གུ་ བཞུགས།

(The lama sits on the ___ (chair).)', 'For a lama the honorific of རྐང་ཁྲི (chair) is བཞུགས་ཁྲི, which goes with the honorific verb བཞུགས (sit). Source: DDC Dzongkha-English Dictionary, pp. 20 and 830.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བཞུགས་ཁྲི', true, 1), ('B', 'དབུ་ཞྭ', false, 2), ('C', 'རྐང་ཁྲི', false, 3), ('D', 'ཕྱག་ཤུབས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱི་ ______ མཛེས་ཏོག་ཏོ་ ཨིན།

(The lama''s ___ (gloves) are beautiful.)', 'For a lama the honorific of ལག་ཤུབས (gloves) is ཕྱག་ཤུབས. Source: DDC Dzongkha-English Dictionary, pp. 947 and 574 (མཛེས་ཏོག་ཏོ ''beautiful'', p. 789).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕྱག་སྒམ', false, 1), ('B', 'ཕྱག་ཤུབས', true, 2), ('C', 'ཞྭམོ', false, 3), ('D', 'ལག་ཤུབས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གིས་ བླམ་གྱི་ ______ ནང་ དཔེ་ཆ་ བཙུགས་ཡི།

(I put the books into the lama''s ___ (box).)', 'For a lama the honorific of སྒམ (box) is ཕྱག་སྒམ. Source: DDC Dzongkha-English Dictionary, pp. 185 and 573 (དཔེ་ཆ ''book'', p. 532).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བཞུགས་ཁྲི', false, 1), ('B', 'དབུ་ཞྭ', false, 2), ('C', 'ཕྱག་སྒམ', true, 3), ('D', 'སྒམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ལྷ་ཁང་______་ནང་ མཆོད་མེ་ ཡོད།

(Choose the correct genitive particle: “There are butter lamps inside the temple.”)', 'The genitive particle is written གི after ག and ང. “ལྷ་ཁང” ends in ང, so: ལྷ་ཁང་གི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103; མཆོད་མེ butter lamp, DDC Dictionary p. 264).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གི', true, 1), ('B', 'འི', false, 2), ('C', 'ཀྱི', false, 3), ('D', 'གྱི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ནགས་ཚལ་______་ནང་ ཀ་ཤ་ ཡོད།

(Choose the correct genitive particle: “There are barking deer in the forest.”)', 'The genitive particle is written གྱི after ན, མ, ར and ལ. “ནགས་ཚལ” ends in ལ, so: ནགས་ཚལ་གྱི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103; ཀ་ཤ barking deer, DDC Dictionary p. 2).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གྱི', true, 1), ('B', 'ཀྱི', false, 2), ('C', 'འི', false, 3), ('D', 'གི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཕུན་ཚོགས་______་ ཟམ་པ་ བཟོ་ཡི།

(Choose the correct ergative particle: “Phuntsho built the bridge.”)', 'The ergative particle follows the genitive rule: ཀྱིས after ད, བ and ས. “ཕུན་ཚོགས” ends in ས, so: ཕུན་ཚོགས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གིས', false, 1), ('B', 'ཀྱིས', true, 2), ('C', 'ཡིས', false, 3), ('D', 'གྱིས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “temple, monastery” is correct?)', 'Temple is spelt ལྷ་ཁང (ལྷ ‘god’ with the subscript ཧ, and ཁང ‘house’). Source: DDC Dzongkha-English Dictionary, p. 1073.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལྷ་ཁང', true, 1), ('B', 'ལ་ཁང', false, 2), ('C', 'ལྷག་ཁང', false, 3), ('D', 'ལྷ་ཀང', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “village” is correct?)', 'Village is spelt གཡུས, with the prefix ག and the subscript ཡ. Source: DDC Dzongkha-English Dictionary, p. 895.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-47"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡུས', false, 1), ('B', 'གཡུས', true, 2), ('C', 'གཡུད', false, 3), ('D', 'གཡིས', false, 4)) as v(label, body, ok, pos);

commit;
