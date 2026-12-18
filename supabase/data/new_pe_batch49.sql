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

insert into public.topics (subject_id, slug, name) select id, 'rates-and-work', 'Rates and work' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'ratio-and-proportion', 'Ratio and proportion' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'time-and-calendars', 'Time and calendars' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'word-puzzles', 'Word puzzles' from public.subjects where slug = 'logic-analytical-problem-solving' on conflict (subject_id, slug) do nothing;

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

De-suung, a name that means “guardians of peace”, is a national service programme that began in 2011 under the patronage of His Majesty the King. Its volunteers, known as De-suups, are easy to spot in their bright orange uniforms.

Before they serve, volunteers complete a training course that lasts a few weeks. The course is meant to build discipline, teamwork, integrity and respect, so that the trainees are ready to help others whenever they are needed.

Trained De-suups serve the country in many ways. They assist people during floods, fires and other disasters, keep order at national events and celebrations, and join efforts to protect the environment.

In November 2020 the De-suung National Service was launched to involve young people in building the nation. Under it, teams of De-suups have built water-supply schemes for villages, the first of them in Guma, Punakha. While working on these schemes, the volunteers also pick up practical skills, such as laying water pipes across steep slopes.

According to the passage, what does the name “De-suung” mean?', '“De-suung, a name that means ‘guardians of peace’ …”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-english', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Builders of the nation', false, 1), ('B', 'Soldiers of the King', false, 2), ('C', 'Friends of nature', false, 3), ('D', 'Guardians of peace', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

De-suung, a name that means “guardians of peace”, is a national service programme that began in 2011 under the patronage of His Majesty the King. Its volunteers, known as De-suups, are easy to spot in their bright orange uniforms.

Before they serve, volunteers complete a training course that lasts a few weeks. The course is meant to build discipline, teamwork, integrity and respect, so that the trainees are ready to help others whenever they are needed.

Trained De-suups serve the country in many ways. They assist people during floods, fires and other disasters, keep order at national events and celebrations, and join efforts to protect the environment.

In November 2020 the De-suung National Service was launched to involve young people in building the nation. Under it, teams of De-suups have built water-supply schemes for villages, the first of them in Guma, Punakha. While working on these schemes, the volunteers also pick up practical skills, such as laying water pipes across steep slopes.

When was the De-suung National Service launched?', '“In November 2020 the De-suung National Service was launched.” (2011 is when the De-suung programme itself began.)', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-english', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'In 2010', false, 1), ('B', 'In November 2011', false, 2), ('C', 'In November 2020', true, 3), ('D', 'In 2011', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

De-suung, a name that means “guardians of peace”, is a national service programme that began in 2011 under the patronage of His Majesty the King. Its volunteers, known as De-suups, are easy to spot in their bright orange uniforms.

Before they serve, volunteers complete a training course that lasts a few weeks. The course is meant to build discipline, teamwork, integrity and respect, so that the trainees are ready to help others whenever they are needed.

Trained De-suups serve the country in many ways. They assist people during floods, fires and other disasters, keep order at national events and celebrations, and join efforts to protect the environment.

In November 2020 the De-suung National Service was launched to involve young people in building the nation. Under it, teams of De-suups have built water-supply schemes for villages, the first of them in Guma, Punakha. While working on these schemes, the volunteers also pick up practical skills, such as laying water pipes across steep slopes.

Which of the following is NOT mentioned in the passage as work that De-suups do?', 'The passage lists disasters, order at national events and protecting the environment; teaching in schools is not mentioned.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-english', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Teaching in schools', true, 1), ('B', 'Protecting the environment', false, 2), ('C', 'Keeping order at national events', false, 3), ('D', 'Helping people during disasters', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

De-suung, a name that means “guardians of peace”, is a national service programme that began in 2011 under the patronage of His Majesty the King. Its volunteers, known as De-suups, are easy to spot in their bright orange uniforms.

Before they serve, volunteers complete a training course that lasts a few weeks. The course is meant to build discipline, teamwork, integrity and respect, so that the trainees are ready to help others whenever they are needed.

Trained De-suups serve the country in many ways. They assist people during floods, fires and other disasters, keep order at national events and celebrations, and join efforts to protect the environment.

In November 2020 the De-suung National Service was launched to involve young people in building the nation. Under it, teams of De-suups have built water-supply schemes for villages, the first of them in Guma, Punakha. While working on these schemes, the volunteers also pick up practical skills, such as laying water pipes across steep slopes.

The word “patronage” in the first paragraph most nearly means', 'Patronage is the support, encouragement or protection given by a powerful or important person; here, by His Majesty the King.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-english', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'support and protection given by an important person', true, 1), ('B', 'a payment made to volunteers', false, 2), ('C', 'a uniform worn on special days', false, 3), ('D', 'a test taken after training', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

De-suung, a name that means “guardians of peace”, is a national service programme that began in 2011 under the patronage of His Majesty the King. Its volunteers, known as De-suups, are easy to spot in their bright orange uniforms.

Before they serve, volunteers complete a training course that lasts a few weeks. The course is meant to build discipline, teamwork, integrity and respect, so that the trainees are ready to help others whenever they are needed.

Trained De-suups serve the country in many ways. They assist people during floods, fires and other disasters, keep order at national events and celebrations, and join efforts to protect the environment.

In November 2020 the De-suung National Service was launched to involve young people in building the nation. Under it, teams of De-suups have built water-supply schemes for villages, the first of them in Guma, Punakha. While working on these schemes, the volunteers also pick up practical skills, such as laying water pipes across steep slopes.

According to the passage, what do volunteers gain from working on the water-supply schemes?', '“The volunteers also pick up practical skills, such as laying water pipes across steep slopes.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-english', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'A place in the army', false, 1), ('B', 'Practical skills such as laying pipes across steep slopes', true, 2), ('C', 'A monthly salary from the villages', false, 3), ('D', 'Free land in Punakha', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

If I ______ free next month, I would join the volunteer training.', 'An unreal present or future condition with “would” in the result takes the past subjunctive: “If I were …”. “Had been” refers to the past and does not fit “next month”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

The poverty rates%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'were', true, 1), ('B', 'had been', false, 2), ('C', 'will be', false, 3), ('D', 'am', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The volunteers, ______ had trained for weeks, cleared the blocked road in an hour.', 'The relative pronoun is the subject of “had trained” and refers to people, so “who” is correct; “which” is for things, “whom” is an object form and “whose” shows possession.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word or phrase that will correctly complete the sentence.

I asked the children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'whom', false, 1), ('B', 'who', true, 2), ('C', 'whose', false, 3), ('D', 'which', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

My cousin has served as a volunteer ______ 2019.', 'With the present perfect, “since” is used before a point in time (2019); “for” is used before a length of time (for five years).', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word or phrase that correctly completes the sentence.

The government%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'at', false, 1), ('B', 'for', false, 2), ('C', 'ago', false, 3), ('D', 'since', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The village headman, as well as the volunteers, ______ praised for the quick rescue.', 'A phrase beginning “as well as” does not change the subject; the subject is “the village headman” (singular), and the event is past, so “was”.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'were', false, 1), ('B', 'was', true, 2), ('C', 'are', false, 3), ('D', 'have been', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

The families who lost their homes were provided ______ blankets and food.', 'The verb “provide” in the passive takes “with” before the things given: “They were provided with blankets.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'grammar'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'at', false, 1), ('B', 'by', false, 2), ('C', 'with', true, 3), ('D', 'of', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following makes a correct distinction between “aid” and “aide”?', 'The flood victims received aid; the minister''s aide arranged the meeting.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following makes a correct distinction between “adverse” and “averse”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Both mean a meeting of officials.', false, 1), ('B', 'Aid is help or support given to people in need; an aide is a person who assists someone in an important job.', true, 2), ('C', 'An aide is food sent after a flood; aid is a minister''s helper.', false, 3), ('D', 'Both mean a kind of medicine.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following usages of the word “deploy” is correct?', 'To deploy is to send people or equipment to a place so that they can do a particular job.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following usages of the word “tortuous” is correct?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'He was very deploy after the long walk.', false, 1), ('B', 'She deployed a cup of tea after lunch.', false, 2), ('C', 'The deploy of the river was slow.', false, 3), ('D', 'After the landslide, hundreds of volunteers were deployed to clear the highway.', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What does “solidarity” mean?', 'Solidarity is the feeling of unity and mutual support within a group. (Being alone is solitude, a different word.)', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What does “equestrian” mean?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Living alone without friends', false, 1), ('B', 'Unity and support among people who share an aim', true, 2), ('C', 'A hard, solid rock', false, 3), ('D', 'A written promise to pay', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase that correctly completes the sentence.

Within hours of the flood, thousands of volunteers had been ______ to help the victims.', 'To mobilise people is to bring them together and organise them for a task; demolish means pull down, abolish means end officially, polish means make shiny.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Choose the word that will correctly complete the sentence.

Cultivation is%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'demolished', false, 1), ('B', 'mobilised', true, 2), ('C', 'abolished', false, 3), ('D', 'polished', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose one word for: “the ability to understand and share the feelings of another person”.', 'Empathy is understanding and sharing another''s feelings; apathy is lack of interest, antipathy is strong dislike, telepathy is supposed mind-to-mind communication.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'vocabulary'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Apathy', false, 1), ('B', 'Empathy', true, 2), ('C', 'Antipathy', false, 3), ('D', 'Telepathy', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The volunteers remained STEADFAST in their duty throughout the long night.', 'Steadfast means firm and not changing in one''s loyalty or purpose.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'doubtful', false, 1), ('B', 'firm and unwavering', true, 2), ('C', 'noisy', false, 3), ('D', 'tired and careless', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Kind words from the volunteers brought SOLACE to the families who had lost their homes.', 'Solace is comfort in a time of sadness or distress.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'comfort', true, 1), ('B', 'money', false, 2), ('C', 'blame', false, 3), ('D', 'fear', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Twenty more trainees were sent to BOLSTER the team at the landslide site.', 'To bolster is to support or strengthen.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'strengthen', true, 1), ('B', 'replace', false, 2), ('C', 'lead', false, 3), ('D', 'inspect', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

Weeks of training together built a strong CAMARADERIE among the trainees.', 'Camaraderie is the friendship and mutual trust of people who spend time or work together.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'rivalry', false, 1), ('B', 'boredom', false, 2), ('C', 'friendship and trust', true, 3), ('D', 'tiredness', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Choose the word or phrase closest in meaning to the word in capitals.

The INDEFATIGABLE nurse cared for patients for twenty hours without a break.', 'Indefatigable means never tiring; persistent.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'synonyms'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Choose the word closest in meaning to the word in capitals.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'untrained', false, 1), ('B', 'impatient', false, 2), ('C', 'sleepy', false, 3), ('D', 'tireless', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “orderly”?', 'Orderly means arranged neatly or behaving in a calm, organised way; chaotic means in complete confusion.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'organised', false, 1), ('B', 'chaotic', true, 2), ('C', 'neat', false, 3), ('D', 'tidy', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “conscientious”?', 'Conscientious means careful to do one''s work well; negligent means failing to take proper care.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'diligent', false, 1), ('B', 'careful', false, 2), ('C', 'negligent', true, 3), ('D', 'thorough', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “dauntless”?', 'Dauntless means fearless and determined; fearful means afraid.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'brave', false, 1), ('B', 'bold', false, 2), ('C', 'fearful', true, 3), ('D', 'intrepid', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “perpetual”?', 'Perpetual means lasting for ever or for a very long time; temporary means lasting only for a short time.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'constant', false, 1), ('B', 'endless', false, 2), ('C', 'temporary', true, 3), ('D', 'eternal', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which of the following words has the opposite meaning of “assemble”?', 'To assemble is to come together; to disperse is to scatter in different directions.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which of the following words has the opposite meaning of “presumptuous”?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'gather', false, 1), ('B', 'convene', false, 2), ('C', 'collect', false, 3), ('D', 'disperse', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Five De-suups stand in a line. Choki is at the left end and Lhaden is at the right end. Dawa stands immediately to the right of Choki, and Yeshey stands between Dawa and Rinchen. Who stands in the middle?', 'From the left: Choki, Dawa, then Yeshey and Rinchen in places 3 and 4, then Lhaden. Yeshey is between Dawa and Rinchen, so Yeshey is 3rd: Choki, Dawa, Yeshey, Rinchen, Lhaden. The middle is Yeshey.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Karma is heavier than Sonam%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Yeshey', true, 1), ('B', 'Dawa', false, 2), ('C', 'Choki', false, 3), ('D', 'Rinchen', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'In a quiz, Phurba scored more than Kezang but less than Tandin. Sangay scored less than Kezang. Who scored the second highest?', 'Highest to lowest: Tandin, Phurba, Kezang, Sangay. The second highest is Phurba.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ordering-and-ranking'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'In a horse race%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Phurba', true, 1), ('B', 'Tandin', false, 2), ('C', 'Sangay', false, 3), ('D', 'Kezang', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is 12.5% of 720?', '12.5% = 1/8, and 720 ÷ 8 = 90.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like '3 is 80\% of what number?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '90', true, 1), ('B', '72', false, 2), ('C', '96', false, 3), ('D', '84', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Of the 480 trainees in a training batch, 15% are women. How many of the trainees are men?', '15% of 480 = 72 women, so 480 − 72 = 408 men (85% of 480).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'percentages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A number increases from 20 to 30%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '408', true, 1), ('B', '390', false, 2), ('C', '72', false, 3), ('D', '418', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Six volunteers can clear a blocked path in 10 hours. Working at the same rate, how long would 15 volunteers take?', 'The job needs 6 × 10 = 60 volunteer-hours; 60 ÷ 15 = 4 hours.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'rates-and-work'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '25 hours', false, 1), ('B', '5 hours', false, 2), ('C', '4 hours', true, 3), ('D', '6 hours', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which letter comes next in the series?

H  J  M  Q  ?', 'The gaps are +2, +3, +4, so the next gap is +5: Q (17) + 5 = V (22).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

a  z  b%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'W', false, 1), ('B', 'U', false, 2), ('C', 'T', false, 3), ('D', 'V', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which pair of letters comes next in the series?

ZB  XD  VF  ?', 'The first letter moves back two (Z, X, V, T) and the second moves forward two (B, D, F, H): TH.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'letter-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'What is the missing letter in this series?

b  e  h%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'TG', false, 1), ('B', 'UH', false, 2), ('C', 'TH', true, 3), ('D', 'SH', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

10, 13, 11, 14, 12, ?', 'The steps alternate +3 and −2: 10 → 13 → 11 → 14 → 12, so the next step is +3: 12 + 3 = 15.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '16', false, 1), ('B', '10', false, 2), ('C', '13', false, 3), ('D', '15', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which number comes next in the series?

4, 12, 36, 108, ?', 'Each term is three times the one before: 108 × 3 = 324.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which number comes next in the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '216', false, 1), ('B', '324', true, 2), ('C', '144', false, 3), ('D', '432', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If:
4, 5 = 11
6, 3 = 9
7, 2 = 5
then 9, 5 = ?', 'Rule: multiply the two numbers and subtract their sum. 20 − 9 = 11, 18 − 9 = 9, 14 − 9 = 5, so 45 − 14 = 31.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'number-patterns'),
    'advanced', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If:
2, 3 = 10%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '36', false, 1), ('B', '45', false, 2), ('C', '14', false, 3), ('D', '31', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Lamb is to sheep as piglet is to:', 'A lamb is a young sheep; a piglet is a young pig. (A sty is where pigs are kept.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Pig', true, 1), ('B', 'Calf', false, 2), ('C', 'Sty', false, 3), ('D', 'Farmer', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which choice makes the best comparison?

Bee is to hive as horse is to:', 'A bee lives in a hive; a horse is kept in a stable. (A kennel is for a dog, a nest for a bird; a saddle is ridden on, not lived in.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'analogies'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which choice makes the best comparison?

Fingers%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Saddle', false, 1), ('B', 'Nest', false, 2), ('C', 'Kennel', false, 3), ('D', 'Stable', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If you unscramble the letters LTEACT, you get the name of:', 'LTEACT unscrambles to CATTLE, farm animals.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'word-puzzles'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'If you unscramble the letters YKANE%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'A fruit', false, 1), ('B', 'A musical instrument', false, 2), ('C', 'Farm animals', true, 3), ('D', 'A river', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Which letter group is the odd one out: BDF, HJL, MOQ, RTW?', 'In BDF, HJL and MOQ each letter is two places after the one before (B+2=D, D+2=F); in RTW, T+3=W.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'odd-one-out'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which letter combination is the odd one out?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'RTW', true, 1), ('B', 'MOQ', false, 2), ('C', 'BDF', false, 3), ('D', 'HJL', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Statements: All De-suups are trained. Some trained people are teachers.

Conclusions:
I. Some teachers are trained.
II. Some De-suups are teachers.', 'The trained people who are teachers need not be De-suups, so II does not follow. “Some trained people are teachers” means the same as “some teachers are trained”, so I follows.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Only conclusion II follows', false, 1), ('B', 'Neither follows', false, 2), ('C', 'Both follow', false, 3), ('D', 'Only conclusion I follows', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'If tomorrow is Monday, what day was it three days before yesterday?', 'Tomorrow is Monday, so today is Sunday and yesterday was Saturday; three days before Saturday is Wednesday.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'logical-puzzles'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Pema Dorji and Kesang Choden are two children%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Thursday', false, 1), ('B', 'Friday', false, 2), ('C', 'Wednesday', true, 3), ('D', 'Tuesday', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'From 6 volunteers, a team leader and a deputy leader are to be chosen. In how many different ways can this be done?', 'The leader can be any of 6 and the deputy any of the other 5: 6 × 5 = 30. (15 would be the number of pairs if the two posts were the same.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'counting'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Five teams from Thimphu%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '30', true, 1), ('B', '15', false, 2), ('C', '12', false, 3), ('D', '36', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A farmer has 72 hens. He sells 1/4 of them and then 1/3 of the hens that are left. How many hens does he still have?', '1/4 of 72 = 18, leaving 54; 1/3 of 54 = 18, leaving 36 hens.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'fractions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Sonam and Pema were each given an apple pie%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '24', false, 1), ('B', '36', true, 2), ('C', '42', false, 3), ('D', '30', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'On a farm the numbers of cows and goats are in the ratio 4 : 7. There are 27 more goats than cows. How many cows are there?', 'The difference is 7 − 4 = 3 parts = 27, so 1 part = 9; cows = 4 × 9 = 36 (goats = 63).', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'ratio-and-proportion'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'There are 24 students in a class%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '63', false, 1), ('B', '36', true, 2), ('C', '44', false, 3), ('D', '27', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Compare Column A and Column B.

Column A: 7/9 of 54
Column B: 4/7 of 77', 'Column A: 54 ÷ 9 × 7 = 42. Column B: 77 ÷ 7 × 4 = 44. Column B is greater.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'quantitative-comparison'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Compare Column A and Column B.

Column A: 27%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The relationship cannot be determined', false, 1), ('B', 'Column B is greater', true, 2), ('C', 'Column A is greater', false, 3), ('D', 'The two quantities are equal', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A herder walks 8 km south, turns left and walks 3 km, and then turns left again and walks 8 km. Where is he now from his starting point?', 'Facing south, a left turn faces east (3 km), and another left turn faces north (8 km), which cancels the 8 km south. He is 3 km east of the start.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'directions'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which two statements are needed%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3 km west', false, 1), ('B', '8 km north', false, 2), ('C', '11 km east', false, 3), ('D', '3 km east', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A volunteer shift starts at 6:40 a.m. and lasts 7 hours 35 minutes. At what time does it end?', '6:40 + 7 hours = 1:40 p.m.; 1:40 + 35 minutes = 2:15 p.m.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'time-and-calendars'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'I am a time of the day%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2:25 p.m.', false, 1), ('B', '2:15 p.m.', true, 2), ('C', '2:05 p.m.', false, 3), ('D', '1:15 p.m.', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is the name of Bhutan''s mandatory national service for citizens who turn 18?', 'Gyalsung is the mandatory national service for citizens turning 18; De-suung is the voluntary programme, Driglam Namzha the code of etiquette and Zorig Chusum the thirteen arts and crafts. (Source: Gyalsung FAQ, gyalsung.bt.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Driglam Namzha', false, 1), ('B', 'Zorig Chusum', false, 2), ('C', 'De-suung', false, 3), ('D', 'Gyalsung', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“Chugo”, a Bhutanese dairy product, is:', 'Chugo is very hard, dried cheese made from yak or cow milk; it is chewed slowly as a snack. (The NSB census counts it as a dairy product.)', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'general-awareness'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which of the following best describes the difference between Gross Domestic Product%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Hard dried cheese, often chewed as a snack', true, 1), ('B', 'Dried yak meat', false, 2), ('C', 'Fresh butter used in tea', false, 3), ('D', 'A drink made from rice', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figures and answer the question.

Each figure is a rectangle made of squares. How many squares will Figure 5 have?', 'Figure n is n squares high and n + 1 squares wide: 1 × 2 = 2, 2 × 3 = 6, 3 × 4 = 12, 4 × 5 = 20, so Figure 5 has 5 × 6 = 30.', (select id from public.subjects where slug = 'logic-analytical-problem-solving'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'logic-analytical-problem-solving' and t.slug = 'figure-series'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2010 and stem like 'Which spiral figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b49-rects.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '25', false, 1), ('B', '36', false, 2), ('C', '30', true, 3), ('D', '28', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023) and answer the question.

How much more pork than chicken was produced in 2023?', '1,590 − 1,165 = 425 metric tonnes. Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023 (meat production in 2023).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-meat.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '525 MT', false, 1), ('B', '425 MT', true, 2), ('C', '310 MT', false, 3), ('D', '115 MT', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023) and answer the question.

What was the total meat production in 2023, counting all seven kinds shown?', '1,590 + 1,475 + 1,165 + 231 + 142 + 43 + 22 = 4,668 metric tonnes. Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023 (meat production in 2023).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-meat.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '4,568 MT', false, 1), ('B', '4,768 MT', false, 2), ('C', '4,230 MT', false, 3), ('D', '4,668 MT', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023) and answer the question.

About what percentage of the total meat production was pork?', '1,590 ÷ 4,668 × 100 ≈ 34.1%. Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023 (meat production in 2023).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-meat.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 34%', true, 1), ('B', 'About 41%', false, 2), ('C', 'About 32%', false, 3), ('D', 'About 25%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023) and answer the question.

Beef production was about how many times the production of yak meat?', '1,475 ÷ 142 ≈ 10.4, about 10 times. Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023 (meat production in 2023).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-meat.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 8 times', false, 1), ('B', 'About 12 times', false, 2), ('C', 'About 6 times', false, 3), ('D', 'About 10 times', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023) and answer the question.

Dairy production in Bhutan, 2023

| Product | Production (MT) |
|---|---|
| Milk | 43,829 |
| Cheese | 2,326 |
| Butter | 1,727 |
| Chugo | 132 |
| Total | 48,014 |

About what percentage of the total dairy production was milk?', '43,829 ÷ 48,014 × 100 ≈ 91.3%. Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 95%', false, 1), ('B', 'About 91%', true, 2), ('C', 'About 87%', false, 3), ('D', 'About 83%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023) and answer the question.

Dairy production in Bhutan, 2023

| Product | Production (MT) |
|---|---|
| Milk | 43,829 |
| Cheese | 2,326 |
| Butter | 1,727 |
| Chugo | 132 |
| Total | 48,014 |

How much more cheese than butter was produced?', '2,326 − 1,727 = 599 metric tonnes. (4,053 is the two added together.) Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '599 MT', true, 1), ('B', '4,053 MT', false, 2), ('C', '499 MT', false, 3), ('D', '699 MT', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Ministry of Agriculture and Livestock, Integrated Agriculture and Livestock Census of Bhutan 2025) and answer the question.

Selected livestock products in Bhutan

| Product | 2023 | 2024 |
|---|---|---|
| Table eggs (million) | 85.7 | 98.2 |
| Milk (MT) | 43,829 | 44,038 |
| Chicken meat (MT) | 1,165 | 1,208 |

By about what percentage did egg production rise from 2023 to 2024?', 'Rise = 98.2 − 85.7 = 12.5 million; 12.5 ÷ 85.7 × 100 ≈ 14.6%. (12.7% is 12.5 ÷ 98.2, the wrong base.) Source: Ministry of Agriculture and Livestock press release on the Integrated Agriculture and Livestock Census of Bhutan 2025 (released by NSB on 3 July 2025).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 17.1%', false, 1), ('B', 'About 12.7%', false, 2), ('C', 'About 14.6%', true, 3), ('D', 'About 12.5%', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Ministry of Agriculture and Livestock, Integrated Agriculture and Livestock Census of Bhutan 2025) and answer the question.

Selected livestock products in Bhutan

| Product | 2023 | 2024 |
|---|---|---|
| Table eggs (million) | 85.7 | 98.2 |
| Milk (MT) | 43,829 | 44,038 |
| Chicken meat (MT) | 1,165 | 1,208 |

By how many metric tonnes did milk production rise from 2023 to 2024?', '44,038 − 43,829 = 209 metric tonnes. Source: Ministry of Agriculture and Livestock press release on the Integrated Agriculture and Livestock Census of Bhutan 2025 (released by NSB on 3 July 2025).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2,090 MT', false, 1), ('B', '209 MT', true, 2), ('C', '290 MT', false, 3), ('D', '109 MT', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the table (real figures; source: Ministry of Agriculture and Livestock, Integrated Agriculture and Livestock Census of Bhutan 2025) and answer the question.

Selected livestock products in Bhutan

| Product | 2023 | 2024 |
|---|---|---|
| Table eggs (million) | 85.7 | 98.2 |
| Milk (MT) | 43,829 | 44,038 |
| Chicken meat (MT) | 1,165 | 1,208 |

Which product rose by the largest percentage from 2023 to 2024?', 'Eggs 12.5 ÷ 85.7 ≈ 14.6%; milk 209 ÷ 43,829 ≈ 0.5%; chicken 43 ÷ 1,165 ≈ 3.7%. Eggs rose the most. Source: Ministry of Agriculture and Livestock press release on the Integrated Agriculture and Livestock Census of Bhutan 2025 (released by NSB on 3 July 2025).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'tables'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Chicken meat', false, 1), ('B', 'All rose by the same percentage', false, 2), ('C', 'Table eggs', true, 3), ('D', 'Milk', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

In which week were fewer eggs collected than in the week before?', 'Week 3 (880) is lower than week 2 (910); every other week is higher than the week before.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-eggs.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Week 6', false, 1), ('B', 'Week 3', true, 2), ('C', 'Week 5', false, 3), ('D', 'Week 2', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

Between which two weeks did the number of eggs collected rise the most?', 'Rises: week 1–2 +70, week 3–4 +100, week 4–5 +70, week 5–6 +70 (week 2–3 is a fall of 30). The largest is week 3–4.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-eggs.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Week 1 and week 2', false, 1), ('B', 'Week 5 and week 6', false, 2), ('C', 'Week 3 and week 4', true, 3), ('D', 'Week 4 and week 5', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the line graph (illustrative figures) and answer the question.

By what percentage did the number of eggs collected rise from week 1 to week 6?', 'Rise = 1,120 − 840 = 280; 280 ÷ 840 × 100 ≈ 33.3%. (25% is 280 ÷ 1,120, the wrong base.)', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-eggs.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'About 28%', false, 1), ('B', 'About 25%', false, 2), ('C', 'About 40%', false, 3), ('D', 'About 33.3%', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

At what speed did the team walk during the first 2 hours?', '8 km in 2 hours = 4 km/h.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-trek.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2.8 km/h', false, 1), ('B', '8 km/h', false, 2), ('C', '3 km/h', false, 3), ('D', '4 km/h', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the distance–time graph (illustrative figures) and answer the question.

What was the team''s average speed for the whole walk, including the rest?', '14 km in 5 hours = 2.8 km/h (the 1-hour rest is part of the total time; 3.5 km/h would leave the rest out).', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'line-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-trek.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '3 km/h', false, 1), ('B', '3.5 km/h', false, 2), ('C', '4 km/h', false, 3), ('D', '2.8 km/h', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

What is the average number of saplings planted per team?', '120 + 150 + 90 + 180 + 160 = 700; 700 ÷ 5 = 140.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-trees.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '150', false, 1), ('B', '130', false, 2), ('C', '140', true, 3), ('D', '700', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the bar chart (illustrative figures) and answer the question.

How many teams planted more saplings than the average for the five teams?', 'The average is 140; teams B (150), D (180) and E (160) are above it: 3 teams.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'bar-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-trees.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '2', false, 1), ('B', '4', false, 2), ('C', '3', true, 3), ('D', '1', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

How many goats are there on the farm?', '15% of 600 = 90.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-farm.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '120', false, 1), ('B', '60', false, 2), ('C', '150', false, 3), ('D', '90', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

What angle at the centre does the “Goats” slice make?', '15% of 360° = 54°.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-farm.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '54°', true, 1), ('B', '60°', false, 2), ('C', '15°', false, 3), ('D', '45°', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the pie chart (illustrative figures) and answer the question.

How many more hens than cattle are there on the farm?', '(50% − 20%) of 600 = 30% of 600 = 180.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'pie-charts'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, '/papers/soma/b49-farm.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '180', true, 1), ('B', '120', false, 2), ('C', '30', false, 3), ('D', '300', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is the median of 12, 7, 19, 15, 10 and 22?', 'In order: 7, 10, 12, 15, 19, 22. The two middle values are 12 and 15, so the median is (12 + 15) ÷ 2 = 13.5. (14.2 is the mean.)', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '15', false, 1), ('B', '14.2', false, 2), ('C', '13.5', true, 3), ('D', '12', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'What is the range of 44, 18, 63, 29 and 51?', 'Largest − smallest = 63 − 18 = 45.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'statistics-basics'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Dechen took a quiz with five friends%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '33', false, 1), ('B', '45', true, 2), ('C', '34', false, 3), ('D', '63', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'The average age of 10 volunteers is 24 years. When their team leader joins them, the average age becomes 25 years. How old is the team leader?', '11 × 25 = 275; 10 × 24 = 240; 275 − 240 = 35 years.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'averages'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A participant in Druk Super Star%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '34', false, 1), ('B', '25', false, 2), ('C', '35', true, 3), ('D', '36', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A team walked 12 km on the first day and 17 km on the second day. Their average for the three days was 14 km a day. How far did they walk on the third day?', '3 × 14 = 42 km in all; 42 − 12 − 17 = 13 km.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'averages'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'A participant in Druk Super Star%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '14 km', false, 1), ('B', '15 km', false, 2), ('C', '11 km', false, 3), ('D', '13 km', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'A researcher records, for 40 farms, the number of hens kept and the number of eggs collected in a month. Which type of graph best shows whether farms with more hens collect more eggs?', 'A scatter graph shows the relationship between two measured quantities for many items.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'choosing-graphs'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which type of graph would you use%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Pie chart', false, 1), ('B', 'Scatter graph', true, 2), ('C', 'Pictogram', false, 3), ('D', 'Distance–time graph', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Study the figure and answer the question.

The numbers around the wheel, read clockwise from the top, follow one rule. Which number replaces the question mark?', 'The differences are 2, 4, 8, so each difference doubles: 21 + 16 = 37, and then 37 + 32 = 69, which matches the last number.', (select id from public.subjects where slug = 'data-interpretation'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'data-interpretation' and t.slug = 'figure-series'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Which flag figure completes the series?%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, '/papers/soma/b49-wheel.png',
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '37', true, 1), ('B', '45', false, 2), ('C', '29', false, 3), ('D', '42', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

བཀྲ་ཤིས་བདེ་ལེགས་ཀྱི་ འཕྲིན་ཡིག
གྲོགས་པོ་ བདེ་ཆེན་ལུ།
ཁྱོད་ རྒྱུགས་ནང་ སྐུགས་ ལེགས་ཤོམ་ ཐོབ་སྟེ་ སློབ་དཔོན་གྱི་ ལཱ་ ཐོབ་ཡི་ཟེར་ གོ་ཡི། ང་ སེམས་ ལེ་ཤ་ དགའ་ཡི།
ཁྱོད་ཀྱིས་ ཉིནམ་ལྟར་ སློབ་སྦྱོང་ ལེགས་ཤོམ་ འབད་ཡི།
ཁྱོད་ ཟླཝ་གསུམ་པའི་ནང་ སློབ་གྲྭ་ཅིག་ནང་ ལཱ་ འགོ་བཙུགས་ནི་ཨིན་ཟེར་ གོ་ཡི།
ང་གིས་ ཁྱོད་ལུ་ དཔེ་དེབ་ཅིག་ བསྐུར་ཡི།
ཁྱོད་ཀྱི་ ལཱ་ནང་ གྲུབ་འབྲས་ ལེགས་ཤོམ་ ཐོབ་པའི་ སྨོན་ལམ་ བཏབ་ཡི།
ཁྱོད་ཀྱི་ གྲོགས་པོ་ ཀརྨ།

འཕྲིན་ཡིག་འདི་ ག་གིས་ བྲིས་ཡི་ག?

(Who wrote this message?)', 'It is signed “your friend Karma” (ཁྱོད་ཀྱི་ གྲོགས་པོ་ ཀརྨ); Dechen is the friend who receives it. (Message of congratulations; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-dzongkha', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བདེ་ཆེན', false, 1), ('B', 'སློབ་དཔོན', false, 2), ('C', 'ཀརྨ', true, 3), ('D', 'ཨ་ཞང', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

བཀྲ་ཤིས་བདེ་ལེགས་ཀྱི་ འཕྲིན་ཡིག
གྲོགས་པོ་ བདེ་ཆེན་ལུ།
ཁྱོད་ རྒྱུགས་ནང་ སྐུགས་ ལེགས་ཤོམ་ ཐོབ་སྟེ་ སློབ་དཔོན་གྱི་ ལཱ་ ཐོབ་ཡི་ཟེར་ གོ་ཡི། ང་ སེམས་ ལེ་ཤ་ དགའ་ཡི།
ཁྱོད་ཀྱིས་ ཉིནམ་ལྟར་ སློབ་སྦྱོང་ ལེགས་ཤོམ་ འབད་ཡི།
ཁྱོད་ ཟླཝ་གསུམ་པའི་ནང་ སློབ་གྲྭ་ཅིག་ནང་ ལཱ་ འགོ་བཙུགས་ནི་ཨིན་ཟེར་ གོ་ཡི།
ང་གིས་ ཁྱོད་ལུ་ དཔེ་དེབ་ཅིག་ བསྐུར་ཡི།
ཁྱོད་ཀྱི་ ལཱ་ནང་ གྲུབ་འབྲས་ ལེགས་ཤོམ་ ཐོབ་པའི་ སྨོན་ལམ་ བཏབ་ཡི།
ཁྱོད་ཀྱི་ གྲོགས་པོ་ ཀརྨ།

བདེ་ཆེན་གྱིས་ ལཱ་ ག་ཅི་ ཐོབ་ཡི་ག?

(What job did Dechen get?)', 'A teacher''s job (སློབ་དཔོན་གྱི་ ལཱ; སློབ་དཔོན ''teacher'', DDC Dictionary p. 1037). (Message of congratulations; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-dzongkha', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སློབ་དཔོན', true, 1), ('B', 'ཚོང་པ', false, 2), ('C', 'ཞིང་པ', false, 3), ('D', 'སྨན་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

བཀྲ་ཤིས་བདེ་ལེགས་ཀྱི་ འཕྲིན་ཡིག
གྲོགས་པོ་ བདེ་ཆེན་ལུ།
ཁྱོད་ རྒྱུགས་ནང་ སྐུགས་ ལེགས་ཤོམ་ ཐོབ་སྟེ་ སློབ་དཔོན་གྱི་ ལཱ་ ཐོབ་ཡི་ཟེར་ གོ་ཡི། ང་ སེམས་ ལེ་ཤ་ དགའ་ཡི།
ཁྱོད་ཀྱིས་ ཉིནམ་ལྟར་ སློབ་སྦྱོང་ ལེགས་ཤོམ་ འབད་ཡི།
ཁྱོད་ ཟླཝ་གསུམ་པའི་ནང་ སློབ་གྲྭ་ཅིག་ནང་ ལཱ་ འགོ་བཙུགས་ནི་ཨིན་ཟེར་ གོ་ཡི།
ང་གིས་ ཁྱོད་ལུ་ དཔེ་དེབ་ཅིག་ བསྐུར་ཡི།
ཁྱོད་ཀྱི་ ལཱ་ནང་ གྲུབ་འབྲས་ ལེགས་ཤོམ་ ཐོབ་པའི་ སྨོན་ལམ་ བཏབ་ཡི།
ཁྱོད་ཀྱི་ གྲོགས་པོ་ ཀརྨ།

བདེ་ཆེན་གྱིས་ ཟླཝ་ ག་ཅི་ནང་ ལཱ་ འགོ་བཙུགས་ནི་ཨིན་ན?

(In which month will Dechen begin work?)', 'In the third month (ཟླཝ་གསུམ་པ). (Message of congratulations; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-dzongkha', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཟླཝ་དང་པ', false, 1), ('B', 'ཟླཝ་བཞི་པ', false, 2), ('C', 'ཟླཝ་གཉིས་པ', false, 3), ('D', 'ཟླཝ་གསུམ་པ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

བཀྲ་ཤིས་བདེ་ལེགས་ཀྱི་ འཕྲིན་ཡིག
གྲོགས་པོ་ བདེ་ཆེན་ལུ།
ཁྱོད་ རྒྱུགས་ནང་ སྐུགས་ ལེགས་ཤོམ་ ཐོབ་སྟེ་ སློབ་དཔོན་གྱི་ ལཱ་ ཐོབ་ཡི་ཟེར་ གོ་ཡི། ང་ སེམས་ ལེ་ཤ་ དགའ་ཡི།
ཁྱོད་ཀྱིས་ ཉིནམ་ལྟར་ སློབ་སྦྱོང་ ལེགས་ཤོམ་ འབད་ཡི།
ཁྱོད་ ཟླཝ་གསུམ་པའི་ནང་ སློབ་གྲྭ་ཅིག་ནང་ ལཱ་ འགོ་བཙུགས་ནི་ཨིན་ཟེར་ གོ་ཡི།
ང་གིས་ ཁྱོད་ལུ་ དཔེ་དེབ་ཅིག་ བསྐུར་ཡི།
ཁྱོད་ཀྱི་ ལཱ་ནང་ གྲུབ་འབྲས་ ལེགས་ཤོམ་ ཐོབ་པའི་ སྨོན་ལམ་ བཏབ་ཡི།
ཁྱོད་ཀྱི་ གྲོགས་པོ་ ཀརྨ།

འཕྲིན་ཡིག་ནང་ལྟར་ བདེ་ཆེན་ལུ་ ག་ཅི་ བསྐུར་ཡི་ག?

(According to the message, what was sent to Dechen?)', 'Karma sent a book (ང་གིས་ ཁྱོད་ལུ་ དཔེ་དེབ་ཅིག་ བསྐུར་ཡི). (Message of congratulations; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-dzongkha', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དངུལ', false, 1), ('B', 'དཔེ་དེབ', true, 2), ('C', 'ཁ་དར', false, 3), ('D', 'ཕོརཔ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

བཀྲ་ཤིས་བདེ་ལེགས་ཀྱི་ འཕྲིན་ཡིག
གྲོགས་པོ་ བདེ་ཆེན་ལུ།
ཁྱོད་ རྒྱུགས་ནང་ སྐུགས་ ལེགས་ཤོམ་ ཐོབ་སྟེ་ སློབ་དཔོན་གྱི་ ལཱ་ ཐོབ་ཡི་ཟེར་ གོ་ཡི། ང་ སེམས་ ལེ་ཤ་ དགའ་ཡི།
ཁྱོད་ཀྱིས་ ཉིནམ་ལྟར་ སློབ་སྦྱོང་ ལེགས་ཤོམ་ འབད་ཡི།
ཁྱོད་ ཟླཝ་གསུམ་པའི་ནང་ སློབ་གྲྭ་ཅིག་ནང་ ལཱ་ འགོ་བཙུགས་ནི་ཨིན་ཟེར་ གོ་ཡི།
ང་གིས་ ཁྱོད་ལུ་ དཔེ་དེབ་ཅིག་ བསྐུར་ཡི།
ཁྱོད་ཀྱི་ ལཱ་ནང་ གྲུབ་འབྲས་ ལེགས་ཤོམ་ ཐོབ་པའི་ སྨོན་ལམ་ བཏབ་ཡི།
ཁྱོད་ཀྱི་ གྲོགས་པོ་ ཀརྨ།

འཕྲིན་ཡིག་འདི་ ག་ཅི་གི་དོན་ལུ་ བྲིས་ཡི་ག?

(Why was this message written?)', 'Main idea: to congratulate Dechen (ལེགས་སོ ''congratulation'', DDC Dictionary p. 965) on her exam result and new job. (Message of congratulations; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b49-dzongkha', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སློབ་གྲྭ་ལུ་ ལཱ་ ཞུ་ནི', false, 1), ('B', 'བདེ་ཆེན་ལུ་ ལེགས་སོ་ ཞུ་ནི', true, 2), ('C', 'བདེ་ཆེན་ལུ་ དངུལ་ ཞུ་ནི', false, 3), ('D', 'དཔེ་དེབ་ ཉོ་ནི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཚ་རིམས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཚ་རིམས”?)', '“ཚ་རིམས” (influenza, flu, cold) and “རིམས་ཚད” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 751 and 923 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྲོམ', false, 1), ('B', 'ཡིག་ཚང', false, 2), ('C', 'རིམས་ཚད', true, 3), ('D', 'ཁ་དར', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ཟླ་ཐོ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཟླ་ཐོ”?)', '“ཟླ་ཐོ” (calendar, almanac) and “ལོ་ཐོ” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. 844 and 967 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕོརཔ', false, 1), ('B', 'སྐུགས', false, 2), ('C', 'ལོ་ཐོ', true, 3), ('D', 'ཞིང་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“ངོ་རྟགས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ངོ་རྟགས”?)', '“ངོ་རྟགས” (identification mark, insignia) and “མིང་རྟགས” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 207 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕོརཔ', false, 1), ('B', 'ཁྲོམ', false, 2), ('C', 'མིང་རྟགས', true, 3), ('D', 'སྨན་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“མནོ་བསམ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “མནོ་བསམ”?)', '“མནོ་བསམ” (thought, intention) and “ཀུན་སློང” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 512 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཞིང་པ', false, 1), ('B', 'ཀུན་སློང', true, 2), ('C', 'ཡིག་ཚང', false, 3), ('D', 'ཁ་དར', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དགྱེས་པ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “དགྱེས་པ”?)', '“དགྱེས་པ” (gratification, being pleased (honorific)) and “མཉེས” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. 145 (marked SYN).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'synonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཉེས', true, 1), ('B', 'ཉོ', false, 2), ('C', 'བསྐུར', false, 3), ('D', 'ལེན', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ང་ སེམས་ སྐྱོ་སི་སི་ མེན། ______ ཨིན།

(Fill the blank with the opposite: “I am not SAD at heart. I am ___.”)', 'The opposite of སྐྱོ་སི་སི (sad, gloomy) is དགའ་ཏོག་ཏོ (happy, cheerful). Source: DDC Dzongkha-English Dictionary, pp. 46 and 139 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལེ་ཤ', false, 1), ('B', 'སྐྱོ་སི་སི', false, 2), ('C', 'དགའ་ཏོག་ཏོ', true, 3), ('D', 'ཞིམ་ཏོག་ཏོ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ཁང་མིག་ནང་ མ་འཛུལ། ཕྱི་ཁར་ ______ དགོ།

(Fill the blank with the opposite: “Do not ENTER the room. You must ___ outside.”)', 'The opposite of འཛུལ (enter) is འཐོན (come out, go out). Source: DDC Dzongkha-English Dictionary, pp. 794 and 381 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བསྐུར', false, 1), ('B', 'འཛུལ', false, 2), ('C', 'འཐོན', true, 3), ('D', 'ཉོ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དྲི་བཟང” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “དྲི་བཟང”?)', '“དྲི་བཟང” and “དྲི་ངན” are opposites (fragrance, scent / bad smell, stench). Source: DDC Dzongkha-English Dictionary, pp. 420 and 419 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡིག་ཚང', false, 1), ('B', 'ཁ་དར', false, 2), ('C', 'སྐུགས', false, 3), ('D', 'དྲི་ངན', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“གཤིས་བཟང” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “གཤིས་བཟང”?)', '“གཤིས་བཟང” and “གཤིས་ངན” are opposites (good character, morality / bad character). Source: DDC Dzongkha-English Dictionary, p. 995 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྲོམ', false, 1), ('B', 'གཤིས་ངན', true, 2), ('C', 'དཔེ་དེབ', false, 3), ('D', 'སྨན་པ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', '“དར” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?

(Which word is the opposite of “དར”?)', '“དར” and “རྒུད” are opposites (flourish, spread / decline, loss). Source: DDC Dzongkha-English Dictionary, pp. 387 and 166 (marked OPP).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'antonyms'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལེན', false, 1), ('B', 'རྒུད', true, 2), ('C', 'བསྐུར', false, 3), ('D', 'ཉོ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱི་ ______ ལུ་ བཀའ་དྲིན་ཆེ།

(Thank you for the lama''s ___ (prayers, good wishes).)', 'For a lama the honorific of སྨོན་ལམ (prayer, wish) is ཐུགས་སྨོན. Source: DDC Dzongkha-English Dictionary, pp. 717 and 360 (བཀའ་དྲིན་ཆེ ''thank you'', p. 15).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྨོན་ལམ', false, 1), ('B', 'ཐུགས་སྨོན', true, 2), ('C', 'ཁྱིམ', false, 3), ('D', 'བཞེས་ཕོར', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱི་ ______ ཚུ་ གསེར་གྱི་ ཨིན།

(The lama''s ___ (ornaments) are of gold.)', 'For a lama the honorific of རྒྱན་ཆ (ornaments, jewellery) is སྐུ་རྒྱན. Source: DDC Dzongkha-English Dictionary, pp. 172 and 32 (གསེར ''gold'', p. 1049).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཐུགས་སྨོན', false, 1), ('B', 'རྒྱན་ཆ', false, 2), ('C', 'དགྱེས་སྟོན', false, 3), ('D', 'སྐུ་རྒྱན', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

ང་གི་ ______ ཚུ་ དངུལ་གྱི་ ཨིན།

(My ___ (ornaments) are of silver.)', 'Honorific words are not used for oneself, so the plain word རྒྱན་ཆ is correct. Source: DDC Dzongkha-English Dictionary, p. 172 (དངུལ ''silver, money'', p. 213); honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཛད་རྗེས', false, 1), ('B', 'སྐུ་རྒྱན', false, 2), ('C', 'རྒྱན་ཆ', true, 3), ('D', 'ཐུགས་སྨོན', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱི་ ______ ཚུ་ ང་ཅག་གིས་ མི་བརྗེད།

(We do not forget the lama''s ___ (achievements).)', 'For a lama the honorific of ལཱ་ཤུལ (achievement, legacy) is མཛད་རྗེས. Source: DDC Dzongkha-English Dictionary, p. 942.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལཱ་ཤུལ', false, 1), ('B', 'སྨོན་ལམ', false, 2), ('C', 'ཁྱིམ', false, 3), ('D', 'མཛད་རྗེས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།

བླམ་གྱི་ ______ ཆེན་པོ་ཨིན།

(The lama''s ___ (wisdom) is great.)', 'For a lama the honorific of ཤེས་རབ (wisdom, knowledge) is མཁྱེན་རབ. Source: DDC Dzongkha-English Dictionary, p. 991 (ཆེན་པོ ''great'', p. 257).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'word-usage'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཤེས་རབ', false, 1), ('B', 'བཞེས་ཕོར', false, 2), ('C', 'ཕོརཔ', false, 3), ('D', 'མཁྱེན་རབ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

རྒྱུགས་______་ གྲུབ་འབྲས་ ལེགས་ཤོམ་ཨིན།

(Choose the correct genitive particle: “The result of the exam is good.”)', 'The genitive particle is written ཀྱི after ད, བ and ས. “རྒྱུགས” ends in ས, so: རྒྱུགས་ཀྱི་ (The Grammar of Dzongkha, ch. 4, p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འི', false, 1), ('B', 'གི', false, 2), ('C', 'ཀྱི', true, 3), ('D', 'གྱི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཨ་ཞང་ཚེ་རིང་______་ ཡི་གུ་ བྲིས་ཡི།

(Choose the correct ergative particle: “Uncle Tshering wrote a letter.”)', 'The ergative particle follows the genitive rule: གིས after ག and ང. “ཚེ་རིང” ends in ང, so: ཚེ་རིང་གིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡིས', false, 1), ('B', 'གྱིས', false, 2), ('C', 'ཀྱིས', false, 3), ('D', 'གིས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

སློབ་ཕྲུག་ཚུ་གི་ནང་ ཁྱོད་ཀྱིས་ སྐུགས་ མཐོ་______ ཐོབ་ཡི།

(Choose the correct word: “Among the students, you got the HIGHEST marks.”)', 'The superlative ‘most, -est’ is formed with ཤོས, e.g. གོང་མཐོ་ཤོས་ ‘most expensive’ (The Grammar of Dzongkha, ch. 4 §5, p. 126). The other choices do not make a superlative: དང is ‘and, with’ (DDC Dictionary, p. 426), ལུ is the dative ‘to, at’ and གིས the ergative particle. མཐོ་ཤོས is also a dictionary entry (DDC Dictionary, p. 377).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'advanced', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཤོས', true, 1), ('B', 'གིས', false, 2), ('C', 'དང', false, 3), ('D', 'ལུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “letter, written message” is correct?)', 'Letter, written message is spelt འཕྲིན་ཡིག. Source: DDC Dzongkha-English Dictionary, p. 592.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འཕིན་ཡིག', false, 1), ('B', 'འཕྲིན་ཡིག', true, 2), ('C', 'འཕྲིན་ཡི', false, 3), ('D', 'འཕྲིན་ཡེག', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?

(Which spelling of the word for “score, mark” is correct?)', 'Score, mark is spelt སྐུགས. Source: DDC Dzongkha-English Dictionary, p. 35.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'grammar-and-spelling'),
    'foundation', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-49"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐུགས', true, 1), ('B', 'ཀུགས', false, 2), ('C', 'སྐུག', false, 3), ('D', 'བསྐུགས', false, 4)) as v(label, body, ok, pos);

commit;
