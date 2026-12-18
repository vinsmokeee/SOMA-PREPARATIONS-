-- Claude-written PE practice questions, loaded as drafts (awaiting review) for /admin/ai/review.

begin;

insert into public.topics (subject_id, slug, name) select id, 'averages', 'Averages' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'bar-charts', 'Bar charts' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'choosing-graphs', 'Choosing graphs' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'distance-time-graphs', 'Distance-time graphs' from public.subjects where slug = 'data-interpretation' on conflict (subject_id, slug) do nothing;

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

insert into public.topics (subject_id, slug, name) select id, 'speed-distance-and-time', 'Speed, distance and time' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'time-and-calendars', 'Time and calendars' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'word-puzzles', 'Word puzzles' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan is often described as carbon negative: each year its forests take in more carbon dioxide than the whole country gives off. According to the figures the government reported to the United Nations, Bhutan’s emissions in 2015 came to about 3.8 million tonnes of carbon dioxide equivalent, while its forests absorbed about 9.4 million tonnes.

This is possible mainly because so much of the country is still covered by trees. The Constitution requires that at least 60 per cent of Bhutan’s land remain under forest for all time, and the National Forest Inventory found forest on about 71 per cent of the land. Most of the country’s electricity also comes from hydropower rather than from burning coal or oil.

At the United Nations climate conference in Copenhagen in 2009, Bhutan pledged to remain carbon neutral, and it has repeated this promise in its later climate plans. However, the growing number of vehicles and new industries mean that keeping the promise will need continued care.

What does the Constitution of Bhutan require, according to the passage?', '“The Constitution requires that at least 60 per cent of Bhutan’s land remain under forest for all time.” 71 per cent is what the forest inventory found, not what the Constitution requires.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-english', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'That all electricity come from hydropower', false, 1), ('B', 'That at least 60 per cent of the land remain under forest for all time', true, 2), ('C', 'That forest cover be raised to 71 per cent', false, 3), ('D', 'That no new industries be set up', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan is often described as carbon negative: each year its forests take in more carbon dioxide than the whole country gives off. According to the figures the government reported to the United Nations, Bhutan’s emissions in 2015 came to about 3.8 million tonnes of carbon dioxide equivalent, while its forests absorbed about 9.4 million tonnes.

This is possible mainly because so much of the country is still covered by trees. The Constitution requires that at least 60 per cent of Bhutan’s land remain under forest for all time, and the National Forest Inventory found forest on about 71 per cent of the land. Most of the country’s electricity also comes from hydropower rather than from burning coal or oil.

At the United Nations climate conference in Copenhagen in 2009, Bhutan pledged to remain carbon neutral, and it has repeated this promise in its later climate plans. However, the growing number of vehicles and new industries mean that keeping the promise will need continued care.

By about how much did the carbon dioxide absorbed by Bhutan’s forests exceed the country’s emissions in 2015?', 'Forests absorbed about 9.4 million tonnes and emissions were about 3.8 million tonnes: 9.4 − 3.8 = 5.6 million tonnes.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-english', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 5.6 million tonnes', true, 1), ('B', 'About 9.4 million tonnes', false, 2), ('C', 'About 3.8 million tonnes', false, 3), ('D', 'About 13.2 million tonnes', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan is often described as carbon negative: each year its forests take in more carbon dioxide than the whole country gives off. According to the figures the government reported to the United Nations, Bhutan’s emissions in 2015 came to about 3.8 million tonnes of carbon dioxide equivalent, while its forests absorbed about 9.4 million tonnes.

This is possible mainly because so much of the country is still covered by trees. The Constitution requires that at least 60 per cent of Bhutan’s land remain under forest for all time, and the National Forest Inventory found forest on about 71 per cent of the land. Most of the country’s electricity also comes from hydropower rather than from burning coal or oil.

At the United Nations climate conference in Copenhagen in 2009, Bhutan pledged to remain carbon neutral, and it has repeated this promise in its later climate plans. However, the growing number of vehicles and new industries mean that keeping the promise will need continued care.

The word “pledged” in the third paragraph most nearly means', 'To pledge is to make a solemn promise; the next clause calls it “this promise”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-english', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'doubted', false, 1), ('B', 'promised', true, 2), ('C', 'refused', false, 3), ('D', 'reported', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan is often described as carbon negative: each year its forests take in more carbon dioxide than the whole country gives off. According to the figures the government reported to the United Nations, Bhutan’s emissions in 2015 came to about 3.8 million tonnes of carbon dioxide equivalent, while its forests absorbed about 9.4 million tonnes.

This is possible mainly because so much of the country is still covered by trees. The Constitution requires that at least 60 per cent of Bhutan’s land remain under forest for all time, and the National Forest Inventory found forest on about 71 per cent of the land. Most of the country’s electricity also comes from hydropower rather than from burning coal or oil.

At the United Nations climate conference in Copenhagen in 2009, Bhutan pledged to remain carbon neutral, and it has repeated this promise in its later climate plans. However, the growing number of vehicles and new industries mean that keeping the promise will need continued care.

Which of the following does the passage give as a reason why Bhutan’s emissions stay low?', '“Most of the country’s electricity also comes from hydropower rather than from burning coal or oil.” The passage says vehicles and industries are growing.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-english', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'It has stopped all industry', false, 1), ('B', 'Most of its electricity comes from hydropower', true, 2), ('C', 'It burns coal for electricity', false, 3), ('D', 'It has no vehicles', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan is often described as carbon negative: each year its forests take in more carbon dioxide than the whole country gives off. According to the figures the government reported to the United Nations, Bhutan’s emissions in 2015 came to about 3.8 million tonnes of carbon dioxide equivalent, while its forests absorbed about 9.4 million tonnes.

This is possible mainly because so much of the country is still covered by trees. The Constitution requires that at least 60 per cent of Bhutan’s land remain under forest for all time, and the National Forest Inventory found forest on about 71 per cent of the land. Most of the country’s electricity also comes from hydropower rather than from burning coal or oil.

At the United Nations climate conference in Copenhagen in 2009, Bhutan pledged to remain carbon neutral, and it has repeated this promise in its later climate plans. However, the growing number of vehicles and new industries mean that keeping the promise will need continued care.

What, according to the passage, could make it harder for Bhutan to keep its promise?', '“The growing number of vehicles and new industries mean that keeping the promise will need continued care.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-english', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The growing number of vehicles and new industries', true, 1), ('B', 'A change in the Constitution', false, 2), ('C', 'The loss of its forest inventory', false, 3), ('D', 'A fall in hydropower production', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Our flight to Bangkok ______ at 7:30 tomorrow morning, so we must leave home early.', 'A fixed timetable event in the future can take the present simple: “departs”. The past forms do not fit “tomorrow”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

The poverty rates%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'has departed', false, 1), ('B', 'departed', false, 2), ('C', 'departs', true, 3), ('D', 'had departed', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The new aircraft is much ______ than the old one we flew in last year.', 'A comparison of two things (“than”) needs the comparative; long adjectives such as “comfortable” form it with “more”: “more comfortable”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'comfortabler', false, 1), ('B', 'more comfortable', true, 2), ('C', 'most comfortable', false, 3), ('D', 'comfortable', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

There ______ a long queue at the check-in counter when we arrived.', 'The subject after “there” is “a long queue” (singular), and “arrived” puts the sentence in the past: “was”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

I asked the children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'were', false, 1), ('B', 'are', false, 2), ('C', 'was', true, 3), ('D', 'have been', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

If the fog ______ by ten o’clock, the flight will leave on time.', 'A first conditional: “if” + present simple, with “will” in the main clause: “If the fog clears …, the flight will leave …”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word or phrase that correctly completes the sentence.

The government%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'will clear', false, 1), ('B', 'had cleared', false, 2), ('C', 'clears', true, 3), ('D', 'cleared', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Passengers must keep their seat belts fastened ______ the plane is taking off.', 'A clause (“the plane is taking off”) needs the conjunction “while”; “during”, “despite” and “because of” must be followed by a noun phrase.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'because of', false, 1), ('B', 'during', false, 2), ('C', 'despite', false, 3), ('D', 'while', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following makes a correct distinction between “altitude” and “attitude”?', 'The plane flew at an altitude of 8,000 metres; she has a positive attitude towards her studies.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following makes a correct distinction between “adverse” and “averse”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Altitude is height above sea level; attitude is a way of thinking or feeling about something.', true, 1), ('B', 'Attitude is height above sea level; altitude is a way of thinking.', false, 2), ('C', 'Both mean the speed of an aircraft.', false, 3), ('D', 'Both mean a kind of mountain.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following usages of the word “stranded” is correct?', 'Stranded means left in a place without a way of leaving it.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following usages of the word “tortuous” is correct?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Heavy snow left the passengers stranded at the airport overnight.', true, 1), ('B', 'The stranded of the river was very wide.', false, 2), ('C', 'She stranded the rice into a pot.', false, 3), ('D', 'He bought a stranded for his tea.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What does “jet lag” mean?', 'Jet lag is the tiredness felt when the body clock does not match the local time after a long flight east or west.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What does “equestrian” mean?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The noise made by a jet engine', false, 1), ('B', 'Fear of travelling by air', false, 2), ('C', 'Tiredness and disturbed sleep after flying across several time zones', true, 3), ('D', 'A delay caused by a broken engine', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The passengers waited in the departure ______ until their flight was called.', 'A departure lounge is the waiting room at an airport; a lodge is a small house, a ledger an account book and a league a group of teams.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word that will correctly complete the sentence.

Cultivation is%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'league', false, 1), ('B', 'ledger', false, 2), ('C', 'lounge', true, 3), ('D', 'lodge', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose one word for: “to send out gas, heat, light or smoke”.', 'To emit is to give off (vehicles emit carbon dioxide); to omit is to leave out, to admit is to let in or confess, and to remit is to send money.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Admit', false, 1), ('B', 'Remit', false, 2), ('C', 'Omit', false, 3), ('D', 'Emit', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

VERDANT hills surround the valley of Paro.', 'Verdant means green with grass or other plants.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'green with plants', true, 1), ('B', 'steep', false, 2), ('C', 'bare and rocky', false, 3), ('D', 'covered in snow', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The Constitution MANDATES that most of the land stay under forest.', 'To mandate is to require officially, by law or order.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'doubts', false, 1), ('B', 'suggests', false, 2), ('C', 'forbids', false, 3), ('D', 'requires', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The flight was delayed because of INCLEMENT weather.', 'Inclement weather is cold, wet or stormy.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'stormy', true, 1), ('B', 'sunny', false, 2), ('C', 'mild', false, 3), ('D', 'dry', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Bad weather forced the airline to CURTAIL its winter flights.', 'To curtail is to reduce or cut short.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'extend', false, 1), ('B', 'cut back', true, 2), ('C', 'advertise', false, 3), ('D', 'reschedule', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Passenger numbers PLUMMETED when the borders closed in 2020.', 'To plummet is to fall suddenly and steeply.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'rose steadily', false, 1), ('B', 'doubled', false, 2), ('C', 'stayed the same', false, 3), ('D', 'fell sharply', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “inbound”?', 'An inbound flight is arriving; an outbound flight is leaving.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'homeward', false, 1), ('B', 'outbound', true, 2), ('C', 'arriving', false, 3), ('D', 'incoming', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “embark”?', 'To embark is to go on board a ship or aircraft; to disembark is to leave it.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'disembark', true, 1), ('B', 'enter', false, 2), ('C', 'go aboard', false, 3), ('D', 'board', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “abundance”?', 'Abundance is a very large quantity; scarcity is a shortage.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'wealth', false, 1), ('B', 'scarcity', true, 2), ('C', 'profusion', false, 3), ('D', 'plenty', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “oblivious”?', 'Oblivious means not aware of what is happening; its opposite is aware.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'unaware', false, 1), ('B', 'forgetful', false, 2), ('C', 'aware', true, 3), ('D', 'heedless', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “dejected”?', 'Dejected means sad and low in spirits; its opposite is cheerful.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'cheerful', true, 1), ('B', 'miserable', false, 2), ('C', 'downcast', false, 3), ('D', 'gloomy', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Forty passengers sit in a row. Sonam is 15th from the left end, and Wangchuk is 8th to the right of Sonam. What is Wangchuk’s position from the right end?', 'Wangchuk is 15 + 8 = 23rd from the left, so from the right he is 40 − 23 + 1 = 18th.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'In a horse race%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '17th', false, 1), ('B', '19th', false, 2), ('C', '23rd', false, 3), ('D', '18th', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Of five pilots, Dechen has flown more hours than Kuenga but fewer than Rinzin. Phurba has flown fewer hours than Kuenga, and Sonam more than Rinzin. Who has flown the second fewest hours?', 'From most to fewest hours: Sonam, Rinzin, Dechen, Kuenga, Phurba. The second fewest is Kuenga.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Karma is heavier than Sonam%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Phurba', false, 1), ('B', 'Rinzin', false, 2), ('C', 'Kuenga', true, 3), ('D', 'Dechen', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is 55% of 460?', '0.55 × 460 = 253 (50% = 230 and 5% = 23; 230 + 23 = 253).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like '3 is 80\% of what number?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '230', false, 1), ('B', '243', false, 2), ('C', '253', true, 3), ('D', '263', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'An air ticket costs Nu. 16,000. The price then rises to Nu. 18,000. What is the percentage increase?', 'Increase 2,000; 2,000 ÷ 16,000 × 100 = 12.5%. (11.1% wrongly divides by 18,000.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A number increases from 20 to 30%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '10%', false, 1), ('B', '11.1%', false, 2), ('C', '15%', false, 3), ('D', '12.5%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Bangkok’s clocks are 1 hour ahead of Bhutan’s. A flight leaves Paro at 9:40 a.m. Bhutan time and takes 2 hours 50 minutes. What is the local time in Bangkok when it lands?', '9:40 a.m. + 2 h 50 min = 12:30 p.m. Bhutan time; Bangkok is 1 hour ahead, so it is 1:30 p.m. there.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'I am a time of the day%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '11:30 a.m.', false, 1), ('B', '1:30 p.m.', true, 2), ('C', '12:30 p.m.', false, 3), ('D', '1:50 p.m.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '1 January 2026 was a Thursday. On which day of the week did 1 March 2026 fall?', 'January has 31 days and February 2026 has 28, so 1 March is 59 days after 1 January. 59 = 8 × 7 + 3, and three days after Thursday is Sunday.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'advanced', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Monday', false, 1), ('B', 'Saturday', false, 2), ('C', 'Sunday', true, 3), ('D', 'Wednesday', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which letter comes next in the series?

B  D  G  K  P  ?', 'The gaps are +2, +3, +4, +5, so the next gap is +6: P (16) + 6 = V (22).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

a  z  b%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'U', false, 1), ('B', 'V', true, 2), ('C', 'T', false, 3), ('D', 'W', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

1, 2, 10, 37, 101, ?', 'The differences are 1, 8, 27, 64 (the cubes 1³, 2³, 3³, 4³), so the next difference is 5³ = 125: 101 + 125 = 226.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '189', false, 1), ('B', '165', false, 2), ('C', '226', true, 3), ('D', '202', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If:
7, 3 = 40
9, 5 = 56
6, 2 = 32
then 11, 5 = ?', 'Rule: multiply the sum of the two numbers by their difference. (7 + 3) × (7 − 3) = 40, 14 × 4 = 56, 8 × 4 = 32, so 16 × 6 = 96.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-patterns'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If:
2, 3 = 10%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '16', false, 1), ('B', '6', false, 2), ('C', '96', true, 3), ('D', '55', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Pilot is to aircraft as jockey is to:', 'A pilot controls and rides in an aircraft; a jockey controls and rides a horse.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Saddle', false, 1), ('B', 'Stable', false, 2), ('C', 'Race', false, 3), ('D', 'Horse', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Odometer is to distance as clock is to:', 'An odometer measures distance travelled; a clock measures time.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Wall', false, 1), ('B', 'Hands', false, 2), ('C', 'Time', true, 3), ('D', 'Alarm', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If you unscramble the letters RTPAOSPS, you get the name of a:', 'RTPAOSPS unscrambles to PASSPORT, a travel document.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'word-puzzles'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If you unscramble the letters YKANE%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Fruit', false, 1), ('B', 'Musical instrument', false, 2), ('C', 'Travel document', true, 3), ('D', 'River', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which word is the odd one out: soar, climb, rise, plunge?', 'Soar, climb and rise all mean to go up; plunge means to fall steeply.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'odd-one-out'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which letter combination is the odd one out?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Soar', false, 1), ('B', 'Plunge', true, 2), ('C', 'Climb', false, 3), ('D', 'Rise', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Statements: No aeroplane is a bird. All eagles are birds.

Conclusions:
I. No eagle is an aeroplane.
II. Some aeroplanes are eagles.', 'Every eagle is a bird and no bird is an aeroplane, so no eagle is an aeroplane: I follows and II is false.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Neither follows', false, 1), ('B', 'Only conclusion I follows', true, 2), ('C', 'Both follow', false, 3), ('D', 'Only conclusion II follows', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Tashi, Ugyen, Kinga and Yangchen sit in a row of four seats. Kinga sits at the left end, and Ugyen sits next to Kinga. Yangchen does not sit next to Ugyen. Who sits at the right end?', 'Kinga is in seat 1 and Ugyen in seat 2. Seat 3 is next to Ugyen, so Yangchen must be in seat 4 and Tashi in seat 3.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Pema Dorji and Kesang Choden are two children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Tashi', false, 1), ('B', 'Ugyen', false, 2), ('C', 'Kinga', false, 3), ('D', 'Yangchen', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'How many three-digit flight numbers can be made from the digits 1, 2, 3 and 4 if no digit is used twice in a number?', '4 choices for the first digit, 3 for the second and 2 for the third: 4 × 3 × 2 = 24. (64 would allow repeats.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'counting'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Five teams from Thimphu%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '12', false, 1), ('B', '64', false, 2), ('C', '16', false, 3), ('D', '24', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'On a flight of 120 passengers, 3/4 are tourists, and 2/5 of the tourists are from India. How many passengers are tourists from India?', '3/4 of 120 = 90 tourists; 2/5 of 90 = 36.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'fractions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Sonam and Pema were each given an apple pie%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '36', true, 1), ('B', '48', false, 2), ('C', '54', false, 3), ('D', '90', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'On an aircraft, the ratio of window seats to other seats is 2 : 3. If there are 30 window seats, how many seats are there in all?', '2 parts = 30, so 1 part = 15; the total is 5 parts = 75 seats.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ratio-and-proportion'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'There are 24 students in a class%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '60', false, 1), ('B', '45', false, 2), ('C', '75', true, 3), ('D', '50', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Compare Column A and Column B.

Column A: 2/3 of 45
Column B: 3/5 of 50', '2/3 of 45 = 30 and 3/5 of 50 = 30.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'quantitative-comparison'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Compare Column A and Column B.

Column A: 27%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Column B is greater', false, 1), ('B', 'The two quantities are equal', true, 2), ('C', 'The relationship cannot be determined', false, 3), ('D', 'Column A is greater', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'An aircraft is flying due east. It turns 90° to its left, and later it turns round through 180°. In which direction is it flying now?', 'East → 90° left → north → 180° → south.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'directions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which two statements are needed%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'East', false, 1), ('B', 'West', false, 2), ('C', 'North', false, 3), ('D', 'South', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A flight leaves at 10:50 p.m. and lands at 2:15 a.m. the next day (same time zone). How long is the flight?', '10:50 p.m. to 2:50 a.m. is 4 hours; 2:15 is 35 minutes earlier: 4 h − 35 min = 3 h 25 min.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3 hours 35 minutes', false, 1), ('B', '4 hours 25 minutes', false, 2), ('C', '2 hours 25 minutes', false, 3), ('D', '3 hours 25 minutes', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'An aircraft flies 1,200 km in 1 hour 36 minutes. What is its average speed?', '1 hour 36 minutes = 1.6 hours; 1,200 ÷ 1.6 = 750 km/h.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'speed-distance-and-time'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '800 km/h', false, 1), ('B', '780 km/h', false, 2), ('C', '720 km/h', false, 3), ('D', '750 km/h', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which airline is the national flag carrier of Bhutan?', 'Drukair (Royal Bhutan Airlines) is Bhutan’s state-owned national airline; the others are Indian or Nepalese airlines.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nepal Airlines', false, 1), ('B', 'Buddha Air', false, 2), ('C', 'Air India', false, 3), ('D', 'Drukair', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Bhutan Standard Time is how many hours ahead of Coordinated Universal Time (UTC)?', 'Bhutan keeps UTC + 6 hours all year (India is UTC + 5:30, Nepal UTC + 5:45, Thailand UTC + 7).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '5 hours', false, 1), ('B', '6 hours', true, 2), ('C', '5 hours 30 minutes', false, 3), ('D', '7 hours', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figures and answer the question.

Each figure is a square of blue dots with one red dot added. How many dots in all will Figure 5 have?', 'Figures 1 to 4 have 2, 5, 10 and 17 dots: a 1 × 1, 2 × 2, 3 × 3 and 4 × 4 square plus one red dot. Figure 5 has 5 × 5 + 1 = 26.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which spiral figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b50-dots.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '25', false, 1), ('B', '24', false, 2), ('C', '26', true, 3), ('D', '37', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (real figures; source: ICAO via World Bank, World Development Indicators) and answer the question.

In which of the years shown did Bhutan’s airlines carry the fewest passengers?', '2021 has the lowest point (22,380). Source: ICAO Civil Aviation Statistics, via World Bank, World Development Indicators (air transport, passengers carried; airlines registered in Bhutan, domestic and international; 2022 value 130,456.7 shown rounded).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-passengers.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2019', false, 1), ('B', '2020', false, 2), ('C', '2022', false, 3), ('D', '2021', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (real figures; source: ICAO via World Bank, World Development Indicators) and answer the question.

By how many did the number of passengers fall from 2019 to 2020?', '276,092 − 48,825 = 227,267. (253,712 is the fall from 2019 to 2021.) Source: ICAO Civil Aviation Statistics, via World Bank, World Development Indicators (air transport, passengers carried; airlines registered in Bhutan, domestic and international; 2022 value 130,456.7 shown rounded).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-passengers.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '227,267', true, 1), ('B', '237,267', false, 2), ('C', '217,267', false, 3), ('D', '253,712', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (real figures; source: ICAO via World Bank, World Development Indicators) and answer the question.

By about what percentage did the number of passengers fall from 2019 to 2020?', '227,267 ÷ 276,092 × 100 ≈ 82.3%. Source: ICAO Civil Aviation Statistics, via World Bank, World Development Indicators (air transport, passengers carried; airlines registered in Bhutan, domestic and international; 2022 value 130,456.7 shown rounded).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-passengers.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 82%', true, 1), ('B', 'About 72%', false, 2), ('C', 'About 92%', false, 3), ('D', 'About 18%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (real figures; source: ICAO via World Bank, World Development Indicators) and answer the question.

By about what percentage did the number of passengers rise from 2022 to 2023?', 'Rise 189,878 − 130,457 = 59,421; 59,421 ÷ 130,457 × 100 ≈ 45.5%, about 46%. (31% wrongly divides by the 2023 figure.) Source: ICAO Civil Aviation Statistics, via World Bank, World Development Indicators (air transport, passengers carried; airlines registered in Bhutan, domestic and international; 2022 value 130,456.7 shown rounded).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'advanced', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-passengers.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 46%', true, 1), ('B', 'About 31%', false, 2), ('C', 'About 41%', false, 3), ('D', 'About 59%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (real figures; source: ICAO via World Bank, World Development Indicators) and answer the question.

The 2023 figure is about what percentage of the 2019 figure?', '189,878 ÷ 276,092 × 100 ≈ 68.8%, about 69%: traffic had not yet returned to its 2019 level. Source: ICAO Civil Aviation Statistics, via World Bank, World Development Indicators (air transport, passengers carried; airlines registered in Bhutan, domestic and international; 2022 value 130,456.7 shown rounded).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-passengers.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 79%', false, 1), ('B', 'About 59%', false, 2), ('C', 'About 31%', false, 3), ('D', 'About 69%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Drukair Corporation, Annual Report 2023) and answer the question.

Drukair flights and passengers

| Year | Flights | Passengers (incl. charters) |
|---|---|---|
| 2022 | 1,944 | 91,126 |
| 2023 | 3,996 | 201,979 |

How many more flights did Drukair operate in 2023 than in 2022?', '3,996 − 1,944 = 2,052. Source: Drukair Corporation, Annual Report 2023 (flights operated and passengers carried, including charters).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2,152', false, 1), ('B', '1,952', false, 2), ('C', '5,940', false, 3), ('D', '2,052', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Drukair Corporation, Annual Report 2023) and answer the question.

Drukair flights and passengers

| Year | Flights | Passengers (incl. charters) |
|---|---|---|
| 2022 | 1,944 | 91,126 |
| 2023 | 3,996 | 201,979 |

In 2023, about how many passengers did Drukair carry per flight on average?', '201,979 ÷ 3,996 ≈ 50.5, about 51. (About 47 is the 2022 figure: 91,126 ÷ 1,944 ≈ 46.9.) Source: Drukair Corporation, Annual Report 2023 (flights operated and passengers carried, including charters).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 45', false, 1), ('B', 'About 56', false, 2), ('C', 'About 51', true, 3), ('D', 'About 47', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Drukair Corporation, Annual Report 2023) and answer the question.

Drukair flights and passengers

| Year | Flights | Passengers (incl. charters) |
|---|---|---|
| 2022 | 1,944 | 91,126 |
| 2023 | 3,996 | 201,979 |

About how many times the 2022 number of passengers was the 2023 number?', '201,979 ÷ 91,126 ≈ 2.22, about 2.2 times. Source: Drukair Corporation, Annual Report 2023 (flights operated and passengers carried, including charters).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 2.2 times', true, 1), ('B', 'About 3.2 times', false, 2), ('C', 'About 2.8 times', false, 3), ('D', 'About 1.2 times', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Morning-to-afternoon domestic flights from one airport

| Flight | Departs | Arrives |
|---|---|---|
| P | 07:20 | 08:05 |
| Q | 09:10 | 10:20 |
| R | 12:35 | 13:30 |
| S | 15:05 | 16:40 |

Which flight takes the longest time?', 'Flying times: P 45 min, Q 70 min, R 55 min, S 95 min. S is the longest.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Q', false, 1), ('B', 'P', false, 2), ('C', 'R', false, 3), ('D', 'S', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Morning-to-afternoon domestic flights from one airport

| Flight | Departs | Arrives |
|---|---|---|
| P | 07:20 | 08:05 |
| Q | 09:10 | 10:20 |
| R | 12:35 | 13:30 |
| S | 15:05 | 16:40 |

How many minutes longer is flight Q than flight P?', 'Q takes 70 minutes and P takes 45 minutes: 70 − 45 = 25.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '30', false, 1), ('B', '15', false, 2), ('C', '35', false, 3), ('D', '25', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

How many more flights departed on Saturday than on Thursday?', '14 − 7 = 7.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-flights.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '7', true, 1), ('B', '5', false, 2), ('C', '6', false, 3), ('D', '8', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

What was the average number of departing flights per day that week?', '8 + 6 + 10 + 7 + 12 + 14 + 6 = 63; 63 ÷ 7 = 9.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-flights.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '8', false, 1), ('B', '9', true, 2), ('C', '63', false, 3), ('D', '10', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

About what percentage of the week’s flights departed on Friday and Saturday together?', '12 + 14 = 26; 26 ÷ 63 × 100 ≈ 41.3%.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-flights.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 26%', false, 1), ('B', 'About 48%', false, 2), ('C', 'About 35%', false, 3), ('D', 'About 41%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

In which quarter was the difference between imports and exports the greatest?', 'Differences: Q1 80, Q2 90, Q3 120, Q4 60 tonnes. Q3 is the greatest.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-cargo.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Q3', true, 1), ('B', 'Q4', false, 2), ('C', 'Q2', false, 3), ('D', 'Q1', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

What was the total weight of exports in the year?', '40 + 45 + 30 + 35 = 150 tonnes. (500 tonnes is the total of imports.)', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-cargo.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '145 tonnes', false, 1), ('B', '160 tonnes', false, 2), ('C', '150 tonnes', true, 3), ('D', '500 tonnes', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

What was the ratio of imports to exports in Q2?', '135 : 45 = 3 : 1.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-cargo.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1 : 3', false, 1), ('B', '3 : 1', true, 2), ('C', '4 : 1', false, 3), ('D', '2 : 1', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

How many of the 200 passengers were travelling to study?', '15% of 200 = 30.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-purpose.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '24', false, 1), ('B', '15', false, 2), ('C', '30', true, 3), ('D', '40', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

What angle at the centre does the “Tourism” slice make?', '45% of 360° = 162°.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-purpose.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '180°', false, 1), ('B', '45°', false, 2), ('C', '162°', true, 3), ('D', '135°', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

How many more passengers were travelling for tourism than for business?', '(45% − 20%) of 200 = 25% of 200 = 50.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-purpose.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '50', true, 1), ('B', '40', false, 2), ('C', '25', false, 3), ('D', '90', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

What was the speed of the car between the 45th and the 75th minute?', 'It covered 50 − 20 = 30 km in 30 minutes (half an hour): 30 ÷ 0.5 = 60 km/h.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'distance-time-graphs'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, '/papers/soma/b50-drive.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '40 km/h', false, 1), ('B', '60 km/h', true, 2), ('C', '50 km/h', false, 3), ('D', '30 km/h', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The delays, in minutes, of seven flights were 12, 0, 25, 8, 30, 5 and 18. What is the median delay?', 'In order: 0, 5, 8, 12, 18, 25, 30. The middle (4th) value is 12. (14 is the mean.)', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '12 minutes', true, 1), ('B', '14 minutes', false, 2), ('C', '8 minutes', false, 3), ('D', '18 minutes', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The delays, in minutes, of seven flights were 12, 0, 25, 8, 30, 5 and 18. What is the mean delay?', '12 + 0 + 25 + 8 + 30 + 5 + 18 = 98; 98 ÷ 7 = 14.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '12 minutes', false, 1), ('B', '15 minutes', false, 2), ('C', '98 minutes', false, 3), ('D', '14 minutes', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The average age of four cabin crew is 32 years. When the pilot joins them, the average age of the five becomes 34 years. How old is the pilot?', '5 × 34 = 170 and 4 × 32 = 128; 170 − 128 = 42.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'averages'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A participant in Druk Super Star%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '36 years', false, 1), ('B', '42 years', true, 2), ('C', '34 years', false, 3), ('D', '40 years', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which type of graph best shows how the number of air passengers changed from month to month over two years?', 'Change over time is best shown with a line graph.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'choosing-graphs'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which type of graph would you use%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Scatter graph', false, 1), ('B', 'Pie chart', false, 2), ('C', 'Line graph', true, 3), ('D', 'Pictogram of one month', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figure and answer the question.

In each triangle the number in the middle is found from the three corner numbers by the same rule. Which number replaces the question mark?', 'Multiply the top number by the bottom-left number and subtract the bottom-right number: 5 × 3 − 4 = 11, 6 × 4 − 2 = 22, so 7 × 3 − 5 = 16.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which flag figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b50-triangles.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '105', false, 1), ('B', '16', true, 2), ('C', '26', false, 3), ('D', '15', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཁྱབ་བསྒྲགས།
སློབ་ཕྲུག་ག་ར་ལུ་ བརྡ་སྟོན་ཞུ་མི་ནི། ལོ་འཁོར་ཡིག་རྒྱུགས་ ཟླ་ ༡༡ པའི་ཚེས་ ༡༠ ལས་ འགོ་བཙུགས་ཏེ་ ཚེས་ ༢༠ ལུ་ མཇུག་བསྡུ་འོང་།
ཡིག་རྒྱུགས་ ཉིནམ་ཨ་རྟག་ར་ སྔ་དྲོ་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་འོང་། སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ ༨:༣༠ ཧེ་མ་ལས་ སློབ་གྲྭ་ནང་ ལྷོད་དགོ།
ཡིག་རྒྱུགས་ཚོམས་ཆེན་ནང་ འགྲུལ་འཕྲིན་ འབག་མི་ཆོག།
ཡིག་རྒྱུགས་ཚར་ཞིནམ་ལས་ ཟླ་ ༡༢ པའི་ཚེས་ ༡ ལས་ ངལ་གསོ་ འགོ་བཙུགས་འོང་།
སློབ་དཔོན་དབུ་འཛིན།

ལོ་འཁོར་ཡིག་རྒྱུགས་ ག་དུས་ འགོ་བཙུགས་འོང་ག?

(When will the annual examination begin?)', 'The examination begins on the 10th of the 11th month (ཟླ་ ༡༡ པའི་ཚེས་ ༡༠) and ends on the 20th. (DDC Dzongkha-English Dictionary, pp. 78, 631, 877.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-dzongkha', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཟླ་ ༡༠ པའི་ཚེས་ ༡༡', false, 1), ('B', 'ཟླ་ ༡༡ པའི་ཚེས་ ༡༠', true, 2), ('C', 'ཟླ་ ༡༡ པའི་ཚེས་ ༢༠', false, 3), ('D', 'ཟླ་ ༡༢ པའི་ཚེས་ ༡', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཁྱབ་བསྒྲགས།
སློབ་ཕྲུག་ག་ར་ལུ་ བརྡ་སྟོན་ཞུ་མི་ནི། ལོ་འཁོར་ཡིག་རྒྱུགས་ ཟླ་ ༡༡ པའི་ཚེས་ ༡༠ ལས་ འགོ་བཙུགས་ཏེ་ ཚེས་ ༢༠ ལུ་ མཇུག་བསྡུ་འོང་།
ཡིག་རྒྱུགས་ ཉིནམ་ཨ་རྟག་ར་ སྔ་དྲོ་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་འོང་། སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ ༨:༣༠ ཧེ་མ་ལས་ སློབ་གྲྭ་ནང་ ལྷོད་དགོ།
ཡིག་རྒྱུགས་ཚོམས་ཆེན་ནང་ འགྲུལ་འཕྲིན་ འབག་མི་ཆོག།
ཡིག་རྒྱུགས་ཚར་ཞིནམ་ལས་ ཟླ་ ༡༢ པའི་ཚེས་ ༡ ལས་ ངལ་གསོ་ འགོ་བཙུགས་འོང་།
སློབ་དཔོན་དབུ་འཛིན།

སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ ཧེ་མ་ལས་ སློབ་གྲྭ་ནང་ ལྷོད་དགོ་ག?

(By what time must the students reach the school?)', 'Students must arrive before 8:30 (ཆུ་ཚོད་ ༨:༣༠ ཧེ་མ་ལས་); 9 o''clock is when the examination starts. (DDC Dzongkha-English Dictionary, pp. 78, 631, 877.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-dzongkha', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཆུ་ཚོད་ ༨', false, 1), ('B', 'ཆུ་ཚོད་ ༩', false, 2), ('C', 'ཆུ་ཚོད་ ༩:༣༠', false, 3), ('D', 'ཆུ་ཚོད་ ༨:༣༠', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཁྱབ་བསྒྲགས།
སློབ་ཕྲུག་ག་ར་ལུ་ བརྡ་སྟོན་ཞུ་མི་ནི། ལོ་འཁོར་ཡིག་རྒྱུགས་ ཟླ་ ༡༡ པའི་ཚེས་ ༡༠ ལས་ འགོ་བཙུགས་ཏེ་ ཚེས་ ༢༠ ལུ་ མཇུག་བསྡུ་འོང་།
ཡིག་རྒྱུགས་ ཉིནམ་ཨ་རྟག་ར་ སྔ་དྲོ་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་འོང་། སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ ༨:༣༠ ཧེ་མ་ལས་ སློབ་གྲྭ་ནང་ ལྷོད་དགོ།
ཡིག་རྒྱུགས་ཚོམས་ཆེན་ནང་ འགྲུལ་འཕྲིན་ འབག་མི་ཆོག།
ཡིག་རྒྱུགས་ཚར་ཞིནམ་ལས་ ཟླ་ ༡༢ པའི་ཚེས་ ༡ ལས་ ངལ་གསོ་ འགོ་བཙུགས་འོང་།
སློབ་དཔོན་དབུ་འཛིན།

ཁྱབ་བསྒྲགས་ནང་ལྟར་ ཡིག་རྒྱུགས་ཚོམས་ཆེན་ནང་ ག་ཅི་ འབག་མི་ཆོག་ག?

(According to the announcement, what may not be taken into the examination hall?)', 'A mobile phone (འགྲུལ་འཕྲིན, p. 163) may not be taken in; pen (སྨྱུ་གུ p. 717), pencil (ཞ་སྨྱུག p. 805) and sharpener (སྨྱུག་གྲི p. 717) are not mentioned. (DDC Dzongkha-English Dictionary, pp. 78, 631, 877.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-dzongkha', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འགྲུལ་འཕྲིན', true, 1), ('B', 'སྨྱུ་གུ', false, 2), ('C', 'ཞ་སྨྱུག', false, 3), ('D', 'སྨྱུག་གྲི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཁྱབ་བསྒྲགས།
སློབ་ཕྲུག་ག་ར་ལུ་ བརྡ་སྟོན་ཞུ་མི་ནི། ལོ་འཁོར་ཡིག་རྒྱུགས་ ཟླ་ ༡༡ པའི་ཚེས་ ༡༠ ལས་ འགོ་བཙུགས་ཏེ་ ཚེས་ ༢༠ ལུ་ མཇུག་བསྡུ་འོང་།
ཡིག་རྒྱུགས་ ཉིནམ་ཨ་རྟག་ར་ སྔ་དྲོ་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་འོང་། སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ ༨:༣༠ ཧེ་མ་ལས་ སློབ་གྲྭ་ནང་ ལྷོད་དགོ།
ཡིག་རྒྱུགས་ཚོམས་ཆེན་ནང་ འགྲུལ་འཕྲིན་ འབག་མི་ཆོག།
ཡིག་རྒྱུགས་ཚར་ཞིནམ་ལས་ ཟླ་ ༡༢ པའི་ཚེས་ ༡ ལས་ ངལ་གསོ་ འགོ་བཙུགས་འོང་།
སློབ་དཔོན་དབུ་འཛིན།

ངལ་གསོ་ ག་དུས་ འགོ་བཙུགས་འོང་ག?

(When will the holiday begin?)', 'The holiday (ངལ་གསོ, p. 205) begins on the 1st of the 12th month, after the examination ends. (DDC Dzongkha-English Dictionary, pp. 78, 631, 877.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-dzongkha', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཟླ་ ༡༡ པའི་ཚེས་ ༡༠', false, 1), ('B', 'ཟླ་ ༡༡ པའི་ཚེས་ ༢༠', false, 2), ('C', 'ཟླ་ ༡༢ པའི་ཚེས་ ༢༠', false, 3), ('D', 'ཟླ་ ༡༢ པའི་ཚེས་ ༡', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཁྱབ་བསྒྲགས།
སློབ་ཕྲུག་ག་ར་ལུ་ བརྡ་སྟོན་ཞུ་མི་ནི། ལོ་འཁོར་ཡིག་རྒྱུགས་ ཟླ་ ༡༡ པའི་ཚེས་ ༡༠ ལས་ འགོ་བཙུགས་ཏེ་ ཚེས་ ༢༠ ལུ་ མཇུག་བསྡུ་འོང་།
ཡིག་རྒྱུགས་ ཉིནམ་ཨ་རྟག་ར་ སྔ་དྲོ་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་འོང་། སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ ༨:༣༠ ཧེ་མ་ལས་ སློབ་གྲྭ་ནང་ ལྷོད་དགོ།
ཡིག་རྒྱུགས་ཚོམས་ཆེན་ནང་ འགྲུལ་འཕྲིན་ འབག་མི་ཆོག།
ཡིག་རྒྱུགས་ཚར་ཞིནམ་ལས་ ཟླ་ ༡༢ པའི་ཚེས་ ༡ ལས་ ངལ་གསོ་ འགོ་བཙུགས་འོང་།
སློབ་དཔོན་དབུ་འཛིན།

ཁྱབ་བསྒྲགས་འདི་ ག་གིས་ བྲིས་ཡི་ག?

(Who wrote the announcement?)', 'It is signed སློབ་དཔོན་དབུ་འཛིན (the principal, དབུ་འཛིན p. 631); དབུ་འཛིན་འོག་མ is the vice principal (p. 631). (DDC Dzongkha-English Dictionary, pp. 78, 631, 877.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b50-dzongkha', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སློབ་དཔོན་དབུ་འཛིན', true, 1), ('B', 'དབུ་འཛིན་འོག་མ', false, 2), ('C', 'སློབ་ཕྲུག', false, 3), ('D', 'ཨ་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“བརྡ་ལན” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “བརྡ་ལན”?)', '“བརྡ་ལན” (response, reply) and “ལན་གསལ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 473 and 950 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཟམ', false, 1), ('B', 'དྲི་བ', false, 2), ('C', 'ལན་གསལ', true, 3), ('D', 'ཁང་མིག', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“གཞི་རིམ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “གཞི་རིམ”?)', '“གཞི་རིམ” (primary, elementary (level)) and “ཆུང་རིམ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 823 and 255 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྱིམ', false, 1), ('B', 'ཚོང་པ', false, 2), ('C', 'ཆུང་རིམ', true, 3), ('D', 'གྲིབ་མ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དེ་མ་ཐག་ཏུ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “དེ་མ་ཐག་ཏུ”?)', '“དེ་མ་ཐག་ཏུ” (immediately, at once) and “འདི་འཕྲོ་ལས” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 398 and 448 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཆུ་རུད', false, 1), ('B', 'འདི་འཕྲོ་ལས', true, 2), ('C', 'སྨན', false, 3), ('D', 'ཕྱི་རུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཁ་རམ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཁ་རམ”?)', '“ཁ་རམ” (malicious talk, gossip) and “མི་ཁ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 63 and 673 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མི་ཁ', true, 1), ('B', 'ཟམ', false, 2), ('C', 'རིངམོ', false, 3), ('D', 'ལེགས་ཤོམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“སྤྱང་དྲགས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “སྤྱང་དྲགས”?)', '“སྤྱང་དྲགས” (clever, shrewd) and “གསལ་དྲགས” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 542 and 1046 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རིངམོ', false, 1), ('B', 'ལྕི་དྲགས', false, 2), ('C', 'གསལ་དྲགས', true, 3), ('D', 'ཕྱེད་ཀ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ང་གི་ཨ་ཞང་ རྒསཔ་ མེན། ______ ཨིན།

(Fill the blank with the opposite: “My uncle is not OLD. He is ___.”)', 'The opposite of རྒསཔ (old) is གཞོནམ (young). Source: DDC Dzongkha-English Dictionary, pp. 166 and 828 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རིངམོ', false, 1), ('B', 'རྒསཔ', false, 2), ('C', 'གཞོནམ', true, 3), ('D', 'ལྕི་དྲགས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“སྐྱོ་གླུ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “སྐྱོ་གླུ”?)', '“སྐྱོ་གླུ” and “སྤྱོ་གླུ” are opposites (sad song / happy song). Source: DDC Dzongkha-English Dictionary, pp. 46 and 550 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལམ་སྟོན', false, 1), ('B', 'གྲིབ་མ', false, 2), ('C', 'སྤྱོ་གླུ', true, 3), ('D', 'ཟམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ག་ཕུབ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “ག་ཕུབ”?)', '“ག་ཕུབ” and “གང་རྐྱལ” are opposites (lying face down / lying face up). Source: DDC Dzongkha-English Dictionary, pp. 103–104 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གང་རྐྱལ', true, 1), ('B', 'ཆུ་རུད', false, 2), ('C', 'ཁྱིམ', false, 3), ('D', 'དྲི་བ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“སྔུ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “སྔུ”?)', '“སྔུ” and “བགའ” are opposites (cry, weep / laugh). Source: DDC Dzongkha-English Dictionary, pp. 223 and 145 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྨན', false, 1), ('B', 'ཁང་མིག', false, 2), ('C', 'བགའ', true, 3), ('D', 'ཚོང་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“བཙུམ་པ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “བཙུམ་པ”?)', '“བཙུམ་པ” and “བརྒྱང” are opposites (close, shut / open). Source: DDC Dzongkha-English Dictionary, pp. 728 and 197 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གྲིབ་མ', false, 1), ('B', 'ཕྱི་རུ', false, 2), ('C', 'བརྒྱང', true, 3), ('D', 'ཟམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱིས་ ཡིག་ཆ་གུ་ ______ བཀོད་ཡི།

(The lama put his ___ (signature) on the document.)', 'For a lama the honorific of མིང་རྟགས (signature) is མཚན་རྟགས. Source: DDC Dzongkha-English Dictionary, pp. 688 and 777.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྨྱུ་གུ', false, 1), ('B', 'མཚན་རྟགས', true, 2), ('C', 'མིང་རྟགས', false, 3), ('D', 'ཕྱག་སྨྱུག', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གིས་ ཡིག་ཆ་གུ་ ______ བཀོད་ཡི།

(I put my ___ (signature) on the document.)', 'Honorific words are not used for oneself, so the plain word མིང་རྟགས is correct. Source: DDC Dzongkha-English Dictionary, p. 688.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡོངས་འཛིན', false, 1), ('B', 'ཕྱག་སྨྱུག', false, 2), ('C', 'མིང་རྟགས', true, 3), ('D', 'མཚན་རྟགས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱི་ ______ ནང་ ཕྱག་ཕྲེང་ ཡོད།

(There are prayer beads in the lama''s ___ (palm).)', 'For a lama the honorific of ལག་མཐིལ (palm) is ཕྱག་མཐིལ; the beads are also called by the honorific ཕྱག་ཕྲེང. Source: DDC Dzongkha-English Dictionary, pp. 943 and 573.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡོངས་འཛིན', false, 1), ('B', 'ཕྱག་མཐིལ', true, 2), ('C', 'ལག་མཐིལ', false, 3), ('D', 'རྐང་མཐིལ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གི་ ______ ནང་ དངུལ་ ཡོད།

(There is money in my ___ (palm).)', 'Honorific words are never used for oneself, so the plain word ལག་མཐིལ is correct; རྐང་མཐིལ is the sole of the foot. Source: DDC Dzongkha-English Dictionary, pp. 943, 211 and 21.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕྱག་མཐིལ', false, 1), ('B', 'རྐང་མཐིལ', false, 2), ('C', 'མཚན་རྟགས', false, 3), ('D', 'ལག་མཐིལ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ཆུ་ཚོད་ གཅིག་ནང་ ______ དྲུག་ཅུ་ ཡོད།

(In one hour there are sixty ___ (minutes).)', 'སྐར་མ means minute, a part of an hour (ཆུ་ཚོད་ཀྱི་ཆ་ཤས); ཟླ་བ month/moon, ལོ year and ཉིནམ day do not fit. Source: DDC Dzongkha-English Dictionary, pp. 31, 253 and 422.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལོ', false, 1), ('B', 'སྐར་མ', true, 2), ('C', 'ཉིནམ', false, 3), ('D', 'ཟླ་བ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

སློབ་ཕྲུག་______་ ཡིག་རྒྱུགས་ ཟླ་ ༡༡ པ་ལུ་ ཨིན།

(Choose the correct genitive particle: “The students'' examination is in the 11th month.”)', 'The genitive particle is written གི after ག and ང. “སློབ་ཕྲུག” ends in ག, so: སློབ་ཕྲུག་གི་ (The Grammar of Dzongkha, ch. 4, p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གྱི', false, 1), ('B', 'གི', true, 2), ('C', 'ཀྱི', false, 3), ('D', 'འི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

འདི་ ཡིག་རྒྱུགས་______་ ཉིནམ་ ཨིན།

(Choose the correct genitive particle: “This is the day of the examination.”)', 'The genitive particle is written ཀྱི after ད, བ and ས. “ཡིག་རྒྱུགས” ends in ས, so: ཡིག་རྒྱུགས་ཀྱི་ (The Grammar of Dzongkha, ch. 4, p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གི', false, 1), ('B', 'གྱི', false, 2), ('C', 'ཀྱི', true, 3), ('D', 'འི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

སློབ་དཔོན་______་ ཡིག་ཆ་ བྲིས་ཡི།

(Choose the correct ergative particle: “The teacher wrote the document.”)', 'The ergative particle follows the genitive rule: གྱིས after ན, མ, ར and ལ. “སློབ་དཔོན” ends in ན, so: སློབ་དཔོན་གྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡིས', false, 1), ('B', 'གིས', false, 2), ('C', 'ཀྱིས', false, 3), ('D', 'གྱིས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “textbook, book” is correct?)', 'Textbook, book is spelt དཔེ་དེབ. Source: DDC Dzongkha-English Dictionary, p. 533.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དེཔ་དེབ', false, 1), ('B', 'དཔེ་དེབ', true, 2), ('C', 'དཔེ་ཏེབ', false, 3), ('D', 'དཔེ་དེབས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “peace, peaceful” is correct?)', 'Peace is spelt ཞི་བདེ. Source: DDC Dzongkha-English Dictionary, p. 810.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-50"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཞི་བདེས', false, 1), ('B', 'ཞི་བདེ', true, 2), ('C', 'ཞིས་བདེ', false, 3), ('D', 'ཞི་དེ', false, 4)) as v(label, body, ok, pos);

commit;
