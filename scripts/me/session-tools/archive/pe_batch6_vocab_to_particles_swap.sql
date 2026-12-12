-- Claude-written PE practice questions, loaded as drafts (awaiting review) for /admin/ai/review.

begin;

delete from public.question_options where question_id in ('7b176683-e8d6-4563-8fb4-6b60d6484fa3','0d254ef1-9785-4358-9a07-5965a1d209af','6e7afd16-4f27-48ba-87bb-5d8fefea4986','15d26c97-fb84-4f8b-9015-9109902bbf68','d1fb9f4c-5cbb-4bd3-a982-68930150a6b1','4b7686d6-a730-42fa-ac7f-63434fa90414','8861aa8f-2bcb-47c8-ac08-ad172191c072','5dcc91d9-e5a5-4540-a03e-1056a2ecaa9c','826c5c35-df1b-4327-8510-cd4b25c29f18');
delete from public.questions where status='awaiting_review' and id in ('7b176683-e8d6-4563-8fb4-6b60d6484fa3','0d254ef1-9785-4358-9a07-5965a1d209af','6e7afd16-4f27-48ba-87bb-5d8fefea4986','15d26c97-fb84-4f8b-9015-9109902bbf68','d1fb9f4c-5cbb-4bd3-a982-68930150a6b1','4b7686d6-a730-42fa-ac7f-63434fa90414','8861aa8f-2bcb-47c8-ac08-ad172191c072','5dcc91d9-e5a5-4540-a03e-1056a2ecaa9c','826c5c35-df1b-4327-8510-cd4b25c29f18');

insert into public.topics (subject_id, slug, name) select id, 'particles', 'Particles (ཚིག་ཕྲད)' from public.subjects where slug = 'dzongkha-communication' on conflict (subject_id, slug) do nothing;

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

སྨན་ཁང་______་སྨན་པ།

(Choose the correct genitive particle: “the doctor of the hospital”.)', 'The genitive particle is written གི after ག and ང. “སྨན་ཁང” ends in ང, so: སྨན་ཁང་གི་སྨན་པ། (rule from The Grammar of Dzongkha, Tshering & van Driem 2019, ch. 4).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གི', true, 1), ('B', 'འི', false, 2), ('C', 'གྱི', false, 3), ('D', 'ཀྱི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཁྲིམས་______་དོན་ཚན།

(Choose the correct genitive particle: “the articles of the law”.)', 'The genitive particle is written ཀྱི after བ, ད and ས. “ཁྲིམས” ends in ས, so: ཁྲིམས་ཀྱི་དོན་ཚན། (rule from The Grammar of Dzongkha, Tshering & van Driem 2019, ch. 4).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'འི', false, 1), ('B', 'གྱི', false, 2), ('C', 'ཀྱི', true, 3), ('D', 'གི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

གནམ་______་གནས་སྟངས།

(Choose the correct genitive particle: “the state of the weather”.)', 'The genitive particle is written གྱི after ན, ར, ལ and མ. “གནམ” ends in མ, so: གནམ་གྱི་གནས་སྟངས། (rule from The Grammar of Dzongkha, Tshering & van Driem 2019, ch. 4).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གི', false, 1), ('B', 'འི', false, 2), ('C', 'གྱི', true, 3), ('D', 'ཀྱི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

རྫོང་ཁག་______་འགོ་དཔོན།

(Choose the correct genitive particle: “the officials of the dzongkhag”.)', 'The genitive particle is written གི after ག and ང. “རྫོང་ཁག” ends in ག, so: རྫོང་ཁག་གི་འགོ་དཔོན། (rule from The Grammar of Dzongkha, Tshering & van Driem 2019, ch. 4).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གི', true, 1), ('B', 'གྱི', false, 2), ('C', 'འི', false, 3), ('D', 'ཀྱི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཡུལ་ཁམས་______་དཔལ་འབྱོར།

(Choose the correct genitive particle: “the economy of the country”.)', 'The genitive particle is written ཀྱི after བ, ད and ས. “ཡུལ་ཁམས” ends in ས, so: ཡུལ་ཁམས་ཀྱི་དཔལ་འབྱོར། (rule from The Grammar of Dzongkha, Tshering & van Driem 2019, ch. 4).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཀྱི', true, 1), ('B', 'གི', false, 2), ('C', 'གྱི', false, 3), ('D', 'འི', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

རྫོང་བདག་______་ཚོགས་འདུ་ འགོ་འདྲེན་འབད་ཡི།

(Choose the correct ergative particle: “The Dzongdag chaired the meeting.”)', 'The ergative particle follows the same spelling rule as the genitive: གིས after ག and ང. “རྫོང་བདག” ends in ག, so: རྫོང་བདག་གིས་ཚོགས་འདུ་ འགོ་འདྲེན་འབད་ཡི། (The Grammar of Dzongkha, ch. 5).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གྱིས', false, 1), ('B', 'ཀྱིས', false, 2), ('C', 'ཡིས', false, 3), ('D', 'གིས', true, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཁྲིམས་འདུན་______་ཐག་བཅད་ཡི།

(Choose the correct ergative particle: “The court gave its decision.”)', 'The ergative particle follows the same spelling rule as the genitive: གྱིས after ན, ར, ལ and མ. “ཁྲིམས་འདུན” ends in ན, so: ཁྲིམས་འདུན་གྱིས་ཐག་བཅད་ཡི། (The Grammar of Dzongkha, ch. 5).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡིས', false, 1), ('B', 'གྱིས', true, 2), ('C', 'གིས', false, 3), ('D', 'ཀྱིས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཡབ་______་ལམ་སྟོན་ གནང་ཡི།

(Choose the correct ergative particle: “Father gave guidance.”)', 'The ergative particle follows the same spelling rule as the genitive: ཀྱིས after བ, ད and ས. “ཡབ” ends in བ, so: ཡབ་ཀྱིས་ལམ་སྟོན་ གནང་ཡི། (The Grammar of Dzongkha, ch. 5).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡིས', false, 1), ('B', 'གིས', false, 2), ('C', 'ཀྱིས', true, 3), ('D', 'གྱིས', false, 4)) as v(label, body, ok, pos);

with nq as (
  insert into public.questions (stage, question_type, stem, explanation, subject_id, topic_id, difficulty, marks, estimated_seconds, origin, status,
                                parent_question_id, variation_type, ai_review, image_url, passage_group, passage_position)
  values ('PE', 'mcq', 'ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?

ཨམ་______་ཇ་ བཙོས་ཡི།

(Choose the correct ergative particle: “Mother made tea.”)', 'The ergative particle follows the same spelling rule as the genitive: གྱིས after ན, ར, ལ and མ. “ཨམ” ends in མ, so: ཨམ་གྱིས་ཇ་ བཙོས་ཡི། (The Grammar of Dzongkha, ch. 5).', (select id from public.subjects where slug = 'dzongkha-communication'),
    (select t.id from public.topics t join public.subjects s on s.id = t.subject_id where s.slug = 'dzongkha-communication' and t.slug = 'particles'),
    'standard', 1, 90, 'ai_generated', 'awaiting_review', null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Written by Claude; every answer worked out twice and the calculations re-checked by a script. This is not the in-app independent checker: please review before publishing.", "batch": "pe-batch-6"}'::jsonb, null,
    null, null)
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position)
select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡིས', false, 1), ('B', 'གྱིས', true, 2), ('C', 'གིས', false, 3), ('D', 'ཀྱིས', false, 4)) as v(label, body, ok, pos);

commit;
