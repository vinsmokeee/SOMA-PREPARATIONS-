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

insert into public.topics (subject_id, slug, name) select id, 'rates-and-cost', 'Rates and cost' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'ratio-and-proportion', 'Ratio and proportion' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'time-and-calendars', 'Time and calendars' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'word-puzzles', 'Word puzzles' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The Centenary Farmers’ Market stands beside the Wang Chhu in Thimphu, a short way north of Changlimithang Stadium. It is the largest vegetable market in the country and has around 400 stalls. Shoppers come for fresh and dried chillies, vegetables, fruit and other local produce, and the market is at its busiest at the weekend.

Two kinds of sellers run the stalls. Some are farmers who bring their own harvest from different parts of the country; others are vendors who buy produce and resell it. Many of the vendors are women, and for them the market is a source of self-employment. For farmers, it is a place to sell directly to buyers in the capital.

In 2009 the management of the market passed from the Thimphu City Corporation to the Ministry of Agriculture. During the COVID-19 pandemic, Thimphu Thromde opened smaller vegetable markets in different zones of the city, and many shoppers who once came to the main market now buy closer to home. The renovated upper part of the market was reopened to the public in September 2023.

According to the passage, who took over the management of the market in 2009?', '“In 2009 the management of the market passed from the Thimphu City Corporation to the Ministry of Agriculture.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-english', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The farmers who sell there', false, 1), ('B', 'The Ministry of Agriculture', true, 2), ('C', 'The Thimphu City Corporation', false, 3), ('D', 'Thimphu Thromde', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The Centenary Farmers’ Market stands beside the Wang Chhu in Thimphu, a short way north of Changlimithang Stadium. It is the largest vegetable market in the country and has around 400 stalls. Shoppers come for fresh and dried chillies, vegetables, fruit and other local produce, and the market is at its busiest at the weekend.

Two kinds of sellers run the stalls. Some are farmers who bring their own harvest from different parts of the country; others are vendors who buy produce and resell it. Many of the vendors are women, and for them the market is a source of self-employment. For farmers, it is a place to sell directly to buyers in the capital.

In 2009 the management of the market passed from the Thimphu City Corporation to the Ministry of Agriculture. During the COVID-19 pandemic, Thimphu Thromde opened smaller vegetable markets in different zones of the city, and many shoppers who once came to the main market now buy closer to home. The renovated upper part of the market was reopened to the public in September 2023.

Why, according to the passage, do many shoppers no longer come to the main market?', 'During the pandemic Thimphu Thromde opened smaller zone markets, “and many shoppers who once came to the main market now buy closer to home.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-english', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Smaller vegetable markets opened in different zones, so they buy closer to home', true, 1), ('B', 'The market was closed after 2009', false, 2), ('C', 'The market now opens only on weekdays', false, 3), ('D', 'Prices at the main market became too high', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The Centenary Farmers’ Market stands beside the Wang Chhu in Thimphu, a short way north of Changlimithang Stadium. It is the largest vegetable market in the country and has around 400 stalls. Shoppers come for fresh and dried chillies, vegetables, fruit and other local produce, and the market is at its busiest at the weekend.

Two kinds of sellers run the stalls. Some are farmers who bring their own harvest from different parts of the country; others are vendors who buy produce and resell it. Many of the vendors are women, and for them the market is a source of self-employment. For farmers, it is a place to sell directly to buyers in the capital.

In 2009 the management of the market passed from the Thimphu City Corporation to the Ministry of Agriculture. During the COVID-19 pandemic, Thimphu Thromde opened smaller vegetable markets in different zones of the city, and many shoppers who once came to the main market now buy closer to home. The renovated upper part of the market was reopened to the public in September 2023.

What is the difference between the two kinds of sellers described in the passage?', '“Some are farmers who bring their own harvest …; others are vendors who buy produce and resell it.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-english', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Farmers sell their own harvest, while vendors buy produce and resell it', true, 1), ('B', 'Farmers work for the ministry, while vendors work for the thromde', false, 2), ('C', 'Farmers sell on weekdays, while vendors sell at the weekend', false, 3), ('D', 'Farmers sell only chillies, while vendors sell only fruit', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The Centenary Farmers’ Market stands beside the Wang Chhu in Thimphu, a short way north of Changlimithang Stadium. It is the largest vegetable market in the country and has around 400 stalls. Shoppers come for fresh and dried chillies, vegetables, fruit and other local produce, and the market is at its busiest at the weekend.

Two kinds of sellers run the stalls. Some are farmers who bring their own harvest from different parts of the country; others are vendors who buy produce and resell it. Many of the vendors are women, and for them the market is a source of self-employment. For farmers, it is a place to sell directly to buyers in the capital.

In 2009 the management of the market passed from the Thimphu City Corporation to the Ministry of Agriculture. During the COVID-19 pandemic, Thimphu Thromde opened smaller vegetable markets in different zones of the city, and many shoppers who once came to the main market now buy closer to home. The renovated upper part of the market was reopened to the public in September 2023.

The word “renovated” in the last paragraph most nearly means', 'To renovate a building is to repair and improve it; the upper part was reopened after the work.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-english', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'pulled down', false, 1), ('B', 'repaired and improved', true, 2), ('C', 'closed for good', false, 3), ('D', 'newly discovered', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

The Centenary Farmers’ Market stands beside the Wang Chhu in Thimphu, a short way north of Changlimithang Stadium. It is the largest vegetable market in the country and has around 400 stalls. Shoppers come for fresh and dried chillies, vegetables, fruit and other local produce, and the market is at its busiest at the weekend.

Two kinds of sellers run the stalls. Some are farmers who bring their own harvest from different parts of the country; others are vendors who buy produce and resell it. Many of the vendors are women, and for them the market is a source of self-employment. For farmers, it is a place to sell directly to buyers in the capital.

In 2009 the management of the market passed from the Thimphu City Corporation to the Ministry of Agriculture. During the COVID-19 pandemic, Thimphu Thromde opened smaller vegetable markets in different zones of the city, and many shoppers who once came to the main market now buy closer to home. The renovated upper part of the market was reopened to the public in September 2023.

Which of the following is NOT stated in the passage?', 'The passage says only that the market is busiest at the weekend; it says nothing about it opening every day. The other three are stated.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-english', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'It has around 400 stalls.', false, 1), ('B', 'Its renovated upper part reopened in September 2023.', false, 2), ('C', 'It is the largest vegetable market in the country.', false, 3), ('D', 'The market is open every day of the week.', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Neither the farmer nor his two sons ______ at the stall this morning.', 'With “neither … nor”, the verb agrees with the nearer subject: “his two sons” is plural, so “are”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

I asked the children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'are', true, 1), ('B', 'has', false, 2), ('C', 'is', false, 3), ('D', 'was', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Of all the stalls in the market, Pema’s sells the ______ potatoes.', 'Comparing more than two things takes the superlative; “cheap” is a short adjective, so it is “cheapest”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

The poverty rates%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'more cheaper', false, 1), ('B', 'cheapest', true, 2), ('C', 'most cheap', false, 3), ('D', 'cheaper', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Every Friday, fresh vegetables ______ to the market by farmers from nearby villages.', 'The vegetables do not bring themselves; they receive the action, so the present simple passive is needed: “are brought … by farmers”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'are brought', true, 1), ('B', 'are bringing', false, 2), ('C', 'have brought', false, 3), ('D', 'bring', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

After ten years at the market, the vendor is used to ______ up before dawn.', '“Be used to” (= be accustomed to) is followed by a noun or an -ing form: “is used to getting up”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word or phrase that correctly completes the sentence.

The government%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'get', false, 1), ('B', 'got', false, 2), ('C', 'be getting', false, 3), ('D', 'getting', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Each of the vendors ______ a numbered stall.', '“Each of …” is singular, so it takes the singular verb “has”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'has', true, 1), ('B', 'are having', false, 2), ('C', 'have', false, 3), ('D', 'were having', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following makes a correct distinction between “pour” and “pore”?', 'She poured the tea into the cups; the farmer pored over the price list. (A pore is also a tiny opening in the skin.)', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following makes a correct distinction between “adverse” and “averse”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Both are kinds of container.', false, 1), ('B', 'To pore is to make a liquid flow; to pour is to study closely.', false, 2), ('C', 'To pour is to make a liquid flow from a container; to pore over something is to study it closely.', true, 3), ('D', 'Both mean to rain heavily.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following usages of the word “perishable” is correct?', 'Perishable goods, such as fresh vegetables, go bad quickly.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following usages of the word “tortuous” is correct?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'She perishabled the beans in a sack.', false, 1), ('B', 'Tomatoes are perishable, so the vendor tries to sell them on the day they arrive.', true, 2), ('C', 'He spoke in a perishable voice.', false, 3), ('D', 'The steel bridge is perishable and will last a hundred years.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What does “barter” mean?', 'In a barter, for example, a farmer gives rice and receives cheese in return; no money is used.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What does “equestrian” mean?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'To throw away goods that are spoiled', false, 1), ('B', 'To sell goods at a very high price', false, 2), ('C', 'To exchange goods for other goods without using money', true, 3), ('D', 'To borrow money from a bank', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Vegetable peels are ______, so they can be turned into compost.', 'Biodegradable materials can be broken down naturally by bacteria and other living things, which is what happens in a compost heap.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word that will correctly complete the sentence.

Cultivation is%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'transparent', false, 1), ('B', 'biodegradable', true, 2), ('C', 'flammable', false, 3), ('D', 'waterproof', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose one word for: “food grown without chemical fertilisers or pesticides”.', 'Organic food is grown without artificial chemicals; synthetic means man-made, and processed food has been changed in a factory.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Processed', false, 1), ('B', 'Organic', true, 2), ('C', 'Synthetic', false, 3), ('D', 'Imported', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The PUNGENT smell of dried chillies filled the hall.', 'Pungent means having a sharp, strong smell or taste.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'sharp and strong', true, 1), ('B', 'sweet', false, 2), ('C', 'pleasant and mild', false, 3), ('D', 'faint', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

By noon the spinach had WILTED in the hot sun.', 'Wilted means (of a plant) became limp and drooped.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ripened', false, 1), ('B', 'frozen', false, 2), ('C', 'grown', false, 3), ('D', 'drooped', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Good rain gave the farmers a BOUNTIFUL harvest of potatoes.', 'Bountiful means large in quantity; plentiful.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'plentiful', true, 1), ('B', 'late', false, 2), ('C', 'poor', false, 3), ('D', 'small', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

A VERSATILE vegetable such as the potato can be cooked in many ways.', 'Versatile means able to be used in many different ways.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'rare', false, 1), ('B', 'expensive', false, 2), ('C', 'adaptable', true, 3), ('D', 'tasteless', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The farmer made a MODEST profit from his first harvest.', 'Modest (of an amount) means not large.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'sudden', false, 1), ('B', 'secret', false, 2), ('C', 'small', true, 3), ('D', 'huge', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “fragrant”?', 'Fragrant means having a pleasant smell; foul-smelling means having a very unpleasant smell.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'aromatic', false, 1), ('B', 'perfumed', false, 2), ('C', 'sweet-smelling', false, 3), ('D', 'foul-smelling', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “wholesale”?', 'Wholesale is selling goods in large amounts to traders; retail is selling in small amounts to the public.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'bulk', false, 1), ('B', 'mass', false, 2), ('C', 'large-scale', false, 3), ('D', 'retail', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “tender”?', 'Tender (of food) means soft and easy to cut or chew; tough means hard to cut or chew.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'delicate', false, 1), ('B', 'tough', true, 2), ('C', 'gentle', false, 3), ('D', 'soft', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “profit”?', 'A profit is money gained; a loss is money lost.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'earnings', false, 1), ('B', 'loss', true, 2), ('C', 'gain', false, 3), ('D', 'return', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “spoil”?', 'Food that spoils goes bad; to preserve food is to keep it from going bad (by drying, salting or cooling it).', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'preserve', true, 1), ('B', 'rot', false, 2), ('C', 'decay', false, 3), ('D', 'go bad', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In a list of 46 vendors arranged by their sales, Pem is 19th from the top. What is her position from the bottom?', 'Position from the bottom = 46 − 19 + 1 = 28.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'In a horse race%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '28th', true, 1), ('B', '26th', false, 2), ('C', '27th', false, 3), ('D', '29th', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'At a market, a sack of potatoes is heavier than a sack of onions but lighter than a sack of rice. A sack of maize is heavier than the sack of rice. Which sack is the lightest?', 'Order from lightest: onions, potatoes, rice, maize. The lightest is the sack of onions.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Karma is heavier than Sonam%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Maize', false, 1), ('B', 'Rice', false, 2), ('C', 'Potatoes', false, 3), ('D', 'Onions', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A vendor buys a cabbage for Nu. 40 and sells it for Nu. 34. What is his loss percentage?', 'Loss = 40 − 34 = 6; 6 ÷ 40 × 100 = 15%. (17.6% is the loss wrongly taken on the selling price.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A number increases from 20 to 30%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '6%', false, 1), ('B', '12%', false, 2), ('C', '17.6%', false, 3), ('D', '15%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A vendor’s Saturday sales rose from Nu. 2,400 last week to Nu. 3,000 this week. By what percentage did they rise?', 'Rise = 3,000 − 2,400 = 600; 600 ÷ 2,400 × 100 = 25%. (20% is the rise wrongly divided by the new value, 3,000.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like '3 is 80\% of what number?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '20%', false, 1), ('B', '25%', true, 2), ('C', '30%', false, 3), ('D', '60%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If 3 kg of tomatoes cost Nu. 135, how much will 7 kg cost?', '1 kg costs 135 ÷ 3 = Nu. 45; 7 kg cost 7 × 45 = Nu. 315.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'rates-and-cost'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 945', false, 1), ('B', 'Nu. 305', false, 2), ('C', 'Nu. 280', false, 3), ('D', 'Nu. 315', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which letter comes next in the series?

X  V  S  O  J  ?', 'The letters go back 2, 3, 4, 5 places, so the next step is 6: J (10) − 6 = D (4).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

a  z  b%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'F', false, 1), ('B', 'E', false, 2), ('C', 'D', true, 3), ('D', 'C', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which pair of letters comes next in the series?

CY  EW  GU  ?', 'The first letter moves forward two places (C, E, G, I) and the second moves back two places (Y, W, U, S), giving IS.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

b  e  h%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'IT', false, 1), ('B', 'HT', false, 2), ('C', 'JS', false, 3), ('D', 'IS', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

2, 5, 14, 41, ?', 'Each number is three times the one before minus 1: 2 × 3 − 1 = 5, 5 × 3 − 1 = 14, 14 × 3 − 1 = 41, 41 × 3 − 1 = 122.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '121', false, 1), ('B', '123', false, 2), ('C', '82', false, 3), ('D', '122', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

120, 116, 108, 96, 80, ?', 'The numbers fall by 4, 8, 12, 16, so the next fall is 20: 80 − 20 = 60.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '56', false, 1), ('B', '62', false, 2), ('C', '60', true, 3), ('D', '64', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If:
6, 4 = 14
7, 3 = 11
5, 5 = 15
then 8, 5 = ?', 'Rule: multiply the two numbers and subtract their sum. 24 − 10 = 14, 21 − 10 = 11, 25 − 10 = 15, so 40 − 13 = 27.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-patterns'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If:
2, 3 = 10%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '40', false, 1), ('B', '35', false, 2), ('C', '27', true, 3), ('D', '13', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Basket is to vegetables as quiver is to:', 'A basket holds vegetables; a quiver holds arrows.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Bow', false, 1), ('B', 'Archer', false, 2), ('C', 'Arrows', true, 3), ('D', 'Target', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Kilogram is to mass as litre is to:', 'A kilogram is a unit of mass; a litre is a unit of volume. (Water and milk are things measured, not quantities.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Length', false, 1), ('B', 'Water', false, 2), ('C', 'Milk', false, 3), ('D', 'Volume', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If you unscramble the letters BAGEBAC, you get the name of a(n):', 'BAGEBAC unscrambles to CABBAGE, a vegetable.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'word-puzzles'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If you unscramble the letters YKANE%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Vegetable', true, 1), ('B', 'Tree', false, 2), ('C', 'Bird', false, 3), ('D', 'River', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which vegetable is the odd one out: spinach, lettuce, cabbage, carrot?', 'We eat the leaves of spinach, lettuce and cabbage; we eat the root of a carrot.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'odd-one-out'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which letter combination is the odd one out?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Spinach', false, 1), ('B', 'Cabbage', false, 2), ('C', 'Lettuce', false, 3), ('D', 'Carrot', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Statements: Some farmers are vendors. All vendors are early risers.

Conclusions:
I. Some farmers are early risers.
II. All early risers are farmers.', 'The farmers who are vendors are early risers, so I follows. Nothing says every early riser is a farmer, so II does not follow.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Both follow', false, 1), ('B', 'Only conclusion II follows', false, 2), ('C', 'Only conclusion I follows', true, 3), ('D', 'Neither conclusion follows', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Karma, Lhamo, Nima and Sangay each sell a different vegetable: beans, chillies, peas or spinach. Lhamo sells peas. Sangay sells beans. Karma does not sell chillies. What does Nima sell?', 'Peas (Lhamo) and beans (Sangay) are taken. Karma does not sell chillies, so Karma sells spinach, which leaves chillies for Nima.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Pema Dorji and Kesang Choden are two children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Chillies', true, 1), ('B', 'Peas', false, 2), ('C', 'Spinach', false, 3), ('D', 'Beans', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A cook makes a salad by choosing 3 of 5 different vegetables. How many different salads can she make?', 'The order does not matter: 5 × 4 × 3 ÷ (3 × 2 × 1) = 60 ÷ 6 = 10. (60 counts each choice once for every order.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'counting'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Five teams from Thimphu%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '60', false, 1), ('B', '8', false, 2), ('C', '15', false, 3), ('D', '10', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Sonam spent 1/4 of her money on rice and 2/5 of it on vegetables. She had Nu. 280 left. How much money did she have at first?', 'She spent 1/4 + 2/5 = 13/20, so 7/20 of her money is left. 7/20 = Nu. 280, so 1/20 = 40 and the whole is 20 × 40 = Nu. 800.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'fractions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Sonam and Pema were each given an apple pie%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 700', false, 1), ('B', 'Nu. 640', false, 2), ('C', 'Nu. 800', true, 3), ('D', 'Nu. 1,120', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Beans and peas are mixed in the ratio 3 : 5 in a 64 kg sack. How many kilograms of peas are in the sack?', 'There are 3 + 5 = 8 parts; one part is 64 ÷ 8 = 8 kg, so peas = 5 × 8 = 40 kg.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ratio-and-proportion'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'There are 24 students in a class%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '40 kg', true, 1), ('B', '38 kg', false, 2), ('C', '32 kg', false, 3), ('D', '24 kg', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Compare Column A and Column B.

Column A: 0.3 × 0.3
Column B: 0.3 ÷ 3', 'Column A = 0.09; Column B = 0.1. Column B is greater.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'quantitative-comparison'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Compare Column A and Column B.

Column A: 27%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The two quantities are equal', false, 1), ('B', 'The relationship cannot be determined', false, 2), ('C', 'Column A is greater', false, 3), ('D', 'Column B is greater', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'From his house, Karma walks 3 km north, 4 km east, 3 km south and then 1 km west. Where is he now from his house?', 'North 3 and south 3 cancel out. East 4 and west 1 leave 4 − 1 = 3 km east of the house.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'directions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which two statements are needed%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3 km west', false, 1), ('B', '11 km north', false, 2), ('C', '3 km east', true, 3), ('D', '5 km east', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A farmer’s truck leaves the village at 4:50 a.m. and reaches the market at 7:35 a.m. How long is the journey?', 'From 4:50 to 7:50 is 3 hours; 7:35 is 15 minutes earlier, so the journey takes 2 hours 45 minutes.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'I am a time of the day%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2 hours 45 minutes', true, 1), ('B', '2 hours 15 minutes', false, 2), ('C', '3 hours 45 minutes', false, 3), ('D', '3 hours 15 minutes', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In waste management, what do the “3 Rs” stand for?', 'The 3 Rs are Reduce (make less waste), Reuse (use things again) and Recycle (turn waste into new products).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Reduce, Reuse, Recycle', true, 1), ('B', 'Remove, Replace, Repair', false, 2), ('C', 'Read, Record, Report', false, 3), ('D', 'Rest, Repeat, Return', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In which year did Bhutan’s Parliament pass the Waste Prevention and Management Act?', 'The Waste Prevention and Management Act of Bhutan was passed in 2009 (rules under it followed later). Source: Waste Prevention and Management Act of Bhutan 2009.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2009', true, 1), ('B', '1999', false, 2), ('C', '2020', false, 3), ('D', '2015', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figures and answer the question.

The clocks follow a pattern. What time will the clock in Figure 5 show?', 'The clocks show 1:00, 2:30, 4:00 and 5:30: each is 1 hour 30 minutes later than the one before. 5:30 + 1:30 = 7:00.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which spiral figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b46-clocks.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '7:00', true, 1), ('B', '7:30', false, 2), ('C', '6:30', false, 3), ('D', '6:00', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Waste Inventory Survey 2019, National Statistics Bureau and National Environment Commission) and answer the question. The survey found 172.16 tonnes of solid waste generated a day.

About how many tonnes of plastics were generated each day?', '17.1% of 172.16 = 0.171 × 172.16 ≈ 29.4 tonnes. (27.2 is paper and cardboard, 36.5 is all other types.) Source: National Waste Inventory Survey 2019 (National Statistics Bureau with the National Environment Commission).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-composition.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 29.4 tonnes', true, 1), ('B', 'About 27.2 tonnes', false, 2), ('C', 'About 36.5 tonnes', false, 3), ('D', 'About 17.1 tonnes', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Waste Inventory Survey 2019, National Statistics Bureau and National Environment Commission) and answer the question. The survey found 172.16 tonnes of solid waste generated a day.

The share of food waste is about how many times the share of paper and cardboard?', '45.9 ÷ 15.8 ≈ 2.9. (45.9 ÷ 17.1 ≈ 2.7 compares with plastics; 45.9 ÷ 21.2 ≈ 2.2 compares with all other types.) Source: National Waste Inventory Survey 2019 (National Statistics Bureau with the National Environment Commission).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-composition.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 2.7 times', false, 1), ('B', 'About 2.9 times', true, 2), ('C', 'About 3.9 times', false, 3), ('D', 'About 2.2 times', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Waste Inventory Survey 2019, National Statistics Bureau and National Environment Commission) and answer the question. The survey found 172.16 tonnes of solid waste generated a day.

What percentage of the waste was plastics and paper and cardboard together?', '17.1% + 15.8% = 32.9%. Source: National Waste Inventory Survey 2019 (National Statistics Bureau with the National Environment Commission).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-composition.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '33.9%', false, 1), ('B', '38.3%', false, 2), ('C', '30.9%', false, 3), ('D', '32.9%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

Which school collected the most waste in total?', 'Totals: A 120 + 60 = 180 kg, B 95 + 85 = 180 kg, C 140 + 45 = 185 kg, D 80 + 70 = 150 kg. School C collected the most.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-schools.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'School B', false, 1), ('B', 'School C', true, 2), ('C', 'School D', false, 3), ('D', 'School A', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

How many kilograms of paper did the four schools collect altogether?', '120 + 95 + 140 + 80 = 435 kg. (260 kg is the plastic total.)', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-schools.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '425 kg', false, 1), ('B', '260 kg', false, 2), ('C', '435 kg', true, 3), ('D', '695 kg', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

At which school was the ratio of paper to plastic exactly 2 : 1?', 'A: 120 : 60 = 2 : 1. B: 95 : 85, C: 140 : 45 (about 3.1 : 1), D: 80 : 70. Only School A.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-schools.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'School C', false, 1), ('B', 'School A', true, 2), ('C', 'School D', false, 3), ('D', 'School B', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

In which month was the gap between compost produced and compost sold the largest?', 'Unsold compost: Jan 40 − 32 = 8, Feb 4, Mar 50 − 41 = 9, Apr 1, May 7, Jun 3 tonnes. March has the largest gap.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-compost.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'January', false, 1), ('B', 'May', false, 2), ('C', 'June', false, 3), ('D', 'March', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

How many tonnes of compost did the plant produce from January to June altogether?', '40 + 44 + 50 + 46 + 55 + 60 = 295 tonnes. (263 tonnes is the total sold.)', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-compost.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '263 tonnes', false, 1), ('B', '305 tonnes', false, 2), ('C', '285 tonnes', false, 3), ('D', '295 tonnes', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

By what percentage did the compost produced increase from January to June?', 'From 40 to 60 tonnes: increase 20; 20 ÷ 40 × 100 = 50%.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-compost.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '50%', true, 1), ('B', '33%', false, 2), ('C', '20%', false, 3), ('D', '78%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

Between which two consecutive hours did the number of customers served rise the most?', 'Rises: 12 → 30 is +18; 30 → 45 is +15. After 9–10 the numbers fall. The biggest rise is from 7–8 to 8–9.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-stall.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'From 11–12 to 12–1', false, 1), ('B', 'From 8–9 to 9–10', false, 2), ('C', 'From 9–10 to 10–11', false, 3), ('D', 'From 7–8 to 8–9', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

About what percentage of all the customers served from 7 a.m. to 1 p.m. were served in the busiest hour?', 'Total = 12 + 30 + 45 + 38 + 25 + 18 = 168. Busiest hour (9–10): 45 ÷ 168 × 100 ≈ 26.8%, about 27%.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-stall.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 30%', false, 1), ('B', 'About 45%', false, 2), ('C', 'About 27%', true, 3), ('D', 'About 23%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: National Waste Inventory Surveys 2019 and 2025, National Statistics Bureau) and answer the question.

Waste in Bhutan

| Item | 2019 | 2025 |
|---|---|---|
| Waste generated per day (kg) | 172,160 | 240,940 |
| Waste per person per day in government offices (kg) | 0.19 | 0.127 |

By how many kilograms did the waste generated per day increase from 2019 to 2025?', '240,940 − 172,160 = 68,780 kg. Source: National Waste Inventory Survey 2019 (172.16 tonnes a day) and National Waste Inventory Survey 2025 (launched June 2026), as reported by UNDP Bhutan and BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '68,780 kg', true, 1), ('B', '68,870 kg', false, 2), ('C', '69,780 kg', false, 3), ('D', '67,780 kg', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: National Waste Inventory Surveys 2019 and 2025, National Statistics Bureau) and answer the question.

Waste in Bhutan

| Item | 2019 | 2025 |
|---|---|---|
| Waste generated per day (kg) | 172,160 | 240,940 |
| Waste per person per day in government offices (kg) | 0.19 | 0.127 |

By about what percentage did the waste generated per day increase from 2019 to 2025?', '68,780 ÷ 172,160 × 100 ≈ 40.0%. (About 29% is the increase wrongly divided by the 2025 figure.) Source: National Waste Inventory Survey 2019 (172.16 tonnes a day) and National Waste Inventory Survey 2025 (launched June 2026), as reported by UNDP Bhutan and BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 14%', false, 1), ('B', 'About 40%', true, 2), ('C', 'About 69%', false, 3), ('D', 'About 29%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: National Waste Inventory Surveys 2019 and 2025, National Statistics Bureau) and answer the question.

Waste in Bhutan

| Item | 2019 | 2025 |
|---|---|---|
| Waste generated per day (kg) | 172,160 | 240,940 |
| Waste per person per day in government offices (kg) | 0.19 | 0.127 |

By about what percentage did the waste per person per day in government offices fall from 2019 to 2025?', 'Fall = 0.19 − 0.127 = 0.063 kg; 0.063 ÷ 0.19 × 100 ≈ 33.2%. (About 50% is the fall wrongly divided by the 2025 value.) Source: National Waste Inventory Survey 2019 (172.16 tonnes a day) and National Waste Inventory Survey 2025 (launched June 2026), as reported by UNDP Bhutan and BBS.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'advanced', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 50%', false, 1), ('B', 'About 6%', false, 2), ('C', 'About 63%', false, 3), ('D', 'About 33%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Prices paid by a scrap dealer

| Item | Price (Nu. per kg) |
|---|---|
| Plastic (PET) bottles | 12 |
| Cardboard | 5 |
| Aluminium cans | 60 |
| Glass bottles | 2 |

A school sells 25 kg of PET bottles, 40 kg of cardboard and 3 kg of aluminium cans. How much money does it receive?', '25 × 12 = 300; 40 × 5 = 200; 3 × 60 = 180. Total = 300 + 200 + 180 = Nu. 680.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 680', true, 1), ('B', 'Nu. 500', false, 2), ('C', 'Nu. 740', false, 3), ('D', 'Nu. 620', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (illustrative figures) and answer the question.

Prices paid by a scrap dealer

| Item | Price (Nu. per kg) |
|---|---|
| Plastic (PET) bottles | 12 |
| Cardboard | 5 |
| Aluminium cans | 60 |
| Glass bottles | 2 |

How many kilograms of cardboard bring the same money as 5 kg of aluminium cans?', '5 kg of cans = 5 × 60 = Nu. 300; 300 ÷ 5 = 60 kg of cardboard.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '25 kg', false, 1), ('B', '12 kg', false, 2), ('C', '60 kg', true, 3), ('D', '300 kg', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

How many of the 400 stalls mainly sell chillies?', '20% of 400 = 80.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-stalls.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '80', true, 1), ('B', '60', false, 2), ('C', '20', false, 3), ('D', '100', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

What angle at the centre does the “Fruit” slice make?', '15% of 360° = 54°.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-stalls.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '45°', false, 1), ('B', '54°', true, 2), ('C', '60°', false, 3), ('D', '15°', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

How many more stalls sell vegetables than fruit and dairy together?', 'Vegetables 45%; fruit and dairy 15% + 8% = 23%. Difference 22% of 400 = 88.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, '/papers/soma/b46-stalls.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '92', false, 1), ('B', '88', true, 2), ('C', '120', false, 3), ('D', '180', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Five sacks of rice weigh 12 kg, 15 kg, 9 kg, 18 kg and 21 kg. What is their mean weight?', '12 + 15 + 9 + 18 + 21 = 75; 75 ÷ 5 = 15 kg.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '12 kg', false, 1), ('B', '15 kg', true, 2), ('C', '75 kg', false, 3), ('D', '18 kg', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is the median of 14, 8, 20, 11, 17 and 25?', 'In order: 8, 11, 14, 17, 20, 25. With six values the median is the mean of the 3rd and 4th: (14 + 17) ÷ 2 = 15.5. (15.8 is the mean.)', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '15.5', true, 1), ('B', '14', false, 2), ('C', '15.8', false, 3), ('D', '17', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is the range of 34, 19, 47, 28 and 41?', 'Range = largest − smallest = 47 − 19 = 28.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '28', true, 1), ('B', '19', false, 2), ('C', '47', false, 3), ('D', '34', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A vendor sells 20 kg of beans at Nu. 60 per kg and 30 kg at Nu. 80 per kg. What is the average price per kilogram for all 50 kg?', 'Money = 20 × 60 + 30 × 80 = 1,200 + 2,400 = 3,600; 3,600 ÷ 50 = Nu. 72 (not the simple average 70, because more was sold at Nu. 80).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'averages'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A participant in Druk Super Star%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 72', true, 1), ('B', 'Nu. 75', false, 2), ('C', 'Nu. 70', false, 3), ('D', 'Nu. 68', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which type of graph best shows what share of a town’s total waste each type of waste (food, plastic, paper and so on) makes up?', 'Parts of one whole are best shown with a pie chart.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'choosing-graphs'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which type of graph would you use%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Pie chart', true, 1), ('B', 'Line graph', false, 2), ('C', 'Scatter graph', false, 3), ('D', 'Distance–time graph', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figure and answer the question.

Each row follows the same rule. Which number replaces the question mark?', 'In each row the third number is twice the sum of the first two: (3 + 5) × 2 = 16, (4 + 6) × 2 = 20, so (7 + 2) × 2 = 18.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which flag figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b46-grid.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '9', false, 1), ('B', '16', false, 2), ('C', '14', false, 3), ('D', '18', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཞུ་ཡིག་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

ཞུ་ཡིག
གུས་ཞབས་ ཐིམ་ཕུག་ ཁྲོམ་སྡེ་ལས་འཛིན་གྱི་ འགོ་དཔོན་ལུ།
ཞུ་དོན། ཆུ་ མ་འོང་བའི་སྐོར།
ང་བཅས་ སྡོད་སའི་ས་ཁོངས་ནང་ ཁྱིམ་ ༣༠ ཡོད། ཟླ་ ༡༡ པའི་ ཚེས་ ༥ ལུ་ ལམ་ བཟོ་བའི་སྐབས་ དུང་ལམ་ལུ་ སྐྱོན་ཆགས་སྟེ་ ཉིནམ་ ༦ གི་རིང་ ཆུ་ མ་འོང་། ང་བཅས་ཀྱིས་ འཐུང་ཆུ་ ཆུ་མིག་ལས་ འབག་དོ་ཡོདཔ་ཨིན། ཨ་ལུ་དང་ རྒསཔ་ཚུ་ལུ་ དཀའ་ངལ་ ཡོདཔ་ལས་ དུང་ལམ་ མགྱོགས་པ་ར་ ཉམས་བཅོས་ འབད་གནང་ ཞུ།
ཞུ་ཡིག་ཕུལ་མི། བསོད་ནམས།

ཞུ་ཡིག་འདི་ ག་ཅི་གི་ སྐོར་ལས་ཨིན་ན?

(What is this letter about?)', 'The subject line (ཞུ་དོན) says: ཆུ་ མ་འོང་བའི་སྐོར (about the water not coming). གསརཔ new p. 1045; ཚོད་བསྲེ vegetable p. 773. (Letter: word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes; ས་ཁོངས area p. 1002.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-dzongkha', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚོད་བསྲེ་ ཉོ་ནི', false, 1), ('B', 'སློབ་གྲྭ་ གསརཔ', false, 2), ('C', 'ལམ་ གསརཔ་ བཟོ་ནི', false, 3), ('D', 'ཆུ་ མ་འོང་བ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཞུ་ཡིག་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

ཞུ་ཡིག
གུས་ཞབས་ ཐིམ་ཕུག་ ཁྲོམ་སྡེ་ལས་འཛིན་གྱི་ འགོ་དཔོན་ལུ།
ཞུ་དོན། ཆུ་ མ་འོང་བའི་སྐོར།
ང་བཅས་ སྡོད་སའི་ས་ཁོངས་ནང་ ཁྱིམ་ ༣༠ ཡོད། ཟླ་ ༡༡ པའི་ ཚེས་ ༥ ལུ་ ལམ་ བཟོ་བའི་སྐབས་ དུང་ལམ་ལུ་ སྐྱོན་ཆགས་སྟེ་ ཉིནམ་ ༦ གི་རིང་ ཆུ་ མ་འོང་། ང་བཅས་ཀྱིས་ འཐུང་ཆུ་ ཆུ་མིག་ལས་ འབག་དོ་ཡོདཔ་ཨིན། ཨ་ལུ་དང་ རྒསཔ་ཚུ་ལུ་ དཀའ་ངལ་ ཡོདཔ་ལས་ དུང་ལམ་ མགྱོགས་པ་ར་ ཉམས་བཅོས་ འབད་གནང་ ཞུ།
ཞུ་ཡིག་ཕུལ་མི། བསོད་ནམས།

ས་ཁོངས་ནང་ ཁྱིམ་ ག་དེམ་ཅིག་ ཡོད་ག?

(How many houses are there in the area?)', 'ཁྱིམ་ ༣༠ ཡོད (there are 30 houses). ༦ is the number of days, ༥ the date and ༡༡ the month. (Letter: word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes; ས་ཁོངས area p. 1002.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-dzongkha', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '༥', false, 1), ('B', '༣༠', true, 2), ('C', '༡༡', false, 3), ('D', '༦', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཞུ་ཡིག་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

ཞུ་ཡིག
གུས་ཞབས་ ཐིམ་ཕུག་ ཁྲོམ་སྡེ་ལས་འཛིན་གྱི་ འགོ་དཔོན་ལུ།
ཞུ་དོན། ཆུ་ མ་འོང་བའི་སྐོར།
ང་བཅས་ སྡོད་སའི་ས་ཁོངས་ནང་ ཁྱིམ་ ༣༠ ཡོད། ཟླ་ ༡༡ པའི་ ཚེས་ ༥ ལུ་ ལམ་ བཟོ་བའི་སྐབས་ དུང་ལམ་ལུ་ སྐྱོན་ཆགས་སྟེ་ ཉིནམ་ ༦ གི་རིང་ ཆུ་ མ་འོང་། ང་བཅས་ཀྱིས་ འཐུང་ཆུ་ ཆུ་མིག་ལས་ འབག་དོ་ཡོདཔ་ཨིན། ཨ་ལུ་དང་ རྒསཔ་ཚུ་ལུ་ དཀའ་ངལ་ ཡོདཔ་ལས་ དུང་ལམ་ མགྱོགས་པ་ར་ ཉམས་བཅོས་ འབད་གནང་ ཞུ།
ཞུ་ཡིག་ཕུལ་མི། བསོད་ནམས།

དུང་ལམ་ལུ་ སྐྱོན་ ནམ་ ཆགས་ཅི་ག?

(When was the pipeline damaged?)', 'ལམ་ བཟོ་བའི་སྐབས་ དུང་ལམ་ལུ་ སྐྱོན་ཆགས (the pipeline was damaged while the road was being built). ཆརཔ rain p. 249; ཕྱི་རུ evening p. 578. (Letter: word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes; ས་ཁོངས area p. 1002.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-dzongkha', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྱིམ་ བཟོ་བའི་སྐབས', false, 1), ('B', 'ལམ་ བཟོ་བའི་སྐབས', true, 2), ('C', 'ཆརཔ་ རྐྱབ་པའི་སྐབས', false, 3), ('D', 'ཕྱི་རུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཞུ་ཡིག་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

ཞུ་ཡིག
གུས་ཞབས་ ཐིམ་ཕུག་ ཁྲོམ་སྡེ་ལས་འཛིན་གྱི་ འགོ་དཔོན་ལུ།
ཞུ་དོན། ཆུ་ མ་འོང་བའི་སྐོར།
ང་བཅས་ སྡོད་སའི་ས་ཁོངས་ནང་ ཁྱིམ་ ༣༠ ཡོད། ཟླ་ ༡༡ པའི་ ཚེས་ ༥ ལུ་ ལམ་ བཟོ་བའི་སྐབས་ དུང་ལམ་ལུ་ སྐྱོན་ཆགས་སྟེ་ ཉིནམ་ ༦ གི་རིང་ ཆུ་ མ་འོང་། ང་བཅས་ཀྱིས་ འཐུང་ཆུ་ ཆུ་མིག་ལས་ འབག་དོ་ཡོདཔ་ཨིན། ཨ་ལུ་དང་ རྒསཔ་ཚུ་ལུ་ དཀའ་ངལ་ ཡོདཔ་ལས་ དུང་ལམ་ མགྱོགས་པ་ར་ ཉམས་བཅོས་ འབད་གནང་ ཞུ།
ཞུ་ཡིག་ཕུལ་མི། བསོད་ནམས།

ཉིནམ་ ག་དེམ་ཅིག་གི་རིང་ ཆུ་ མ་འོང་ག?

(For how many days has the water not come?)', 'ཉིནམ་ ༦ གི་རིང་ ཆུ་ མ་འོང (no water for six days). ༥ is the date on which the pipeline was damaged. (Letter: word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes; ས་ཁོངས area p. 1002.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-dzongkha', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '༣༠', false, 1), ('B', '༦', true, 2), ('C', '༡༡', false, 3), ('D', '༥', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཞུ་ཡིག་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

ཞུ་ཡིག
གུས་ཞབས་ ཐིམ་ཕུག་ ཁྲོམ་སྡེ་ལས་འཛིན་གྱི་ འགོ་དཔོན་ལུ།
ཞུ་དོན། ཆུ་ མ་འོང་བའི་སྐོར།
ང་བཅས་ སྡོད་སའི་ས་ཁོངས་ནང་ ཁྱིམ་ ༣༠ ཡོད། ཟླ་ ༡༡ པའི་ ཚེས་ ༥ ལུ་ ལམ་ བཟོ་བའི་སྐབས་ དུང་ལམ་ལུ་ སྐྱོན་ཆགས་སྟེ་ ཉིནམ་ ༦ གི་རིང་ ཆུ་ མ་འོང་། ང་བཅས་ཀྱིས་ འཐུང་ཆུ་ ཆུ་མིག་ལས་ འབག་དོ་ཡོདཔ་ཨིན། ཨ་ལུ་དང་ རྒསཔ་ཚུ་ལུ་ དཀའ་ངལ་ ཡོདཔ་ལས་ དུང་ལམ་ མགྱོགས་པ་ར་ ཉམས་བཅོས་ འབད་གནང་ ཞུ།
ཞུ་ཡིག་ཕུལ་མི། བསོད་ནམས།

འཐུང་ཆུ་ ག་ཏེ་ལས་ འབག་དོ་ཡོདཔ་སྨོ?

(From where are the households carrying drinking water?)', 'འཐུང་ཆུ་ ཆུ་མིག་ལས་ འབག (they carry drinking water from a spring; ཆུ་མིག spring, DDC Dictionary p. 252). (Letter: word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes; ས་ཁོངས area p. 1002.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b46-dzongkha', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཆུ་མིག', true, 1), ('B', 'ཁྲོམ་སྡེ་ལས་འཛིན', false, 2), ('C', 'ལམ', false, 3), ('D', 'སློབ་གྲྭ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཞིབ་ཆ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཞིབ་ཆ”?)', '“ཞིབ་ཆ” (detail, careful (wrong options: spring, date, moon/month, pp. 252, 767, 844)) and “ཞིབ་ཞིབ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 812 and 813 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚེས', false, 1), ('B', 'ཟླཝ', false, 2), ('C', 'ཞིབ་ཞིབ', true, 3), ('D', 'ཆུ་མིག', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཆ་རྐྱེན” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཆ་རྐྱེན”?)', '“ཆ་རྐྱེན” (facility, provision (wrong options: day, rain, house, pp. 290, 249, 79)) and “མཐུན་རྐྱེན” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 241 and 374 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྱིམ', false, 1), ('B', 'མཐུན་རྐྱེན', true, 2), ('C', 'ཆརཔ', false, 3), ('D', 'ཉིནམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ད་ལན” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ད་ལན”?)', '“ད་ལན” (now, this time; DDC gloss: hereby (wrong options: school, sun, road, pp. 1037, 290, 950)) and “ད་ལམ” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 386 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ད་ལམ', true, 1), ('B', 'སློབ་གྲྭ', false, 2), ('C', 'ཉིམ', false, 3), ('D', 'ལམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཕྱག་འཚལ་བ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཕྱག་འཚལ་བ”?)', '“ཕྱག་འཚལ་བ” (prostrate, bow (wrong options: vegetable, lama, water, pp. 773, 619, 249)) and “ཕྱག་ཕུལ་བ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 573 and 574 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཆུ', false, 1), ('B', 'ཕྱག་ཕུལ་བ', true, 2), ('C', 'བླམ', false, 3), ('D', 'ཚོད་བསྲེ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཕངས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཕངས”?)', '“ཕངས” (affection, attachment (wrong options: child, pipeline, date, pp. 1084, 390, 767)) and “སྡི་ཆེ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 559 and 465 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚེས', false, 1), ('B', 'ཨ་ལུ', false, 2), ('C', 'དུང་ལམ', false, 3), ('D', 'སྡི་ཆེ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ཁོ་གིས་ སླབ་མི་འདི་ བདེན་ མེན། ______ ཨིན།

(Fill the blank with the opposite: “What he said is not TRUE. It is a ___.”)', 'The opposite of བདེན (true) is ཤོབ (lie). Source: DDC Dzongkha-English Dictionary, pp. 439 and 993 (marked OPP); ཁོ he p. 73.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཤོབ', true, 1), ('B', 'བདེན', false, 2), ('C', 'ཆུ་མིག', false, 3), ('D', 'ཞུ་དོན', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཐོག་ཁ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “ཐོག་ཁ”?)', '“ཐོག་ཁ” and “འོག་ལུ” are opposites (on top of, above / under, below). Source: DDC Dzongkha-English Dictionary, pp. 364 and 861 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འོག་ལུ', true, 1), ('B', 'བླམ', false, 2), ('C', 'ཉིནམ', false, 3), ('D', 'ཁྱིམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དམངས” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “དམངས”?)', '“དམངས” and “སྒེར” are opposites (the public, popular / private, personal). Source: DDC Dzongkha-English Dictionary, pp. 706 and 185 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚེས', false, 1), ('B', 'སྒེར', true, 2), ('C', 'ལམ', false, 3), ('D', 'ཆུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“བླངས” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “བླངས”?)', '“བླངས” and “སྤང” are opposites (accept, take up / give up, reject). Source: DDC Dzongkha-English Dictionary, p. 619 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྤང', true, 1), ('B', 'ཚོད་བསྲེ', false, 2), ('C', 'ཉིམ', false, 3), ('D', 'ཕྱི་རུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“བརྐྱངས” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “བརྐྱངས”?)', '“བརྐྱངས” and “བསྐུམ” are opposites (stretch out, straighten / draw in, contract). Source: DDC Dzongkha-English Dictionary, p. 50 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བསྐུམ', true, 1), ('B', 'དུང་ལམ', false, 2), ('C', 'སློབ་གྲྭ', false, 3), ('D', 'ཆརཔ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གིས་ བླམ་ལུ་ ______ ཕུལ་ཡི།

(I offered the lama ___ (water to drink).)', 'For a lama the honorific of འཐུང་ཆུ (drinking water) is གསོལ་ཆུ. Source: DDC Dzongkha-English Dictionary, pp. 380 and 1052 (ཕུལ ''offer'', honorific form, p. 567).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཆུ་མིག', false, 1), ('B', 'འཐུང་ཆུ', false, 2), ('C', 'ཆརཔ', false, 3), ('D', 'གསོལ་ཆུ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གིས་ ཆུ་མིག་ལས་ ______ འབག་ཡི།

(I carried ___ (drinking water) from the spring.)', 'Honorific words are not used for oneself, so the plain word འཐུང་ཆུ is correct. Source: DDC Dzongkha-English Dictionary, p. 380 (འབག ''carry'', p. 636); honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཞལ་འདྲིས', false, 1), ('B', 'འཐུང་ཆུ', true, 2), ('C', 'ཁྱལ', false, 3), ('D', 'གསོལ་ཆུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གི་ ཨ་པ་ བླམ་དང་ ______ ཡོད།

(My father is ___ (acquainted) with the lama.)', 'Speaking of acquaintance with a lama, the honorific of ངོ་ཤེས (acquaintance) is ཞལ་འདྲིས. Source: DDC Dzongkha-English Dictionary, pp. 210 and 808 (ཨ་པ father p. 1082).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ངོ་ཤེས', false, 1), ('B', 'ཁེ་འབབ', false, 2), ('C', 'གསོལ་ཆུ', false, 3), ('D', 'ཞལ་འདྲིས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་ བསོད་ནམས་དང་ ______ ཡོད།

(I am ___ (acquainted) with Sonam.)', 'Between ordinary people, and for oneself, the plain word ངོ་ཤེས is used. Source: DDC Dzongkha-English Dictionary, p. 210; honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གསོལ་ཆུ', false, 1), ('B', 'ངོ་ཤེས', true, 2), ('C', 'ཞལ་འདྲིས', false, 3), ('D', 'ཁྲལ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ཁྲོམ་ནང་ ཚོད་བསྲེ་གི་ ______ མཐོ་དྲགས་པས།

(In town the ___ (price) of vegetables is too high.)', 'གོང་ཚད means price, rate. Source: DDC Dzongkha-English Dictionary, p. 114 (ཚོད་བསྲེ vegetable p. 773; མཐོ་དྲགས ''too high'' p. 376; ཁྲོམ town p. 90).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐབས་སྐབས', false, 1), ('B', 'གོང་ཚད', true, 2), ('C', 'ཞུ་དོན', false, 3), ('D', 'ཚེས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

དུང་ལམ་______་ ཉམས་བཅོས་ འབད་ཡི།

(Choose the correct genitive particle: “The repair of the pipeline was done.”)', 'The genitive particle is written གྱི after མ, ན, ར and ལ. “དུང་ལམ” ends in མ, so: དུང་ལམ་གྱི་ (The Grammar of Dzongkha, ch. 4, p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཀྱི', false, 1), ('B', 'འི', false, 2), ('C', 'གི', false, 3), ('D', 'གྱི', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

བསོད་ནམས་______་ ཞུ་ཡིག་ བྲིས་ཡི།

(Choose the correct ergative particle: “Sonam wrote the letter.”)', 'The ergative particle follows the genitive rule: ཀྱིས after ད, བ and ས. “བསོད་ནམས” ends in ས, so: བསོད་ནམས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡིས', false, 1), ('B', 'གྱིས', false, 2), ('C', 'གིས', false, 3), ('D', 'ཀྱིས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཆུ་མིག་______་ ཆུ་ བསིལ་ཏོང་ཏོ་ཨིན།

(Choose the correct genitive particle: “The water of the spring is cold.”)', 'The genitive particle is written གི after ག and ང. “ཆུ་མིག” ends in ག, so: ཆུ་མིག་གི་ (The Grammar of Dzongkha, ch. 4, p. 103; བསིལ་ཏོང་ཏོ cold, DDC Dictionary p. 1057).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཀྱི', false, 1), ('B', 'གི', true, 2), ('C', 'འི', false, 3), ('D', 'གྱི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “pipeline” is correct?)', 'Pipeline is spelt དུང་ལམ. Source: DDC Dzongkha-English Dictionary, p. 390.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དུང་ལཾ', false, 1), ('B', 'དུང་ལམ', true, 2), ('C', 'གདུང་ལམ', false, 3), ('D', 'དུངས་ལམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “repair, maintenance” is correct?)', 'Repair, maintenance is spelt ཉམས་བཅོས. Source: DDC Dzongkha-English Dictionary, p. 284.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-46"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཉམ་བཅོས', false, 1), ('B', 'ཉམས་བཅོས', true, 2), ('C', 'ཉམས་བཅོད', false, 3), ('D', 'ཉམས་གཅོས', false, 4)) as v(label, body, ok, pos);

commit;
