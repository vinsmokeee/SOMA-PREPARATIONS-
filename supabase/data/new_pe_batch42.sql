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

insert into public.topics (subject_id, slug, name) select id, 'time-and-calendars', 'Time and calendars' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'word-puzzles', 'Word puzzles' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan judges its progress not only by income but also by how well its people live. To measure this, the Centre for Bhutan & GNH Studies compiles the Gross National Happiness (GNH) Index. The index is built from 33 indicators grouped into nine domains: psychological well-being, health, education, time use, cultural diversity and resilience, good governance, community vitality, ecological diversity and resilience, and living standards. All nine domains carry equal weight, because each is regarded as equally important to a good life.

The information comes from a nationwide survey. Trained interviewers visit households chosen at random in every dzongkhag and question members aged 15 and above face to face. In the 2022 round, 11,052 people took part.

A person is counted as happy when he or she has enough, or “sufficiency”, in at least 66 per cent of the weighted indicators. The index rose from 0.743 in 2010 to 0.756 in 2015 and to 0.781 in 2022. Its findings help the government decide where policies and resources are needed most.

How many indicators make up the GNH Index?', '“The index is built from 33 indicators grouped into nine domains.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-english', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '9', false, 1), ('B', '33', true, 2), ('C', '66', false, 3), ('D', '15', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan judges its progress not only by income but also by how well its people live. To measure this, the Centre for Bhutan & GNH Studies compiles the Gross National Happiness (GNH) Index. The index is built from 33 indicators grouped into nine domains: psychological well-being, health, education, time use, cultural diversity and resilience, good governance, community vitality, ecological diversity and resilience, and living standards. All nine domains carry equal weight, because each is regarded as equally important to a good life.

The information comes from a nationwide survey. Trained interviewers visit households chosen at random in every dzongkhag and question members aged 15 and above face to face. In the 2022 round, 11,052 people took part.

A person is counted as happy when he or she has enough, or “sufficiency”, in at least 66 per cent of the weighted indicators. The index rose from 0.743 in 2010 to 0.756 in 2015 and to 0.781 in 2022. Its findings help the government decide where policies and resources are needed most.

Who is interviewed in the GNH survey?', '“Trained interviewers visit households chosen at random in every dzongkhag and question members aged 15 and above.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-english', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Only government officials in Thimphu', false, 1), ('B', 'Only people who volunteer by letter', false, 2), ('C', 'Every person in Bhutan, including small children', false, 3), ('D', 'Members aged 15 and above of households chosen at random', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan judges its progress not only by income but also by how well its people live. To measure this, the Centre for Bhutan & GNH Studies compiles the Gross National Happiness (GNH) Index. The index is built from 33 indicators grouped into nine domains: psychological well-being, health, education, time use, cultural diversity and resilience, good governance, community vitality, ecological diversity and resilience, and living standards. All nine domains carry equal weight, because each is regarded as equally important to a good life.

The information comes from a nationwide survey. Trained interviewers visit households chosen at random in every dzongkhag and question members aged 15 and above face to face. In the 2022 round, 11,052 people took part.

A person is counted as happy when he or she has enough, or “sufficiency”, in at least 66 per cent of the weighted indicators. The index rose from 0.743 in 2010 to 0.756 in 2015 and to 0.781 in 2022. Its findings help the government decide where policies and resources are needed most.

Why do all nine domains carry equal weight?', '“All nine domains carry equal weight, because each is regarded as equally important to a good life.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-english', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The government has nine ministries', false, 1), ('B', 'Each is regarded as equally important to a good life', true, 2), ('C', 'The survey has nine interviewers', false, 3), ('D', 'Each domain has the same number of indicators', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan judges its progress not only by income but also by how well its people live. To measure this, the Centre for Bhutan & GNH Studies compiles the Gross National Happiness (GNH) Index. The index is built from 33 indicators grouped into nine domains: psychological well-being, health, education, time use, cultural diversity and resilience, good governance, community vitality, ecological diversity and resilience, and living standards. All nine domains carry equal weight, because each is regarded as equally important to a good life.

The information comes from a nationwide survey. Trained interviewers visit households chosen at random in every dzongkhag and question members aged 15 and above face to face. In the 2022 round, 11,052 people took part.

A person is counted as happy when he or she has enough, or “sufficiency”, in at least 66 per cent of the weighted indicators. The index rose from 0.743 in 2010 to 0.756 in 2015 and to 0.781 in 2022. Its findings help the government decide where policies and resources are needed most.

The word “sufficiency” in the third paragraph most nearly means', 'The passage itself glosses it: a person “has enough, or ‘sufficiency’”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-english', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'having nothing at all', false, 1), ('B', 'having enough of something', true, 2), ('C', 'having far too much of something', false, 3), ('D', 'sharing with others', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Bhutan judges its progress not only by income but also by how well its people live. To measure this, the Centre for Bhutan & GNH Studies compiles the Gross National Happiness (GNH) Index. The index is built from 33 indicators grouped into nine domains: psychological well-being, health, education, time use, cultural diversity and resilience, good governance, community vitality, ecological diversity and resilience, and living standards. All nine domains carry equal weight, because each is regarded as equally important to a good life.

The information comes from a nationwide survey. Trained interviewers visit households chosen at random in every dzongkhag and question members aged 15 and above face to face. In the 2022 round, 11,052 people took part.

A person is counted as happy when he or she has enough, or “sufficiency”, in at least 66 per cent of the weighted indicators. The index rose from 0.743 in 2010 to 0.756 in 2015 and to 0.781 in 2022. Its findings help the government decide where policies and resources are needed most.

Which of the following is NOT one of the nine domains named in the passage?', 'Time use, community vitality and living standards are all in the list of domains; foreign trade is not.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-english', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Living standards', false, 1), ('B', 'Community vitality', false, 2), ('C', 'Foreign trade', true, 3), ('D', 'Time use', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

If the price of the cloth ______ lower, more customers would buy it.', 'An imagined (unreal) present condition with “would” in the main clause takes the past subjunctive: “If the price were lower …”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

The poverty rates%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'has been', false, 1), ('B', 'were', true, 2), ('C', 'is', false, 3), ('D', 'will be', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

She has been running her grocery shop ______ 2015.', 'A starting point in time with the present perfect continuous takes “since”; “for” is used with a length of time (for ten years).', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word or phrase that correctly completes the sentence.

The government%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'for', false, 1), ('B', 'since', true, 2), ('C', 'at', false, 3), ('D', 'during', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The customer asked the shopkeeper how much the rice ______.', 'In a reported question the word order is that of a statement and the tense moves back: “asked … how much the rice cost”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

I asked the children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'is it costing', false, 1), ('B', 'does it cost', false, 2), ('C', 'did it cost', false, 3), ('D', 'cost', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Bhutan depends heavily ______ India for its imports.', 'The verb “depend” is followed by “on”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'on', true, 1), ('B', 'at', false, 2), ('C', 'with', false, 3), ('D', 'from', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The goods will be delivered ______ Friday at the latest.', '“By” means “not later than” a time; “at the latest” confirms a deadline. “Until” is for an action that continues up to a time.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'until', false, 1), ('B', 'since', false, 2), ('C', 'during', false, 3), ('D', 'by', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following makes a correct distinction between “credible” and “creditable”?', 'A credible witness is believed; a creditable result earns praise.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following makes a correct distinction between “adverse” and “averse”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Credible means believable; creditable means deserving praise.', true, 1), ('B', 'Both mean able to borrow money.', false, 2), ('C', 'Credible means deserving praise; creditable means believable.', false, 3), ('D', 'Both mean easy to forget.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following usages of the word “haggle” is correct?', 'To haggle is to argue about a price before agreeing on it.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following usages of the word “tortuous” is correct?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'She wore a haggle to the party.', false, 1), ('B', 'At the weekend market, buyers often haggle over the price of chillies.', true, 2), ('C', 'The haggle of the river was very loud.', false, 3), ('D', 'He haggled the door shut quietly.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What does “consignment” mean?', 'A consignment is a quantity of goods delivered or sent at one time.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What does “equestrian” mean?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'A shop that sells second-hand clothes only', false, 1), ('B', 'A signature on a letter', false, 2), ('C', 'A batch of goods sent to a buyer', true, 3), ('D', 'A tax on income', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The new trade agreement is expected to ______ exports.', 'To boost is to increase or raise; to boast is to brag; to beset is to trouble; to berate is to scold.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word that will correctly complete the sentence.

Cultivation is%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'berate', false, 1), ('B', 'boost', true, 2), ('C', 'boast', false, 3), ('D', 'beset', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose one word for: “a person or company that legally brings goods into a country from abroad to sell them”.', 'An importer brings goods in; an exporter sends goods out; a hawker sells goods in the street; an auditor checks accounts.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Importer', true, 1), ('B', 'Auditor', false, 2), ('C', 'Hawker', false, 3), ('D', 'Exporter', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Business was BRISK at the weekend market.', 'Brisk means active and busy.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'quiet', false, 1), ('B', 'slow', false, 2), ('C', 'lively', true, 3), ('D', 'costly', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The trader was WARY of buying goods from an unknown supplier.', 'Wary means careful about possible danger or problems.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'cautious', true, 1), ('B', 'careless', false, 2), ('C', 'angry', false, 3), ('D', 'eager', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Survey interviewers must stay IMPARTIAL when they ask questions.', 'Impartial means not favouring one side.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'uncertain', false, 1), ('B', 'unfair', false, 2), ('C', 'unkind', false, 3), ('D', 'unbiased', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The village grew PROSPEROUS after the new road was built.', 'Prosperous means successful and rich.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'wealthy', true, 1), ('B', 'crowded', false, 2), ('C', 'peaceful', false, 3), ('D', 'poor', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

A THRIVING handicraft business employs ten weavers.', 'Thriving means growing strongly and successfully.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'failing', false, 1), ('B', 'empty', false, 2), ('C', 'ancient', false, 3), ('D', 'flourishing', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “surplus”?', 'A surplus is an amount left over (more than needed); a deficit is a shortfall.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'deficit', true, 1), ('B', 'plenty', false, 2), ('C', 'excess', false, 3), ('D', 'profit', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “creditor”?', 'A creditor is owed money; a debtor owes money.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'debtor', true, 1), ('B', 'lender', false, 2), ('C', 'owner', false, 3), ('D', 'banker', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “vibrant”?', 'Vibrant means full of energy and life; dull means lacking interest or brightness.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'lively', false, 1), ('B', 'colourful', false, 2), ('C', 'bright', false, 3), ('D', 'dull', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “durable”?', 'Durable means long-lasting; flimsy means weak and easily damaged.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'strong', false, 1), ('B', 'flimsy', true, 2), ('C', 'sturdy', false, 3), ('D', 'lasting', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “inflate”?', 'To inflate is to fill with air or increase; to deflate is to let air out or reduce.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'deflate', true, 1), ('B', 'expand', false, 2), ('C', 'swell', false, 3), ('D', 'raise', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In a line of 52 taxis at a taxi stand, Dorji’s taxi is 19th from the front. What is its position from the back?', '52 − 19 + 1 = 34th.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'In a horse race%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '32nd', false, 1), ('B', '34th', true, 2), ('C', '33rd', false, 3), ('D', '35th', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Among five shopkeepers, Kinley sold more than Dema, Wangmo sold less than Pasang but more than Kinley, and Yeshi sold less than Dema. Who sold the second most?', 'From most to least: Pasang, Wangmo, Kinley, Dema, Yeshi. The second is Wangmo.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Karma is heavier than Sonam%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Kinley', false, 1), ('B', 'Wangmo', true, 2), ('C', 'Pasang', false, 3), ('D', 'Dema', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A trader buys a carpet for Nu. 1,500 and sells it for Nu. 1,800. What is his profit percentage?', 'Profit = 300; 300 ÷ 1,500 × 100 = 20% (profit is worked out on the cost price).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A number increases from 20 to 30%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '30%', false, 1), ('B', '16%', false, 2), ('C', '20%', true, 3), ('D', '25%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A pair of boots marked Nu. 1,240 is sold at a discount of 25%. What is the selling price?', '25% of 1,240 = 310; 1,240 − 310 = Nu. 930.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like '3 is 80\% of what number?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 990', false, 1), ('B', 'Nu. 310', false, 2), ('C', 'Nu. 1,215', false, 3), ('D', 'Nu. 930', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is 65% of 420?', '0.65 × 420 = 273.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like '3 is 80\% of what number?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '283', false, 1), ('B', '273', true, 2), ('C', '252', false, 3), ('D', '263', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

5, 12, 26, 54, 110, ?', 'Each term is doubled and 2 is added: 110 × 2 + 2 = 222.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '166', false, 1), ('B', '222', true, 2), ('C', '224', false, 3), ('D', '220', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

6, 8, 12, 18, 26, ?', 'The differences are 2, 4, 6, 8, so the next difference is 10: 26 + 10 = 36.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '34', false, 1), ('B', '36', true, 2), ('C', '32', false, 3), ('D', '38', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which letter comes next in the series?

A  C  F  H  K  ?', 'The gaps alternate +2, +3, +2, +3, so the next gap is +2: K (11) + 2 = M (13).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

a  z  b%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'O', false, 1), ('B', 'M', true, 2), ('C', 'N', false, 3), ('D', 'L', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which pair of letters comes next in the series?

KB  LD  MF  ?', 'The first letter moves forward one (K, L, M, N) and the second moves forward two (B, D, F, H): NH.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

b  e  h%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'NH', true, 1), ('B', 'MH', false, 2), ('C', 'OH', false, 3), ('D', 'NG', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If:
1, 7 = 50
3, 4 = 25
6, 2 = 40
then 5, 5 = ?', 'Rule: add the squares of the two numbers. 1 + 49 = 50, 9 + 16 = 25, 36 + 4 = 40, so 25 + 25 = 50.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-patterns'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If:
2, 3 = 10%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '25', false, 1), ('B', '50', true, 2), ('C', '10', false, 3), ('D', '55', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Shopkeeper is to shop as farmer is to:', 'A shopkeeper works in a shop; a farmer works in a field (the place of work).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Crop', false, 1), ('B', 'Plough', false, 2), ('C', 'Market', false, 3), ('D', 'Field', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Seller is to buyer as lender is to:', 'A seller and a buyer are the two sides of a sale; a lender and a borrower are the two sides of a loan.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Banker', false, 1), ('B', 'Money', false, 2), ('C', 'Loan', false, 3), ('D', 'Borrower', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If you unscramble the letters TAPOOT, you get the name of a:', 'TAPOOT unscrambles to POTATO, a vegetable.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'word-puzzles'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If you unscramble the letters YKANE%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Vegetable', true, 1), ('B', 'Bird', false, 2), ('C', 'River', false, 3), ('D', 'Tool', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number is the odd one out: 196, 256, 290, 324?', '196, 256 and 324 are perfect squares (14², 16², 18²); 290 is not a square.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'odd-one-out'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which letter combination is the odd one out?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '256', false, 1), ('B', '196', false, 2), ('C', '290', true, 3), ('D', '324', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Statements: All shopkeepers are traders. Some traders are farmers.

Conclusions:
I. Some shopkeepers are farmers.
II. All farmers are traders.', 'The traders who are farmers may not be shopkeepers, so I does not follow; only some farmers are known to be traders, so II does not follow.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Only conclusion II follows', false, 1), ('B', 'Neither follows', true, 2), ('C', 'Both follow', false, 3), ('D', 'Only conclusion I follows', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If three days after today is Saturday, what day was two days before yesterday?', 'Three days after today is Saturday, so today is Wednesday; yesterday was Tuesday, and two days before Tuesday is Sunday.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Pema Dorji and Kesang Choden are two children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Monday', false, 1), ('B', 'Tuesday', false, 2), ('C', 'Sunday', true, 3), ('D', 'Saturday', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A tea shop offers 4 kinds of tea and 3 kinds of biscuits. How many different tea-and-biscuit pairs can a customer choose?', '4 × 3 = 12 pairs.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'counting'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Five teams from Thimphu%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '12', true, 1), ('B', '9', false, 2), ('C', '7', false, 3), ('D', '16', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A fruit seller sold 2/5 of his apples in the morning and 1/3 of the remaining apples in the afternoon. What fraction of the apples is left?', 'After the morning 3/5 is left; 1/3 of 3/5 = 1/5 is sold; 3/5 − 1/5 = 2/5 is left.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'fractions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Sonam and Pema were each given an apple pie%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3/5', false, 1), ('B', '4/15', false, 2), ('C', '2/5', true, 3), ('D', '1/3', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Two partners invest Nu. 40,000 and Nu. 50,000 in a shop and share a profit of Nu. 36,000 in the ratio of their investments. How much is the larger share?', '40,000 : 50,000 = 4 : 5. 9 parts = 36,000, so 1 part = 4,000; the larger share is 5 × 4,000 = Nu. 20,000.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ratio-and-proportion'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'There are 24 students in a class%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 16,000', false, 1), ('B', 'Nu. 20,000', true, 2), ('C', 'Nu. 18,000', false, 3), ('D', 'Nu. 22,500', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Compare Column A and Column B.

Column A: 3/5 of 45
Column B: 0.65 × 40', '3/5 of 45 = 27 and 0.65 × 40 = 26, so Column A is greater.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'quantitative-comparison'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Compare Column A and Column B.

Column A: 27%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Column A is greater', true, 1), ('B', 'The relationship cannot be determined', false, 2), ('C', 'Column B is greater', false, 3), ('D', 'The two quantities are equal', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'From her shop, Choki walks 4 km north, turns right and walks 6 km, then turns right again and walks 9 km. In which direction is she now from her shop?', 'Facing north, a right turn faces east (6 km east); another right turn faces south, and 9 km south takes her 5 km south of the start. She is 5 km south and 6 km east: south-east.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'directions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which two statements are needed%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'North-west', false, 1), ('B', 'South-west', false, 2), ('C', 'South-east', true, 3), ('D', 'North-east', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A shop opens at 8:45 a.m. and closes at 7:15 p.m. For how long is it open?', '8:45 a.m. to 6:45 p.m. is 10 hours; to 7:15 p.m. is 30 minutes more: 10 h 30 min.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'I am a time of the day%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '10 h 15 min', false, 1), ('B', '11 h 30 min', false, 2), ('C', '10 h 30 min', true, 3), ('D', '9 h 30 min', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is the term for the difference between the value of a country’s exports and the value of its imports?', 'The balance of trade is exports minus imports; when imports are larger it is a trade deficit.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Exchange rate', false, 1), ('B', 'Gross Domestic Product', false, 2), ('C', 'Inflation', false, 3), ('D', 'Balance of trade', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A document that a seller sends to a buyer, listing the goods supplied and the amount to be paid, is called a(n):', 'An invoice lists goods or services and the amount due; a ledger is an account book; a cheque is an order to a bank to pay.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Cheque', false, 1), ('B', 'Ledger', false, 2), ('C', 'Licence', false, 3), ('D', 'Invoice', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figures and answer the question.

Each figure is a cross made of squares. How many squares will Figure 5 have?', '1, 5, 9, 13: each new figure adds one square to each of the four arms (+4), so Figure 5 has 13 + 4 = 17.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'figure-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which spiral figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b42-cross.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '16', false, 1), ('B', '17', true, 2), ('C', '25', false, 3), ('D', '21', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Bhutan Trade Statistics 2024, Ministry of Finance) and answer the question.

Bhutan’s trade in 2024 (Nu. billion)

| | Exports | Imports |
|---|---|---|
| With India | 31.3 | 95.3 |
| With all countries | 43.3 | 115.2 |

What was Bhutan’s overall trade deficit in 2024 (imports minus exports)?', '115.2 − 43.3 = Nu. 71.9 billion. Source: Ministry of Finance, Bhutan Trade Statistics 2024 (reported by The Bhutanese).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 71.9 billion', true, 1), ('B', 'Nu. 64.0 billion', false, 2), ('C', 'Nu. 158.5 billion', false, 3), ('D', 'Nu. 81.9 billion', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Bhutan Trade Statistics 2024, Ministry of Finance) and answer the question.

Bhutan’s trade in 2024 (Nu. billion)

| | Exports | Imports |
|---|---|---|
| With India | 31.3 | 95.3 |
| With all countries | 43.3 | 115.2 |

What was the value of Bhutan’s exports to countries other than India?', '43.3 − 31.3 = Nu. 12.0 billion. Source: Ministry of Finance, Bhutan Trade Statistics 2024 (reported by The Bhutanese).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 19.9 billion', false, 1), ('B', 'Nu. 74.6 billion', false, 2), ('C', 'Nu. 31.3 billion', false, 3), ('D', 'Nu. 12.0 billion', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Bhutan Trade Statistics 2024, Ministry of Finance) and answer the question.

Bhutan’s trade in 2024 (Nu. billion)

| | Exports | Imports |
|---|---|---|
| With India | 31.3 | 95.3 |
| With all countries | 43.3 | 115.2 |

About what percentage of Bhutan’s exports went to India?', '31.3 ÷ 43.3 × 100 ≈ 72.3%. Source: Ministry of Finance, Bhutan Trade Statistics 2024 (reported by The Bhutanese).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 72%', true, 1), ('B', 'About 64%', false, 2), ('C', 'About 83%', false, 3), ('D', 'About 28%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Bhutan Trade Statistics 2024, Ministry of Finance) and answer the question.

Bhutan’s trade in 2024 (Nu. billion)

| | Exports | Imports |
|---|---|---|
| With India | 31.3 | 95.3 |
| With all countries | 43.3 | 115.2 |

About what percentage of Bhutan’s imports came from India?', '95.3 ÷ 115.2 × 100 ≈ 82.7%. Source: Ministry of Finance, Bhutan Trade Statistics 2024 (reported by The Bhutanese).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 95%', false, 1), ('B', 'About 72%', false, 2), ('C', 'About 17%', false, 3), ('D', 'About 83%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Bhutan Trade Statistics 2024, Ministry of Finance) and answer the question.

Bhutan’s trade in 2024 (Nu. billion)

| | Exports | Imports |
|---|---|---|
| With India | 31.3 | 95.3 |
| With all countries | 43.3 | 115.2 |

What was Bhutan’s trade deficit with India?', '95.3 − 31.3 = Nu. 64.0 billion. Source: Ministry of Finance, Bhutan Trade Statistics 2024 (reported by The Bhutanese).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 126.6 billion', false, 1), ('B', 'Nu. 54.0 billion', false, 2), ('C', 'Nu. 64.0 billion', true, 3), ('D', 'Nu. 71.9 billion', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Bhutan Trade Statistics 2024) and answer the question.

What was Bhutan’s trade deficit with countries other than India in 2024?', '19,861 − 12,051 = Nu. 7,810 million. Source: Bhutan Trade Statistics 2024, as used by the Agricultural Marketing division (reported by Kuensel via Asia News Network).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-nonindia.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 6,810 million', false, 1), ('B', 'Nu. 8,810 million', false, 2), ('C', 'Nu. 7,810 million', true, 3), ('D', 'Nu. 31,912 million', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Bhutan Trade Statistics 2024) and answer the question.

Imports from these countries were about how many times the exports to them?', '19,861 ÷ 12,051 ≈ 1.648, about 1.6 times. Source: Bhutan Trade Statistics 2024, as used by the Agricultural Marketing division (reported by Kuensel via Asia News Network).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-nonindia.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 2.6 times', false, 1), ('B', 'About 2.0 times', false, 2), ('C', 'About 1.2 times', false, 3), ('D', 'About 1.6 times', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Bhutan Trade Statistics 2024) and answer the question.

What was the total value of this trade (exports plus imports)?', '12,051 + 19,861 = Nu. 31,912 million. Source: Bhutan Trade Statistics 2024, as used by the Agricultural Marketing division (reported by Kuensel via Asia News Network).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-nonindia.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 32,912 million', false, 1), ('B', 'Nu. 31,912 million', true, 2), ('C', 'Nu. 7,810 million', false, 3), ('D', 'Nu. 30,912 million', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Department of Revenue and Customs) and answer the question.

By how much did Bhutan’s exports to Thailand rise from 2023 to 2024?', '84 − 11.25 = Nu. 72.75 million. Source: Department of Revenue and Customs, Bhutan (reported by The Nation, Thailand, April 2025).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-thailand.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 72.75 million', true, 1), ('B', 'Nu. 95.25 million', false, 2), ('C', 'Nu. 62.75 million', false, 3), ('D', 'Nu. 73.25 million', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: Department of Revenue and Customs) and answer the question.

The 2024 exports were about how many times the 2023 exports?', '84 ÷ 11.25 ≈ 7.47, about 7.5 times. Source: Department of Revenue and Customs, Bhutan (reported by The Nation, Thailand, April 2025).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-thailand.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 6.5 times', false, 1), ('B', 'About 8.4 times', false, 2), ('C', 'About 11 times', false, 3), ('D', 'About 7.5 times', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

Between which two months did sales rise the most?', 'Rises: Jan–Feb 25, Feb–Mar 15, Apr–May 35, May–Jun 45 (Mar–Apr fell 10). The largest is May–June.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-sales.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'January and February', false, 1), ('B', 'May and June', true, 2), ('C', 'April and May', false, 3), ('D', 'February and March', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

In which month were sales lower than in the month before?', 'Sales fell from 150 in March to 140 in April.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-sales.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'April', true, 1), ('B', 'February', false, 2), ('C', 'May', false, 3), ('D', 'March', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

What were the average monthly sales from January to June?', '110 + 135 + 150 + 140 + 175 + 220 = 930; 930 ÷ 6 = 155.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-sales.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 150 thousand', false, 1), ('B', 'Nu. 165 thousand', false, 2), ('C', 'Nu. 155 thousand', true, 3), ('D', 'Nu. 160 thousand', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

By what percentage did sales grow from January to June?', 'Rise 220 − 110 = 110; 110 ÷ 110 × 100 = 100%.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-sales.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '50%', false, 1), ('B', '220%', false, 2), ('C', '100%', true, 3), ('D', '110%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

What were the total sales from April to June?', '140 + 175 + 220 = 535.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-sales.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 545 thousand', false, 1), ('B', 'Nu. 535 thousand', true, 2), ('C', 'Nu. 525 thousand', false, 3), ('D', 'Nu. 395 thousand', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

How much does the shop spend on rent each month?', '20% of 60,000 = Nu. 12,000.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-expenses.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 20,000', false, 1), ('B', 'Nu. 30,000', false, 2), ('C', 'Nu. 12,000', true, 3), ('D', 'Nu. 9,000', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

What angle at the centre does the “Wages” slice make?', '15% of 360° = 54°.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-expenses.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '45°', false, 1), ('B', '54°', true, 2), ('C', '15°', false, 3), ('D', '60°', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

What fraction of the expenses goes on transport and electricity together?', '10% + 5% = 15% = 15/100 = 3/20.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-expenses.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1/5', false, 1), ('B', '1/10', false, 2), ('C', '3/20', true, 3), ('D', '3/10', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

For how many minutes did the van stand still?', 'The line is flat (distance stays 60 km) from 2 h to 2.5 h: half an hour = 30 minutes.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'distance-time-graphs'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-van.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '60', false, 1), ('B', '30', true, 2), ('C', '90', false, 3), ('D', '20', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

Including the halt, what was the van’s average speed over the 4 hours?', '120 km ÷ 4 h = 30 km/h.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'distance-time-graphs'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, '/papers/soma/b42-van.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '34 km/h', false, 1), ('B', '30 km/h', true, 2), ('C', '40 km/h', false, 3), ('D', '35 km/h', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A shop counted its customers on seven days: 42, 38, 51, 38, 45, 60 and 38. What is the median?', 'In order: 38, 38, 38, 42, 45, 51, 60. The middle (4th) value is 42.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '45', false, 1), ('B', '38', false, 2), ('C', '44.6', false, 3), ('D', '42', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The price of 1 kg of cheese at eight shops was Nu. 380, 400, 420, 400, 450, 400, 380 and 420. What is the mode?', 'Nu. 400 appears three times, more often than any other price.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 380', false, 1), ('B', 'Nu. 400', true, 2), ('C', 'Nu. 406.25', false, 3), ('D', 'Nu. 420', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A trader’s average daily sales for 6 days were Nu. 4,500. On the 7th day he sold goods worth Nu. 6,600. What is his new average for the 7 days?', '6 × 4,500 = 27,000; 27,000 + 6,600 = 33,600; 33,600 ÷ 7 = Nu. 4,800.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'averages'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A participant in Druk Super Star%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nu. 5,000', false, 1), ('B', 'Nu. 4,800', true, 2), ('C', 'Nu. 4,650', false, 3), ('D', 'Nu. 5,550', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which type of graph best shows how the value of Bhutan’s exports changed from year to year between 2015 and 2024?', 'A change over time is best shown with a line graph.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'choosing-graphs'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which type of graph would you use%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Line graph', true, 1), ('B', 'Distance–time graph', false, 2), ('C', 'Scatter graph', false, 3), ('D', 'Pie chart', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figure and answer the question.

The three numbers in every row of the grid follow the same rule. Which number should take the place of the question mark?', 'Square the first number and add the second: 3² + 4 = 13, 5² + 2 = 27, so 6² + 3 = 39.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which flag figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b42-grid.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '45', false, 1), ('B', '33', false, 2), ('C', '39', true, 3), ('D', '21', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡི་གུ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

མགྲོན་འབོད།
ཨཔ་དང་ཨའི་ཚུ་ལུ།
སྤུ་ན་ཁ་ སློབ་གྲྭ་འདི་ གཞི་འཛུགས་འབད་དེ་ ལོ་ ཉི་ཤུ་རྩ་ལྔ་ ཡོདཔ་ལས་ ལོ་འཁོར་དུས་སྟོན་ ཟླ་བ་ ༣ པའི་ ཚེས་ ༡༢ ལུ་ འབད་ནི་ཨིན།
དུས་སྟོན་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་ཞིནམ་ལས་ ཕྱི་རུ་ ཆུ་ཚོད་ ༤ ལུ་ མཇུག་བསྡུ་འོང་།
རྫོང་བདག་ སྐུ་མགྲོན་གཙོ་བོ་ སྦེ་ ཕེབས་འོང་། སློབ་ཕྲུག་ཚུ་གིས་ གླུ་གར་ སྟོན་འོང་། ག་ར་ལུ་ གུང་ཚིགས་ ཡོདཔ་ཨིན།
ཁྱེད་ཚུ་ ཕེབས་གནང་ ཟེར་ ཞུ་ནི་ཨིན།
དབུ་འཛིན།

མགྲོན་འབོད་འདི་ ག་ཅི་གི་དོན་ལུ་ཨིན་ན?

(What is the invitation for?)', 'It is for the school''s anniversary celebration (ལོ་འཁོར་དུས་སྟོན, anniversary (DDC Dzongkha-English Dictionary, p. 966.))', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-dzongkha', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གཉེན་སྟོན', false, 1), ('B', 'རྩེད་འགྲན', false, 2), ('C', 'ལོ་འཁོར་དུས་སྟོན', true, 3), ('D', 'ཚེས་བཅུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡི་གུ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

མགྲོན་འབོད།
ཨཔ་དང་ཨའི་ཚུ་ལུ།
སྤུ་ན་ཁ་ སློབ་གྲྭ་འདི་ གཞི་འཛུགས་འབད་དེ་ ལོ་ ཉི་ཤུ་རྩ་ལྔ་ ཡོདཔ་ལས་ ལོ་འཁོར་དུས་སྟོན་ ཟླ་བ་ ༣ པའི་ ཚེས་ ༡༢ ལུ་ འབད་ནི་ཨིན།
དུས་སྟོན་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་ཞིནམ་ལས་ ཕྱི་རུ་ ཆུ་ཚོད་ ༤ ལུ་ མཇུག་བསྡུ་འོང་།
རྫོང་བདག་ སྐུ་མགྲོན་གཙོ་བོ་ སྦེ་ ཕེབས་འོང་། སློབ་ཕྲུག་ཚུ་གིས་ གླུ་གར་ སྟོན་འོང་། ག་ར་ལུ་ གུང་ཚིགས་ ཡོདཔ་ཨིན།
ཁྱེད་ཚུ་ ཕེབས་གནང་ ཟེར་ ཞུ་ནི་ཨིན།
དབུ་འཛིན།

སློབ་གྲྭ་ གཞི་འཛུགས་འབད་དེ་ ལོ་ ག་དེམ་ཅིག་ ཡོད་ག?

(How many years ago was the school established?)', 'Twenty-five years (ཉི་ཤུ་རྩ་ལྔ (DDC Dzongkha-English Dictionary, p. 288.))', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-dzongkha', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཉི་ཤུ', false, 1), ('B', 'ཉི་ཤུ་རྩ་ལྔ', true, 2), ('C', 'ཉི་ཤུ་རྩ་གཅིག', false, 3), ('D', 'སུམ་ཅུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡི་གུ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

མགྲོན་འབོད།
ཨཔ་དང་ཨའི་ཚུ་ལུ།
སྤུ་ན་ཁ་ སློབ་གྲྭ་འདི་ གཞི་འཛུགས་འབད་དེ་ ལོ་ ཉི་ཤུ་རྩ་ལྔ་ ཡོདཔ་ལས་ ལོ་འཁོར་དུས་སྟོན་ ཟླ་བ་ ༣ པའི་ ཚེས་ ༡༢ ལུ་ འབད་ནི་ཨིན།
དུས་སྟོན་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་ཞིནམ་ལས་ ཕྱི་རུ་ ཆུ་ཚོད་ ༤ ལུ་ མཇུག་བསྡུ་འོང་།
རྫོང་བདག་ སྐུ་མགྲོན་གཙོ་བོ་ སྦེ་ ཕེབས་འོང་། སློབ་ཕྲུག་ཚུ་གིས་ གླུ་གར་ སྟོན་འོང་། ག་ར་ལུ་ གུང་ཚིགས་ ཡོདཔ་ཨིན།
ཁྱེད་ཚུ་ ཕེབས་གནང་ ཟེར་ ཞུ་ནི་ཨིན།
དབུ་འཛིན།

སྐུ་མགྲོན་གཙོ་བོ་ ག་སྨོ?

(Who is the chief guest?)', 'The Dzongdag comes as chief guest (སྐུ་མགྲོན་གཙོ་བོ ''chief guest'' (DDC Dzongkha-English Dictionary, p. 32.))', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-dzongkha', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དབུ་འཛིན', false, 1), ('B', 'སློབ་དཔོན', false, 2), ('C', 'ཨཔ་དང་ཨའི', false, 3), ('D', 'རྫོང་བདག', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡི་གུ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

མགྲོན་འབོད།
ཨཔ་དང་ཨའི་ཚུ་ལུ།
སྤུ་ན་ཁ་ སློབ་གྲྭ་འདི་ གཞི་འཛུགས་འབད་དེ་ ལོ་ ཉི་ཤུ་རྩ་ལྔ་ ཡོདཔ་ལས་ ལོ་འཁོར་དུས་སྟོན་ ཟླ་བ་ ༣ པའི་ ཚེས་ ༡༢ ལུ་ འབད་ནི་ཨིན།
དུས་སྟོན་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་ཞིནམ་ལས་ ཕྱི་རུ་ ཆུ་ཚོད་ ༤ ལུ་ མཇུག་བསྡུ་འོང་།
རྫོང་བདག་ སྐུ་མགྲོན་གཙོ་བོ་ སྦེ་ ཕེབས་འོང་། སློབ་ཕྲུག་ཚུ་གིས་ གླུ་གར་ སྟོན་འོང་། ག་ར་ལུ་ གུང་ཚིགས་ ཡོདཔ་ཨིན།
ཁྱེད་ཚུ་ ཕེབས་གནང་ ཟེར་ ཞུ་ནི་ཨིན།
དབུ་འཛིན།

དུས་སྟོན་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ལུ་ མཇུག་བསྡུ་འོང་ག?

(At what time will the celebration end?)', 'It ends at 4 o''clock in the evening (ཕྱི་རུ་ ཆུ་ཚོད་ ༤; མཇུག་བསྡུ ''end'' is the opposite of འགོ་བཙུགས ''begin'' (DDC Dzongkha-English Dictionary, p. 578.))', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-dzongkha', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '༤', true, 1), ('B', '༩', false, 2), ('C', '༡༢', false, 3), ('D', '༣', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡི་གུ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the letter and answer the question.)

མགྲོན་འབོད།
ཨཔ་དང་ཨའི་ཚུ་ལུ།
སྤུ་ན་ཁ་ སློབ་གྲྭ་འདི་ གཞི་འཛུགས་འབད་དེ་ ལོ་ ཉི་ཤུ་རྩ་ལྔ་ ཡོདཔ་ལས་ ལོ་འཁོར་དུས་སྟོན་ ཟླ་བ་ ༣ པའི་ ཚེས་ ༡༢ ལུ་ འབད་ནི་ཨིན།
དུས་སྟོན་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་ཞིནམ་ལས་ ཕྱི་རུ་ ཆུ་ཚོད་ ༤ ལུ་ མཇུག་བསྡུ་འོང་།
རྫོང་བདག་ སྐུ་མགྲོན་གཙོ་བོ་ སྦེ་ ཕེབས་འོང་། སློབ་ཕྲུག་ཚུ་གིས་ གླུ་གར་ སྟོན་འོང་། ག་ར་ལུ་ གུང་ཚིགས་ ཡོདཔ་ཨིན།
ཁྱེད་ཚུ་ ཕེབས་གནང་ ཟེར་ ཞུ་ནི་ཨིན།
དབུ་འཛིན།

མགྲོན་འབོད་འདི་ ག་གིས་ ག་ལུ་ བཏང་ཡི་ག?

(Who sent the invitation, and to whom?)', 'The letter is addressed to the parents (ཨཔ་དང་ཨའི ''parents'' (DDC Dzongkha-English Dictionary, p. 1087.)) and signed by the principal (དབུ་འཛིན ''principal'', p. 631)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b42-dzongkha', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྫོང་བདག་གིས་ དབུ་འཛིན་ལུ', false, 1), ('B', 'ཨཔ་དང་ཨའི་ཚུ་གིས་ སློབ་ཕྲུག་ཚུ་ལུ', false, 2), ('C', 'སློབ་ཕྲུག་ཚུ་གིས་ རྫོང་བདག་ལུ', false, 3), ('D', 'དབུ་འཛིན་གྱིས་ ཨཔ་དང་ཨའི་ཚུ་ལུ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཐིག་ཁྲམ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཐིག་ཁྲམ”?)', '“ཐིག་ཁྲམ” (diagram, graph, table) and “ཐིག་རིས” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 358 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཐིག་རིས', true, 1), ('B', 'ཆུ་ཚོད', false, 2), ('C', 'ཞུ་ཡིག', false, 3), ('D', 'བྱ་དགའ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ངལ་རངས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ངལ་རངས”?)', '“ངལ་རངས” (appreciation, satisfaction) and “ཡི་རངས” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 205 and 877 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གུང་ཚིགས', false, 1), ('B', 'ཕྱི་རུ', false, 2), ('C', 'རྩེད་འགྲན', false, 3), ('D', 'ཡི་རངས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“པད་ཚོད” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “པད་ཚོད”?)', '“པད་ཚོད” (spinach) and “ཧོན་ཚོད” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 524 and 1072 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཧོན་ཚོད', true, 1), ('B', 'བླམ་བན་ད', false, 2), ('C', 'ཨ་རུ་ར', false, 3), ('D', 'ཀ་ཀུ་རུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“གཞུང་ལམ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “གཞུང་ལམ”?)', '“གཞུང་ལམ” (main road, highway) and “རྒྱ་ལམ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 827 and 170 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཟླ་བ', false, 1), ('B', 'ཚེས', false, 2), ('C', 'རྒྱ་ལམ', true, 3), ('D', 'མགྲོན་པོ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དཀྲོག་ཁ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “དཀྲོག་ཁ”?)', '“དཀྲོག་ཁ” (rumour) and “དཀྲོག་གཏམ” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 12 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གཉེན་སྟོན', false, 1), ('B', 'སློབ་གྲྭ', false, 2), ('C', 'དཀྲོག་གཏམ', true, 3), ('D', 'བྱ་དགའ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ཁོ་ གཡོ་གཡོཝ་ མེན། ______ ཨིན།

(Fill the blank with the opposite: “He is not CROOKED. He is ___.”)', 'The opposite of གཡོ་གཡོཝ (crooked, bent) is ཕྲང་ཏང་ཏ (straight, honest, upright). Source: DDC Dzongkha-English Dictionary, pp. 898 and 586 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡི་རངས', false, 1), ('B', 'གཡོ་གཡོཝ', false, 2), ('C', 'བྱ་དགའ', false, 3), ('D', 'ཕྲང་ཏང་ཏ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ཚོང་པ་ཁོ་ལུ་ ད་ལོ་ གྱོང་རྒུད་ མེད། ______ ཡོད།

(Fill the blank with the opposite: “The trader had no LOSS this year. He had ___.”)', 'The opposite of གྱོང་རྒུད (loss, cost) is ཁེབ་ས (profit, gain, earnings). Source: DDC Dzongkha-English Dictionary, pp. 118 and 73 (marked OPP); ཚོང་པ ''businessman, trader'' p. 770, ད་ལོ ''this year'' p. 386.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕྱི་རུ', false, 1), ('B', 'གྱོང་རྒུད', false, 2), ('C', 'ཞུ་ཡིག', false, 3), ('D', 'ཁེབ་ས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དགའ་བ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “དགའ་བ”?)', '“དགའ་བ” and “སྐྱོ་བ” are opposites (gladness, joy / sadness). Source: DDC Dzongkha-English Dictionary, pp. 140 and 46 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཞུ་ཡིག', false, 1), ('B', 'ཆུ་ཚོད', false, 2), ('C', 'ཕྱི་རུ', false, 3), ('D', 'སྐྱོ་བ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དམའ་བ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “དམའ་བ”?)', '“དམའ་བ” and “མཐོ་བ” are opposites (low / high). Source: DDC Dzongkha-English Dictionary, pp. 708 and 376 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཐོ་བ', true, 1), ('B', 'མགྲོན་པོ', false, 2), ('C', 'གུང་ཚིགས', false, 3), ('D', 'ཚེས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“འཕེལ་བ” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “འཕེལ་བ”?)', '“འཕེལ་བ” and “འགྲིབ” are opposites (grow, increase / diminish, dwindle). Source: DDC Dzongkha-English Dictionary, pp. 589 and 161 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྟོན', false, 1), ('B', 'འགྲིབ', true, 2), ('C', 'ཕེབས', false, 3), ('D', 'ཕུལ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་བཅས་ཀྱིས་ རྫོང་བདག་ལུ་ ______ ཅིག་ ཕུལ་ཡི།

(We offered a ___ (knife) to the Dzongdag.)', 'A knife offered to a respected person takes the honorific ཕྱག་གྲི (honorific of གྱི་ཅུ, knife). Source: DDC Dzongkha-English Dictionary, pp. 118 and 572.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ངོ་པར', false, 1), ('B', 'ཕོགས', false, 2), ('C', 'གྱི་ཅུ', false, 3), ('D', 'ཕྱག་གྲི', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གི་ ______ ཚུ་ ཐིམ་ཕུག་ལུ་ སྡོདཔ་ཨིན།

(My ___ (relatives) live in Thimphu.)', 'Honorific words are not used for oneself, so the plain word ཉེཝ (cousin, relative) is correct; སྐུ་ཉེ is its honorific. Source: DDC Dzongkha-English Dictionary, pp. 296 and 33; སྡོད ''stay, live'' p. 469.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐུ་པར', false, 1), ('B', 'ཕྱག་གྲི', false, 2), ('C', 'སྐུ་ཉེ', false, 3), ('D', 'ཉེཝ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

རྫོང་བདག་གི་ ______ འདི་ ལེགས་ཤོམ་ཨིན།

(The Dzongdag''s ___ (photograph) is fine.)', 'For a respected person the honorific of ངོ་པར (photograph) is སྐུ་པར. Source: DDC Dzongkha-English Dictionary, pp. 208 and 34.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐུ་པར', true, 1), ('B', 'ངོ་པར', false, 2), ('C', 'ཕ་ཡུལ', false, 3), ('D', 'གྱི་ཅུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

རྫོང་བདག་གི་ ______ སྤུ་ན་ཁ་ ཨིན།

(The Dzongdag''s ___ (native place) is Punakha.)', 'For a respected person the honorific of ཕ་ཡུལ (native land, home) is འཁྲུངས་ཡུལ (birthplace). Source: DDC Dzongkha-English Dictionary, pp. 558 and 100.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕ་ཡུལ', false, 1), ('B', 'འཁྲུངས་ཡུལ', true, 2), ('C', 'གྱི་ཅུ', false, 3), ('D', 'ངོ་པར', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གི་ ______ ཉུང་།

(My ___ (salary) is small.)', 'Honorific words are not used for oneself, so the plain word ཕོགས (salary) is correct; གསོལ་ཕོགས is its honorific. Source: DDC Dzongkha-English Dictionary, p. 571.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕྱག་གྲི', false, 1), ('B', 'གསོལ་ཕོགས', false, 2), ('C', 'སྐུ་པར', false, 3), ('D', 'ཕོགས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཚོང་ཁང་______་ནང་ ཅ་ཆས་ མང་རབས་ཅིག་ ཡོད།

(Choose the correct genitive particle: “There are many goods in the shop.”)', 'The genitive particle is written གི after ག and ང. “ཚོང་ཁང” (shop, DDC Dictionary p. 769) ends in ང, so: ཚོང་ཁང་གི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འི', false, 1), ('B', 'གི', true, 2), ('C', 'གྱི', false, 3), ('D', 'ཀྱི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

དབུ་འཛིན་______་ མགྲོན་འབོད་ བྲིས་ཡི།

(Choose the correct ergative particle: “The principal wrote the invitation.”)', 'The ergative particle follows the genitive rule: གྱིས after ན, མ, ར and ལ. “དབུ་འཛིན” ends in ན, so: དབུ་འཛིན་གྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཀྱིས', false, 1), ('B', 'གིས', false, 2), ('C', 'གྱིས', true, 3), ('D', 'ཡིས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

བཀྲ་ཤིས་______་ ཚོང་ཁང་ ཐིམ་ཕུག་ལུ་ ཡོད།

(Choose the correct genitive particle: “Tashi''s shop is in Thimphu.”)', 'The genitive particle is written ཀྱི after ད, བ and ས. “བཀྲ་ཤིས” ends in ས, so: བཀྲ་ཤིས་ཀྱི་ཚོང་ཁང་ (The Grammar of Dzongkha, ch. 4, p. 103; Thimphu is spelt ཐིམ་ཕུག as in the Grammar).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གི', false, 1), ('B', 'འི', false, 2), ('C', 'གྱི', false, 3), ('D', 'ཀྱི', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཚོང་ཁང་འདི་ནང་ གོང་མཐོ་______ འདི་ གཟི་ཨིན།

(Choose the correct word: “In this shop the MOST expensive thing is the zi.”)', 'The superlative ‘most’ is shown by ཤོས, e.g. གོང་མཐོ་ཤོས་གཟི་ཨིན། ‘Cat’s eye onyx (zi) is the most expensive thing’ (The Grammar of Dzongkha, ch. 4 §5, pp. 125–127). བ is the comparative ‘than’.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'advanced', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བ', false, 1), ('B', 'ཤོས', true, 2), ('C', 'ཀྱིས', false, 3), ('D', 'ལུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “invitation” is correct?)', 'Invitation is spelt མགྲོན་འབོད. Source: DDC Dzongkha-English Dictionary, p. 152.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-42"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མགྲོན་འབོར', false, 1), ('B', 'མགྲོན་འབོད', true, 2), ('C', 'འགྲོན་འབོད', false, 3), ('D', 'མགྲོན་བོད', false, 4)) as v(label, body, ok, pos);

commit;
