-- Claude-written PE practice questions, loaded as drafts (awaiting review) for /admin/ai/review.

begin;

insert into public.topics (subject_id, slug, name) select id, 'comprehension', 'Comprehension' from public.subjects where slug = 'dzongkha-communication' on conflict (subject_id, slug) do nothing;

insert into public.topics (subject_id, slug, name) select id, 'comprehension', 'Comprehension' from public.subjects where slug = 'english-communication' on conflict (subject_id, slug) do nothing;

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Royal Manas National Park, in south-central Bhutan, is the country’s oldest protected area. It was first set aside as a wildlife sanctuary in 1966 and was declared a national park in 1993. Covering about 1,057 square kilometres, it stretches across parts of Sarpang, Zhemgang and Pemagatshel.

Along its southern edge, the park meets Manas National Park in the Indian state of Assam, which has been a UNESCO World Heritage Site since 1985. Because the two parks are joined, animals such as elephants can wander across the border, and together the parks form one large home for wildlife.

The park’s warm lowland forests and grasslands shelter Bengal tigers, Asian elephants and the gaur, a huge wild ox. It is also home to the golden langur, a rare monkey with creamy-gold fur that is found only in parts of Bhutan and the neighbouring Indian state of Assam. Keeping such a rich area safe depends on rangers, nearby villagers and visitors all caring for it.

In which year was Royal Manas declared a national park?', '“It was first set aside as a wildlife sanctuary in 1966 and was declared a national park in 1993.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-1', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1966', false, 1), ('B', '1985', false, 2), ('C', '1993', true, 3), ('D', '1957', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Royal Manas National Park, in south-central Bhutan, is the country’s oldest protected area. It was first set aside as a wildlife sanctuary in 1966 and was declared a national park in 1993. Covering about 1,057 square kilometres, it stretches across parts of Sarpang, Zhemgang and Pemagatshel.

Along its southern edge, the park meets Manas National Park in the Indian state of Assam, which has been a UNESCO World Heritage Site since 1985. Because the two parks are joined, animals such as elephants can wander across the border, and together the parks form one large home for wildlife.

The park’s warm lowland forests and grasslands shelter Bengal tigers, Asian elephants and the gaur, a huge wild ox. It is also home to the golden langur, a rare monkey with creamy-gold fur that is found only in parts of Bhutan and the neighbouring Indian state of Assam. Keeping such a rich area safe depends on rangers, nearby villagers and visitors all caring for it.

Which protected area does Royal Manas meet along its southern edge?', '“Along its southern edge, the park meets Manas National Park in the Indian state of Assam.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-1', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Jigme Dorji National Park', false, 1), ('B', 'Manas National Park in Assam, India', true, 2), ('C', 'The Royal Botanical Park at Lamperi', false, 3), ('D', 'Kaziranga National Park', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Royal Manas National Park, in south-central Bhutan, is the country’s oldest protected area. It was first set aside as a wildlife sanctuary in 1966 and was declared a national park in 1993. Covering about 1,057 square kilometres, it stretches across parts of Sarpang, Zhemgang and Pemagatshel.

Along its southern edge, the park meets Manas National Park in the Indian state of Assam, which has been a UNESCO World Heritage Site since 1985. Because the two parks are joined, animals such as elephants can wander across the border, and together the parks form one large home for wildlife.

The park’s warm lowland forests and grasslands shelter Bengal tigers, Asian elephants and the gaur, a huge wild ox. It is also home to the golden langur, a rare monkey with creamy-gold fur that is found only in parts of Bhutan and the neighbouring Indian state of Assam. Keeping such a rich area safe depends on rangers, nearby villagers and visitors all caring for it.

According to the passage, why can elephants wander across the border?', '“Because the two parks are joined, animals such as elephants can wander across the border.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-1', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Because rangers lead them across', false, 1), ('B', 'Because the two parks are joined', true, 2), ('C', 'Because there is no food in Bhutan', false, 3), ('D', 'Because the border is a river they can swim', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Royal Manas National Park, in south-central Bhutan, is the country’s oldest protected area. It was first set aside as a wildlife sanctuary in 1966 and was declared a national park in 1993. Covering about 1,057 square kilometres, it stretches across parts of Sarpang, Zhemgang and Pemagatshel.

Along its southern edge, the park meets Manas National Park in the Indian state of Assam, which has been a UNESCO World Heritage Site since 1985. Because the two parks are joined, animals such as elephants can wander across the border, and together the parks form one large home for wildlife.

The park’s warm lowland forests and grasslands shelter Bengal tigers, Asian elephants and the gaur, a huge wild ox. It is also home to the golden langur, a rare monkey with creamy-gold fur that is found only in parts of Bhutan and the neighbouring Indian state of Assam. Keeping such a rich area safe depends on rangers, nearby villagers and visitors all caring for it.

The word “shelter” in the third paragraph most nearly means', 'The forests and grasslands protect the animals and give them a place to live.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-1', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'frighten away', false, 1), ('B', 'count and record', false, 2), ('C', 'give protection and a home to', true, 3), ('D', 'hunt and catch', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Royal Manas National Park, in south-central Bhutan, is the country’s oldest protected area. It was first set aside as a wildlife sanctuary in 1966 and was declared a national park in 1993. Covering about 1,057 square kilometres, it stretches across parts of Sarpang, Zhemgang and Pemagatshel.

Along its southern edge, the park meets Manas National Park in the Indian state of Assam, which has been a UNESCO World Heritage Site since 1985. Because the two parks are joined, animals such as elephants can wander across the border, and together the parks form one large home for wildlife.

The park’s warm lowland forests and grasslands shelter Bengal tigers, Asian elephants and the gaur, a huge wild ox. It is also home to the golden langur, a rare monkey with creamy-gold fur that is found only in parts of Bhutan and the neighbouring Indian state of Assam. Keeping such a rich area safe depends on rangers, nearby villagers and visitors all caring for it.

How does the passage describe the golden langur?', '“The golden langur, a rare monkey with creamy-gold fur that is found only in parts of Bhutan and … Assam.” The gaur is the wild ox.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-1', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'A bird with golden feathers', false, 1), ('B', 'A rare monkey found only in parts of Bhutan and Assam', true, 2), ('C', 'A huge wild ox', false, 3), ('D', 'A large cat of the lowland forests', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Travellers in Bhutan soon notice cloth flags fluttering on mountain passes, ridges, bridges and rooftops. These are prayer flags, and they come in two main forms. Lungta, a name meaning “wind horse”, are small flags tied in a long string and stretched between trees or poles, sometimes right across a river. Darchog are tall, narrow flags fixed upright along a wooden pole and planted on hillsides.

Most strings of lungta use five colours, blue, white, red, green and yellow, which are linked to the elements of nature. The cloth is printed with prayers and mantras. People believe that each time the wind moves the flags, it carries the blessings to every living being, while the horse drawn on many flags stands for good fortune.

Families often put up new flags to seek success, good health or long life. Old flags are not thrown away carelessly; they are left to fade slowly in the sun and wind, which is seen as a sign that the prayers have spread far and wide.

What does the name “lungta” mean, according to the passage?', '“Lungta, a name meaning ‘wind horse’.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-2', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Wind horse', true, 1), ('B', 'Five colours', false, 2), ('C', 'Mountain pass', false, 3), ('D', 'Prayer pole', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Travellers in Bhutan soon notice cloth flags fluttering on mountain passes, ridges, bridges and rooftops. These are prayer flags, and they come in two main forms. Lungta, a name meaning “wind horse”, are small flags tied in a long string and stretched between trees or poles, sometimes right across a river. Darchog are tall, narrow flags fixed upright along a wooden pole and planted on hillsides.

Most strings of lungta use five colours, blue, white, red, green and yellow, which are linked to the elements of nature. The cloth is printed with prayers and mantras. People believe that each time the wind moves the flags, it carries the blessings to every living being, while the horse drawn on many flags stands for good fortune.

Families often put up new flags to seek success, good health or long life. Old flags are not thrown away carelessly; they are left to fade slowly in the sun and wind, which is seen as a sign that the prayers have spread far and wide.

How are darchog put up?', '“Darchog are tall, narrow flags fixed upright along a wooden pole and planted on hillsides.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-2', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Floated down a river', false, 1), ('B', 'Hung inside the family shrine', false, 2), ('C', 'Fixed upright along a tall wooden pole', true, 3), ('D', 'Tied in a long string between trees', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Travellers in Bhutan soon notice cloth flags fluttering on mountain passes, ridges, bridges and rooftops. These are prayer flags, and they come in two main forms. Lungta, a name meaning “wind horse”, are small flags tied in a long string and stretched between trees or poles, sometimes right across a river. Darchog are tall, narrow flags fixed upright along a wooden pole and planted on hillsides.

Most strings of lungta use five colours, blue, white, red, green and yellow, which are linked to the elements of nature. The cloth is printed with prayers and mantras. People believe that each time the wind moves the flags, it carries the blessings to every living being, while the horse drawn on many flags stands for good fortune.

Families often put up new flags to seek success, good health or long life. Old flags are not thrown away carelessly; they are left to fade slowly in the sun and wind, which is seen as a sign that the prayers have spread far and wide.

How many colours do most strings of lungta use?', '“Most strings of lungta use five colours, blue, white, red, green and yellow.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-2', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Five', true, 1), ('B', 'Three', false, 2), ('C', 'Seven', false, 3), ('D', 'Four', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Travellers in Bhutan soon notice cloth flags fluttering on mountain passes, ridges, bridges and rooftops. These are prayer flags, and they come in two main forms. Lungta, a name meaning “wind horse”, are small flags tied in a long string and stretched between trees or poles, sometimes right across a river. Darchog are tall, narrow flags fixed upright along a wooden pole and planted on hillsides.

Most strings of lungta use five colours, blue, white, red, green and yellow, which are linked to the elements of nature. The cloth is printed with prayers and mantras. People believe that each time the wind moves the flags, it carries the blessings to every living being, while the horse drawn on many flags stands for good fortune.

Families often put up new flags to seek success, good health or long life. Old flags are not thrown away carelessly; they are left to fade slowly in the sun and wind, which is seen as a sign that the prayers have spread far and wide.

According to the passage, what is believed to carry the blessings to every living being?', '“Each time the wind moves the flags, it carries the blessings to every living being.”', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-2', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The sun fading the cloth', false, 1), ('B', 'The wind moving the flags', true, 2), ('C', 'The families who buy the flags', false, 3), ('D', 'The river under the bridge', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'Read the passage and answer the question.

Travellers in Bhutan soon notice cloth flags fluttering on mountain passes, ridges, bridges and rooftops. These are prayer flags, and they come in two main forms. Lungta, a name meaning “wind horse”, are small flags tied in a long string and stretched between trees or poles, sometimes right across a river. Darchog are tall, narrow flags fixed upright along a wooden pole and planted on hillsides.

Most strings of lungta use five colours, blue, white, red, green and yellow, which are linked to the elements of nature. The cloth is printed with prayers and mantras. People believe that each time the wind moves the flags, it carries the blessings to every living being, while the horse drawn on many flags stands for good fortune.

Families often put up new flags to seek success, good health or long life. Old flags are not thrown away carelessly; they are left to fade slowly in the sun and wind, which is seen as a sign that the prayers have spread far and wide.

The word “fluttering” in the first paragraph most nearly means', 'Flags that flutter move quickly and lightly in the wind.', (select id from public.subjects where slug = 'english-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'english-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and answer the question.%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-english-2', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'burning slowly', false, 1), ('B', 'tearing into pieces', false, 2), ('C', 'waving quickly and lightly', true, 3), ('D', 'lying flat and still', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཉིན་ཐོ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the diary entry and answer the question.)

ཉིན་ཐོ།
ད་རིས་ ང་ ཨ་པ་དང་ ནུམོ་དང་གཅིག་ཁར་ སྤ་གྲོ་ཚེས་བཅུ་ བལྟ་བར་ འགྱོ་ཡི། ང་ གོ་ གྱོན་ཏེ་ འགྱོ་ཡི། སྔ་དྲོ་ ང་བཅས་ཀྱིས་ ཞྭ་ནག་འཆམ་ བལྟ་ཡི། ཤུལ་ལས་ ཨ་ཙ་ར་ཚུ་གིས་ དགོད་བྲ་ འབད་ཡི། ཕྱི་རུ་ ང་བཅས་ཀྱིས་ ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ ལྟོ་ ཟ་ཡི། ད་རིས་ ང་ ལེགས་ཤོམ་སྦེ་ དགའ་ཡི།

ཉིན་ཐོ་བཀོད་མི་ ཚེས་བཅུ་ ག་ཏེ་ བལྟ་བར་ འགྱོ་ཡི་ག?

(Where did the diarist go to watch the tshechu?)', 'To Paro (སྤ་གྲོ་ཚེས་བཅུ). ཉིན་ཐོ་བཀོད་མི = diarist (DDC Dzongkha-English Dictionary, p. 289); ཚེས་བཅུ (p. 767); the same phrase ང་བཅས་སྤ་གྲོ་ཚེས་བཅུ་འགྱོཝ་ཨིན། is in The Grammar of Dzongkha, ch. 5, p. 199.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-1', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དབང་འདུས', false, 1), ('B', 'སྤ་གྲོ', true, 2), ('C', 'ཐིམ་ཕུ', false, 3), ('D', 'སྤུ་ན་ཁ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཉིན་ཐོ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the diary entry and answer the question.)

ཉིན་ཐོ།
ད་རིས་ ང་ ཨ་པ་དང་ ནུམོ་དང་གཅིག་ཁར་ སྤ་གྲོ་ཚེས་བཅུ་ བལྟ་བར་ འགྱོ་ཡི། ང་ གོ་ གྱོན་ཏེ་ འགྱོ་ཡི། སྔ་དྲོ་ ང་བཅས་ཀྱིས་ ཞྭ་ནག་འཆམ་ བལྟ་ཡི། ཤུལ་ལས་ ཨ་ཙ་ར་ཚུ་གིས་ དགོད་བྲ་ འབད་ཡི། ཕྱི་རུ་ ང་བཅས་ཀྱིས་ ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ ལྟོ་ ཟ་ཡི། ད་རིས་ ང་ ལེགས་ཤོམ་སྦེ་ དགའ་ཡི།

ཉིན་ཐོ་བཀོད་མི་ ཚེས་བཅུ་ལུ་ ག་ཚུ་དང་གཅིག་ཁར་ འགྱོ་ཡི་ག?

(With whom did the diarist go to the tshechu?)', 'With father and younger sister (ཨ་པ་དང་ ནུམོ་དང་གཅིག་ཁར). ཨ་པ = father (DDC Dzongkha-English Dictionary, p. 1082); ནུམོ = younger sister (p. 490).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-1', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སློབ་དཔོན་དང་ ཆ་རོགས', false, 1), ('B', 'ཨ་རྒས་དང་ ཨང་རྒས', false, 2), ('C', 'ཨ་མ་དང་ ཨ་ཞང', false, 3), ('D', 'ཨ་པ་དང་ ནུམོ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཉིན་ཐོ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the diary entry and answer the question.)

ཉིན་ཐོ།
ད་རིས་ ང་ ཨ་པ་དང་ ནུམོ་དང་གཅིག་ཁར་ སྤ་གྲོ་ཚེས་བཅུ་ བལྟ་བར་ འགྱོ་ཡི། ང་ གོ་ གྱོན་ཏེ་ འགྱོ་ཡི། སྔ་དྲོ་ ང་བཅས་ཀྱིས་ ཞྭ་ནག་འཆམ་ བལྟ་ཡི། ཤུལ་ལས་ ཨ་ཙ་ར་ཚུ་གིས་ དགོད་བྲ་ འབད་ཡི། ཕྱི་རུ་ ང་བཅས་ཀྱིས་ ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ ལྟོ་ ཟ་ཡི། ད་རིས་ ང་ ལེགས་ཤོམ་སྦེ་ དགའ་ཡི།

སྔ་དྲོ་ ཁོང་གིས་ འཆམ་ ག་ཅི་ བལྟ་ཡི་ག?

(Which dance did they watch in the morning?)', 'The black-hat dance (ཞྭ་ནག་འཆམ, DDC Dzongkha-English Dictionary, p. 817). Wrong options: མདའ་འཆམ archery dance (p. 443), སྤྱོ་འཆམ recreation (p. 550), གཅིག་འཆམ monodrama (p. 229).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-1', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གཅིག་འཆམ', false, 1), ('B', 'སྤྱོ་འཆམ', false, 2), ('C', 'ཞྭ་ནག་འཆམ', true, 3), ('D', 'མདའ་འཆམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཉིན་ཐོ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the diary entry and answer the question.)

ཉིན་ཐོ།
ད་རིས་ ང་ ཨ་པ་དང་ ནུམོ་དང་གཅིག་ཁར་ སྤ་གྲོ་ཚེས་བཅུ་ བལྟ་བར་ འགྱོ་ཡི། ང་ གོ་ གྱོན་ཏེ་ འགྱོ་ཡི། སྔ་དྲོ་ ང་བཅས་ཀྱིས་ ཞྭ་ནག་འཆམ་ བལྟ་ཡི། ཤུལ་ལས་ ཨ་ཙ་ར་ཚུ་གིས་ དགོད་བྲ་ འབད་ཡི། ཕྱི་རུ་ ང་བཅས་ཀྱིས་ ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ ལྟོ་ ཟ་ཡི། ད་རིས་ ང་ ལེགས་ཤོམ་སྦེ་ དགའ་ཡི།

ཨ་ཙ་ར་ཚུ་གིས་ ག་ཅི་ འབད་ཡི་ག?

(What did the atsaras (clowns) do?)', 'They made jokes (དགོད་བྲ = joke, fun, DDC Dzongkha-English Dictionary, p. 144). ཨ་ཙ་ར = clown, jester (p. 1083).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-1', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཉིན་ཐོ་ བཀོད་ཡི', false, 1), ('B', 'ཞྭ་ནག་འཆམ་ བལྟ་ཡི', false, 2), ('C', 'ལྟོ་ བཙོ་ཡི', false, 3), ('D', 'དགོད་བྲ་ འབད་ཡི', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཉིན་ཐོ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the diary entry and answer the question.)

ཉིན་ཐོ།
ད་རིས་ ང་ ཨ་པ་དང་ ནུམོ་དང་གཅིག་ཁར་ སྤ་གྲོ་ཚེས་བཅུ་ བལྟ་བར་ འགྱོ་ཡི། ང་ གོ་ གྱོན་ཏེ་ འགྱོ་ཡི། སྔ་དྲོ་ ང་བཅས་ཀྱིས་ ཞྭ་ནག་འཆམ་ བལྟ་ཡི། ཤུལ་ལས་ ཨ་ཙ་ར་ཚུ་གིས་ དགོད་བྲ་ འབད་ཡི། ཕྱི་རུ་ ང་བཅས་ཀྱིས་ ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ ལྟོ་ ཟ་ཡི། ད་རིས་ ང་ ལེགས་ཤོམ་སྦེ་ དགའ་ཡི།

ཕྱི་རུ་ ཉིན་ཐོ་བཀོད་མི་གིས་ ག་ཅི་ འབད་ཡི་ག?

(What did the diarist do in the evening?)', 'In the evening they ate a meal with friends. ཕྱི་རུ = evening (DDC Dzongkha-English Dictionary, p. 578); ཆ་རོགས = friend (p. 243); ལྟོ = cooked rice, meal (p. 336); ཟ་བ = eat (p. 834).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-1', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྱིམ་ལུ་ ལོག་སྟེ་ ཉལ་ཡི', false, 1), ('B', 'ཚེས་བཅུ་ལུ་ ལོག་ འགྱོ་ཡི', false, 2), ('C', 'ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ ལྟོ་ ཟ་ཡི', true, 3), ('D', 'ཨ་ཙ་ར་ཚུ་དང་གཅིག་ཁར་ འཆམ་ འཆམ་ཡི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཕྱི་རུའི་ལྟོ།
ཁ་ཙ་ ཕྱི་རུ་ ང་བཅས་ཀྱི་ ནང་ཚང་ ག་ར་གིས་ ཕྱི་རུའི་ལྟོ་ བཟོ་ཡི། ཨ་མ་གིས་ ཨེ་མ་དར་ཚི་ བཙོ་ཡི། ཨ་པ་གིས་ ཆུམ་དམརཔོ་ བཙོ་ཡི། ང་གི་ ནུམོ་གིས་ ཞིང་ཁ་ལས་ སྒོགཔ་ འབག་འོང་ཡི། ཨ་མ་གིས་ ཨེ་མ་ཚུ་ ཆུ་ནང་ བཙོ་སྟེ་ སྒོགཔ་དང་ དར་ཚི་ བཙུགས་ཡི། དེ་ལས་ ང་བཅས་ ག་ར་ ཐབ་ཚང་ནང་ སྡོད་དེ་ ལྟོ་ ཟ་ཡི། ཨ་པ་གིས་ “ཨེ་མ་དར་ཚི་ ཁ་ཚ་ དེ་ཅིག་ ཞིམ་ཏོང་ཏོ་ ཡོད།” ཟེར་ སླབ་ཡི།

ཨ་མ་གིས་ ཕྱི་རུའི་ལྟོ་ལུ་ ག་ཅི་ བཙོ་ཡི་ག?

(What did Mother cook for dinner?)', 'Mother cooked ཨེ་མ་དར་ཚི, chilli curry prepared in cheese (DDC Dzongkha-English Dictionary, p. 1091); བཙོ་བ = cook (p. 728). ཨེ་མ་བཤུར་སྐམ is steamed dried chilli (p. 1091); ཕྱུར་སྐམ is dry cheese (p. 581); Father cooked the ཆུམ་དམརཔོ.', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-2', 1)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཨེ་མ་དར་ཚི', true, 1), ('B', 'ཨེ་མ་བཤུར་སྐམ', false, 2), ('C', 'ཕྱུར་སྐམ', false, 3), ('D', 'ཆུམ་དམརཔོ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཕྱི་རུའི་ལྟོ།
ཁ་ཙ་ ཕྱི་རུ་ ང་བཅས་ཀྱི་ ནང་ཚང་ ག་ར་གིས་ ཕྱི་རུའི་ལྟོ་ བཟོ་ཡི། ཨ་མ་གིས་ ཨེ་མ་དར་ཚི་ བཙོ་ཡི། ཨ་པ་གིས་ ཆུམ་དམརཔོ་ བཙོ་ཡི། ང་གི་ ནུམོ་གིས་ ཞིང་ཁ་ལས་ སྒོགཔ་ འབག་འོང་ཡི། ཨ་མ་གིས་ ཨེ་མ་ཚུ་ ཆུ་ནང་ བཙོ་སྟེ་ སྒོགཔ་དང་ དར་ཚི་ བཙུགས་ཡི། དེ་ལས་ ང་བཅས་ ག་ར་ ཐབ་ཚང་ནང་ སྡོད་དེ་ ལྟོ་ ཟ་ཡི། ཨ་པ་གིས་ “ཨེ་མ་དར་ཚི་ ཁ་ཚ་ དེ་ཅིག་ ཞིམ་ཏོང་ཏོ་ ཡོད།” ཟེར་ སླབ་ཡི།

ཨ་པ་གིས་ ག་ཅི་ བཙོ་ཡི་ག?

(What did Father cook?)', 'Father cooked red rice (ཆུམ་དམརཔོ, DDC Dzongkha-English Dictionary, p. 255). ཨེ་མ་ཧོ་སྐམ is sliced dried chilli (p. 1091); ཕྱེ་མར is roasted flour with butter for offering (p. 582).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'foundation', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-2', 2)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཨེ་མ་དར་ཚི', false, 1), ('B', 'ཕྱེ་མར', false, 2), ('C', 'ཆུམ་དམརཔོ', true, 3), ('D', 'ཨེ་མ་ཧོ་སྐམ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཕྱི་རུའི་ལྟོ།
ཁ་ཙ་ ཕྱི་རུ་ ང་བཅས་ཀྱི་ ནང་ཚང་ ག་ར་གིས་ ཕྱི་རུའི་ལྟོ་ བཟོ་ཡི། ཨ་མ་གིས་ ཨེ་མ་དར་ཚི་ བཙོ་ཡི། ཨ་པ་གིས་ ཆུམ་དམརཔོ་ བཙོ་ཡི། ང་གི་ ནུམོ་གིས་ ཞིང་ཁ་ལས་ སྒོགཔ་ འབག་འོང་ཡི། ཨ་མ་གིས་ ཨེ་མ་ཚུ་ ཆུ་ནང་ བཙོ་སྟེ་ སྒོགཔ་དང་ དར་ཚི་ བཙུགས་ཡི། དེ་ལས་ ང་བཅས་ ག་ར་ ཐབ་ཚང་ནང་ སྡོད་དེ་ ལྟོ་ ཟ་ཡི། ཨ་པ་གིས་ “ཨེ་མ་དར་ཚི་ ཁ་ཚ་ དེ་ཅིག་ ཞིམ་ཏོང་ཏོ་ ཡོད།” ཟེར་ སླབ་ཡི།

ནུམོ་གིས་ ཞིང་ཁ་ལས་ ག་ཅི་ འབག་འོང་ཡི་ག?

(What did the younger sister bring from the field?)', 'She brought onions (སྒོགཔ = onion, DDC Dzongkha-English Dictionary, p. 188). འབག་འོང་ = bring (cf. འབག་འོང་མི bearer, p. 636); བ་ཚྭ = salt (p. 597); དར་ཚི = cheese (p. 387).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-2', 3)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དར་ཚི', false, 1), ('B', 'ཨེ་མ', false, 2), ('C', 'བ་ཚྭ', false, 3), ('D', 'སྒོགཔ', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཕྱི་རུའི་ལྟོ།
ཁ་ཙ་ ཕྱི་རུ་ ང་བཅས་ཀྱི་ ནང་ཚང་ ག་ར་གིས་ ཕྱི་རུའི་ལྟོ་ བཟོ་ཡི། ཨ་མ་གིས་ ཨེ་མ་དར་ཚི་ བཙོ་ཡི། ཨ་པ་གིས་ ཆུམ་དམརཔོ་ བཙོ་ཡི། ང་གི་ ནུམོ་གིས་ ཞིང་ཁ་ལས་ སྒོགཔ་ འབག་འོང་ཡི། ཨ་མ་གིས་ ཨེ་མ་ཚུ་ ཆུ་ནང་ བཙོ་སྟེ་ སྒོགཔ་དང་ དར་ཚི་ བཙུགས་ཡི། དེ་ལས་ ང་བཅས་ ག་ར་ ཐབ་ཚང་ནང་ སྡོད་དེ་ ལྟོ་ ཟ་ཡི། ཨ་པ་གིས་ “ཨེ་མ་དར་ཚི་ ཁ་ཚ་ དེ་ཅིག་ ཞིམ་ཏོང་ཏོ་ ཡོད།” ཟེར་ སླབ་ཡི།

ནང་ཚང་ ག་ར་གིས་ ལྟོ་ ག་ཏེ་ ཟ་ཡི་ག?

(Where did the whole family eat?)', 'They ate in the kitchen (ཐབ་ཚང = kitchen, DDC Dzongkha-English Dictionary, p. 354). ནང་ཚང = family members (p. 484); ལྷ་ཁང = temple (p. 1073).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-2', 4)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལྷ་ཁང་ནང', false, 1), ('B', 'ཐབ་ཚང་ནང', true, 2), ('C', 'ཆ་རོགས་ཀྱི་ ཁྱིམ་ནང', false, 3), ('D', 'ཞིང་ཁ་ལུ', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

ཕྱི་རུའི་ལྟོ།
ཁ་ཙ་ ཕྱི་རུ་ ང་བཅས་ཀྱི་ ནང་ཚང་ ག་ར་གིས་ ཕྱི་རུའི་ལྟོ་ བཟོ་ཡི། ཨ་མ་གིས་ ཨེ་མ་དར་ཚི་ བཙོ་ཡི། ཨ་པ་གིས་ ཆུམ་དམརཔོ་ བཙོ་ཡི། ང་གི་ ནུམོ་གིས་ ཞིང་ཁ་ལས་ སྒོགཔ་ འབག་འོང་ཡི། ཨ་མ་གིས་ ཨེ་མ་ཚུ་ ཆུ་ནང་ བཙོ་སྟེ་ སྒོགཔ་དང་ དར་ཚི་ བཙུགས་ཡི། དེ་ལས་ ང་བཅས་ ག་ར་ ཐབ་ཚང་ནང་ སྡོད་དེ་ ལྟོ་ ཟ་ཡི། ཨ་པ་གིས་ “ཨེ་མ་དར་ཚི་ ཁ་ཚ་ དེ་ཅིག་ ཞིམ་ཏོང་ཏོ་ ཡོད།” ཟེར་ སླབ་ཡི།

ཨ་པ་གིས་ ཨེ་མ་དར་ཚི་ ག་དེ་སྦེ་ ཡོད་ ཟེར་ སླབ་ཡི་ག?

(What did Father say the ema datshi was like?)', 'Father said it was spicy and very tasty. ཁ་ཚ = hot, spicy (DDC Dzongkha-English Dictionary, p. 62); ཞིམ་ཏོང་ཏོ = tasty, delicious (p. 813); ཚྭ་ཁུ་ཡོད་པ = salty (p. 777); ཁོདམ = cold, opposite of ཚ་ཏོམ (p. 750).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'comprehension'),
    'standard', 1, 90, 'ai_variation', 'awaiting_review', (select id from public.questions where origin = 'historical_official' and source_year = 2011 and stem like 'Read the passage and the question in the picture%' limit 1), 'same_objective',
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.", "batch": "pe-batch-40", "what_changed": "Tests the same point as the past-paper question with a new example."}'::jsonb, null,
    'soma-b40-dzongkha-2', 5)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚྭ་ཁུ་ ཡོདཔ', false, 1), ('B', 'ཁ་ཚ་ དེ་ཅིག་ ཞིམ་ཏོང་ཏོ', true, 2), ('C', 'ཁ་ཚ་ མེདཔ', false, 3), ('D', 'ཁོདམ', false, 4)) as v(label, body, ok, pos);

commit;
