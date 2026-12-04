-- ME Paper I (Technical): BCSE 2012, older years round 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'case-study', 'Case study' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-democracy', 'Topical issues: democracy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-gambling', 'Topical issues: gambling' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-regional-security', 'Topical issues: regional security' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'translation-english-to-dzongkha', 'Translation: English to Dzongkha' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL THREE questions.

Dorji is a 27-year old who is a foodservice manager at a casual dining restaurant in Thimphu. He is responsible for supervising and managing all employees in the back of the house. Employees working in the back of the house range in age from 16 years old to 55 years old. In addition, the employees come from diverse cultural and ethnic backgrounds. For many, neither Dzongkha nor English is their primary language.

Dorji is BTA and BAFRA certified and tries his best to keep up with food safety issues in the kitchen but he admits it''s not easy. Employees receive "on the job training" about food safety basics (for example, appropriate hygiene and hand washing, time/temperature, and cleaning and sanitizing). But with high turnover of employees, training is often rushed and some new employees are put right into the job without training if it is a busy day. Eventually, most employees get some kind of food safety training. The owners of the restaurant are supportive of Dorji in his food safety efforts because they know if a food safety outbreak were ever linked to their restaurant; it would likely put them out of business. Still, the owners note there are additional costs for training and making sure food is handled safely.

One day Dorji comes to work and is rather upset even before he steps into the restaurant. Things haven''t been going well at home and he was lucky to rummage through some of the dirty laundry and find a relatively clean outfit to wear for work. He admits he needs a haircut and a good hand scrubbing, especially after working on his car last evening. When he walks into the kitchen he notices several trays of uncooked meat sitting out in the kitchen area. It appears these have been sitting at room temperature for quite some time. He is frustrated and doesn''t know what to do. He feels like he is beating his head against a brick wall when it comes to getting employees to practice food safety.

Dorji has taken many efforts to get employees to be safe in how they handle food. He has huge signs posted all over the kitchen with these words: KEEP HOT FOOD HOT AND COLD FOOD COLD and WASH YOUR HANDS ALWAYS AND OFTEN. All employees are given a thermometer when they start so that they can check the temperatures of the food. Hand sinks, soap, and paper towels are available for employees so that they are encouraged to wash their hands frequently.

Question 1 (10 marks)
What are the communication challenges and barriers Dorji faces?', 'Dorji faces several communication challenges and barriers:

1. Language: many employees speak neither Dzongkha nor English as their first language, so training and the signs on the walls may be only partly understood.
2. Age and cultural differences: workers range from 16 to 55 years and come from different cultural and ethnic backgrounds. They have different habits about food and hygiene, different attitudes to authority and different ways of learning, so one message does not suit everyone.
3. High staff turnover: new people keep arriving, training is rushed, and on busy days some start work without any training. Messages never have time to sink in.
4. One-way communication: Dorji relies on posters, slogans and handing out thermometers. He does not explain why the rules matter, demonstrate them or check whether people understand and follow them, so there is no feedback.
5. Emotional and personal barriers: he comes to work upset because of problems at home and is frustrated ("beating his head against a brick wall"). In that mood he may communicate angrily or not at all.
6. Poor example: he is untidy, needs a haircut and has dirty hands after working on his car. Non-verbal communication says more than signs - staff see that the manager does not follow the rules himself.
7. Cost pressure: the owners support food safety but worry about training costs, which limits the time for proper communication.', null, '[{"point": "Language barriers: for many staff neither Dzongkha nor English is the first language, so signs and training may not be understood", "marks": 3}, {"point": "Diversity: ages 16-55 and different cultural/ ethnic backgrounds - different habits, attitudes and ways of learning", "marks": 2}, {"point": "High turnover and rushed or no training on busy days; one-way communication (signs, handing out thermometers) without checking understanding", "marks": 3}, {"point": "Dorji''s own state and example: upset, frustrated, untidy, dirty hands - poor role model; owners'' concern about costs", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2012r1-cs', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 2 (10 marks)
What solutions might Dorji consider in dealing with each of these challenges and barriers?', 'Dorji could deal with each barrier as follows:

1. Language: use pictures, symbols and colour codes (for example, red for raw meat), put up signs in the languages the staff speak, show rather than tell through demonstrations, and ask bilingual employees to help explain.
2. Age and cultural diversity: use short, practical, hands-on training that suits all ages; explain local food safety rules respectfully; involve senior staff as mentors for the young.
3. Turnover and rushed training: make a rule that no one works with food before a short basic induction; pair every new worker with an experienced ''buddy''; use simple checklists for each station; repeat training regularly.
4. One-way communication: hold a five-minute briefing at each shift, explain why rules matter (food poisoning can close the restaurant and put everyone out of a job), ask questions to check understanding, and invite feedback and suggestions.
5. Monitoring: keep temperature logs, supervise high-risk tasks like handling raw meat, and correct mistakes on the spot - for example, put the meat back in the cold store immediately and discuss what went wrong.
6. His own stress and example: leave home problems at the door, seek support if needed, come to work clean and properly dressed and wash his hands visibly - leading by example.
7. Owners: show them that the cost of training is much lower than the cost of an outbreak, so they support enough training time.', null, '[{"point": "Language: pictures/ symbols, signs in several languages, demonstrations, bilingual staff as interpreters", "marks": 3}, {"point": "Diversity and turnover: short, regular, hands-on training for all ages; no one starts without basic training; buddy/ mentor system; checklists", "marks": 3}, {"point": "Two-way communication: explain why, check understanding, feedback, daily briefings, supervision and monitoring with thermometers/ logs", "marks": 2}, {"point": "Personal: manage his own stress, be a role model in hygiene and dress; make the case to owners that training costs less than an outbreak", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2012r1-cs', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 3 (10 marks)
What are some ways Dorji might use effective communication as a motivator for employees to follow safe food handling practices?', 'Effective communication can motivate employees, not just instruct them. Dorji could:

1. Explain the ''why'': share real stories of food poisoning outbreaks and make clear that one outbreak could close the restaurant and cost everyone their job. People follow rules they understand.
2. Praise and recognise good practice: thank staff publicly when they follow the rules, name a ''food safety champion'' each month, and give small rewards or certificates after training.
3. Make it a team goal: set shared targets such as a clean inspection by BAFRA, and celebrate when the team achieves them.
4. Listen and involve: hold regular two-way discussions, ask employees what makes safe practice difficult (for example, too few fridges or too little time) and use their ideas. People support what they help create.
5. Respect diversity: speak in simple language, use interpreters or pictures, and show respect for each employee''s culture, so that everyone feels included.
6. Give constructive feedback: correct mistakes calmly and privately, explaining the right method rather than blaming.
7. Lead by example: his own clean appearance, hand washing and calm manner communicate more strongly than any poster.

Through such communication, staff feel valued and responsible, and safe food handling becomes part of the kitchen''s culture.', null, '[{"point": "Explain purpose and consequences: link safe practice to customers'' health, the restaurant''s survival and staff jobs", "marks": 3}, {"point": "Positive reinforcement: praise, recognition (e.g. ''food safety star''), rewards, certificates", "marks": 3}, {"point": "Involve and listen: two-way discussions, staff ideas, team goals, respect for every culture/ language", "marks": 2}, {"point": "Lead by example and consistent, clear, friendly messages; constructive feedback instead of blame", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2012r1-cs', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Gambling has become a serious social issue in Bhutan. Various sections of the Bhutanese Society seem to have various opinions regarding the issue. Discuss this social issue in the light of what you know and what you have heard. (10 marks)', 'Gambling in Bhutan takes many forms: card and dice games during festivals and in homes, betting on archery and khuru matches, illegal lotteries, and today online and cross-border betting.

Different views:
1. Some see small bets during festivals and sports as harmless entertainment and part of social life.
2. Others - parents, religious leaders, police and many citizens - see gambling as a growing social evil because of the harm it does.

Effects:
1. Debt and poverty: people lose savings, borrow from moneylenders and sell property.
2. Family problems: quarrels, domestic violence, neglect of children and divorce.
3. Crime: theft, fraud and embezzlement of public or company funds to pay gambling debts.
4. Loss of productivity: people miss work and lose sleep; youth drop out of school.
5. Links to alcohol and drug abuse, stress and depression.

What should be done:
1. Enforce the law against illegal gambling and online betting, including cross-border gambling.
2. Create awareness in schools, communities and the media about the risks.
3. Provide counselling for addicted gamblers and support for their families.
4. Offer young people sports, clubs and skills programmes as alternatives.
5. Involve religious and community leaders to strengthen values of contentment and hard work.

In my view, gambling should be treated as a public health and social issue, with firm law enforcement and compassion for those who are addicted.', null, '[{"point": "Forms and context: illegal lotteries, cards and dice, online/ cross-border betting, khuru and archery bets; views of different groups", "marks": 3}, {"point": "Effects: debt, family breakdown, crime, theft and embezzlement, loss of productivity, health and social harm", "marks": 4}, {"point": "Responses and suggestions: law enforcement, awareness, counselling, alternative recreation, community and religious role; own view", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-gambling'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Members of SAARC have pledged to step up a coordinated action against the common menace of terrorism, including steps to apprehend or extradite persons connected with acts of terrorism and facilitate real-time intelligence sharing. The meeting of the Interior Ministers of the South Asian Association for Regional Cooperation, held on June 27, 2010 in Islamabad, Pakistan, also resolved to step up cooperation in real time intelligence-sharing and to consider Pakistan''s proposal for creation of SAARCPOL, an institution on the lines of Interpol.
How useful would such a co-operation be with regard to Bhutan''s contributions and needs to curb terrorist activities in the region? (10 marks)', 'Such cooperation would be very useful for Bhutan.

Bhutan''s needs:
1. Bhutan is small, with limited security forces and a long, porous southern border.
2. Indian militant groups (ULFA, NDFB and KLO) once set up camps in southern Bhutan; Bhutan had to remove them by military action in December 2003 (Operation All Clear), at a cost in lives. Bombings in southern Bhutan later showed the continuing threat.
3. Cross-border crime - smuggling of arms, drugs and people - can fund terrorism.

How SAARC cooperation helps:
1. Real-time intelligence sharing lets Bhutan know of threats early.
2. Extradition and arrest agreements mean criminals cannot hide in a neighbouring country.
3. A body like SAARCPOL could train the Royal Bhutan Police, share databases and coordinate operations, as Interpol does.
4. Joint border management reduces illegal movement.

Bhutan''s contribution: Bhutan has signed SAARC conventions on terrorism, cooperates closely with India on border security, never allows its soil to be used against neighbours, and promotes peace and dialogue.

Limits: political tension between some SAARC members slows cooperation, and trust and resources are limited.

Conclusion: even with these limits, regional cooperation multiplies the strength of a small country like Bhutan and is in its national interest.', null, '[{"point": "Bhutan''s needs: small country, porous southern border, past experience of militants (ULFA/ NDFB/ KLO camps, Operation All Clear 2003), cross-border crime, drugs and arms", "marks": 4}, {"point": "Usefulness: intelligence sharing, extradition, training and capacity of RBP, coordinated border control, SAARCPOL like Interpol", "marks": 3}, {"point": "Bhutan''s contributions and limits: commitment to SAARC conventions, cooperation with India, peaceful values; limits - SAARC divisions, trust, resources; conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-regional-security'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Grand Central Terminal, Park Avenue, New York is the world''s', null, 'Grand Central Terminal has the most platforms (44) of any railway station in the world and is usually called the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'highest railway station', false, 1), ('B', 'none of the above', false, 2), ('C', 'longest railway station', false, 3), ('D', 'largest railway station', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For which of the following disciplines is Nobel Prize awarded?', null, 'Nobel Prizes are given for Physics, Chemistry, Physiology or Medicine, Literature and Peace; the Economics prize (in memory of Alfred Nobel) was added in 1968.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Physics and Chemistry', false, 2), ('C', 'Physiology or Medicine', false, 3), ('D', 'Literature, Peace and Economics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'From the following, choose the set in which names of Secretary-Generals of the UNO are arranged in correct chronological order', null, 'Trygve Lie (1946-52), Dag Hammarskjold (1953-61), U Thant (1961-71), Kurt Waldheim (1972-81).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'U Thant, Dag Hammarskjoeld, Trygve Lie, Kurt Waldheim.', false, 1), ('B', 'Trygve Lie, Dag Hammarskjoeld, U Thant, Kurt Waldheim.', true, 2), ('C', 'U Thant, Kurt Waldheim, Dag Hammarskjoeld, Trygve Lie.', false, 3), ('D', 'Trygve Lie, U Thant , Dag Hammarskjoeld, Kurt Waldheim.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 2008 Olympic Games was held in', null, 'The 2008 Summer Olympics were held in Beijing, China.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Greece', false, 1), ('B', 'Italy', false, 2), ('C', 'China', true, 3), ('D', 'France', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 1981, which Mumbai born British writer won the Booker Prize for his novel ''Midnight''s Children''?', null, 'Salman Rushdie, born in Bombay (Mumbai) in 1947, won the 1981 Booker Prize for Midnight''s Children.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Salman Rushdie', true, 1), ('B', 'Kiran Desai', false, 2), ('C', 'Arundhati Roy', false, 3), ('D', 'V.S.Naipaul', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country has recently ordered its TV channels not to use any English acronyms, (such as GDP for gross domestic product) in a bid to preserve the purity of its language?', null, 'In 2010 China''s broadcasting regulator told TV stations to stop using English abbreviations such as NBA and GDP.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'China', true, 1), ('B', 'Thailand', false, 2), ('C', 'Nepal', false, 3), ('D', 'Bhutan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The permanent SAARC Secretariat is located in', null, 'The SAARC Secretariat was set up in Kathmandu, Nepal, in 1987.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maldives', false, 1), ('B', 'Colombo', false, 2), ('C', 'New Delhi', false, 3), ('D', 'Kathmandu', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan celebrated ____________successful years of the Montreal Protocol in Thimphu recently.', null, 'The Montreal Protocol was signed in 1987, so 2012 marked 25 years (celebrated on Ozone Day, 16 September 2012).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '27', false, 1), ('B', '25', true, 2), ('C', '26', false, 3), ('D', '24', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 2018 FIFA World Cup would be held in', null, 'The 2018 FIFA World Cup was held in Russia (Qatar hosted 2022).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Qatar', false, 1), ('B', 'Russia', true, 2), ('C', 'Netherlands', false, 3), ('D', 'France', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first World Cup in cricket was held in', null, 'The first Cricket World Cup was played in England in 1975 and won by the West Indies.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1980', false, 1), ('B', '1976', false, 2), ('C', '1975', true, 3), ('D', '1983', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN theme for the 2012 International Day of Peace is', null, 'The 2012 theme (21 September) was ''Sustainable Peace for a Sustainable Future''.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sustainable Peace for a Sustainable Future.', true, 1), ('B', 'Sustainable Future', false, 2), ('C', 'Sustainable Peace', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the lowest point in Bhutan?', null, 'Drangme Chhu, at about 97 m above sea level near the Indian border, is Bhutan''s lowest point (CIA World Factbook).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kuru Chu', false, 1), ('B', 'Ammo Chu', false, 2), ('C', 'Thimphu Chu', false, 3), ('D', 'Drangme Chu', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which mountain range dominates the landscape of Bhutan?', null, 'Bhutan lies on the southern slopes of the eastern Himalayas. (Bhutan''s Black Mountains are a range within the Himalayan system, not the dominant range.)', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Black Mountains', false, 1), ('B', 'Alps', false, 2), ('C', 'Himalayas', true, 3), ('D', 'Caucasus Mountains', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The country known as the Land of Morning Calm is', null, 'Korea is called the Land of the Morning Calm (from the old name Joseon).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Korea', true, 1), ('B', 'Thailand', false, 2), ('C', 'Bhutan', false, 3), ('D', 'Singapore', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་དབྱིན་སྐད་ནང་ཡོད་པའི་ རིན་བསྡུར་གསལ་བསྒྲགས་འདི་ གོ་དོན་ཚངམ་འབད་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

MINISTRY OF WORKS & HUMAN SETTLEMENT, THIMPHU
MoWHS/Pro-Sect/06/2012-2013/189

The Administration & Finance Division, Ministry of Works & Human Settlement invites sealed quotations from interested individual vehicle owner and firm for hiring of 22 seater coaster bus service to the Department of Human Settlement w.e.f. 15th October, 2012 to 20th October, 2012 within Thimphu, Paro and Punakha.

Tender cost: Nu. 200.00
Sale of tender document: 1/10/2012
Last date of sale of tender document: 5/10/2012
Tender submission: 08/10/2012 till 11:30 am (BST)

For further details visit our website at www.mowhs.gov.bt or Contact 02-337019 during office hours.
Administration & Finance Division', 'ལཱ་གཡོག་དང་ མི་སྡོད་ཁྱིམ་གཞིས་ ལྷན་ཁག ཐིམ་ཕུ།
MoWHS/Pro-Sect/06/2012-2013/189

ལཱ་གཡོག་དང་ མི་སྡོད་ཁྱིམ་གཞིས་ ལྷན་ཁག་གི་ བདག་སྐྱོང་དང་ དངུལ་རྩིས་ སྡེ་ཚན་གྱིས་ མི་སྡོད་ཁྱིམ་གཞིས་ ལས་ཁུངས་ཀྱི་དོན་ལུ་ སྤྱི་ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལས་ ༢༠ ཚུན་ ཐིམ་ཕུ་ སྤ་རོ་ སྤུ་ན་ཁ་ ནང་ མི་ ༢༢ བཞུགས་ཚུགས་པའི་ ཀོས་ཊར་ བཱསི་ ཞབས་ཏོག་ གླ་ཁར་ ལེན་ནིའི་དོན་ལུ་ དོ་སྣང་ཡོད་མི་ སྣུམ་འཁོར་བདག་པོ་ རང་རྐྱང་དང་ ཚོང་སྡེ་ཚུ་ལས་ ཁ་བཀབ་ཡོད་པའི་ རིན་བསྡུར་ ཞུ་ཡིག་ ཞུ་དོ་ཡོད།

རིན་བསྡུར་ཡིག་ཆའི་ གོང་ཚད། དངུལ་ཀྲམ་ ༢༠༠།༠༠
རིན་བསྡུར་ཡིག་ཆ་ བཙོང་ནིའི་ ཚེས་གྲངས། ༡/༡༠/༢༠༡༢
རིན་བསྡུར་ཡིག་ཆ་ བཙོང་ནིའི་ མཇུག་གི་ ཚེས་གྲངས། ༥/༡༠/༢༠༡༢
རིན་བསྡུར་ བཙུགས་ནིའི་ ཚེས་གྲངས། ༠༨/༡༠/༢༠༡༢ ཆུ་ཚོད་ ༡༡:༣༠ (འབྲུག་གི་ ཚད་ལྡན་ དུས་ཚོད) ཚུན།

ཁ་གསལ་ཧེང་བཀལ་གྱི་དོན་ལུ་ ང་བཅས་ཀྱི་ ཡོངས་འབྲེལ་ www.mowhs.gov.bt ལུ་ བལྟ་ ཡང་ན་ ཡིག་ཚང་གི་ ཆུ་ཚོད་ནང་ ༠༢-༣༣༧༠༡༩ ལུ་ འབྲེལ་བ་ འཐབ།
བདག་སྐྱོང་དང་ དངུལ་རྩིས་ སྡེ་ཚན།', null, '[{"point": "གོ་དོན་ཚངམ་ - དོན་ཚན་ཆ་ཚང་ (ལས་སྡེ། ཀོས་ཊར་ བཱསི་ མི་ ༢༢ བཞུགས་ས་ གླ་ཁར་ལེན་ནི། ཚེས་གྲངས་ ༡༥-༢༠/༡༠/༢༠༡༢ དང་ ས་གནས་ གསུམ། རིན་བསྡུར་ཡིག་ཆའི་ གོང་ཚད་དང་ ཚེས་གྲངས། འབྲེལ་བ་འཐབ་ས།)", "marks": 8}, {"point": "མིང་ ཨང་གྲངས་ ཚེས་གྲངས་ ཀྲིག་ཀྲི། གསལ་བསྒྲགས་ཀྱི་ བཀོད་རིས།", "marks": 3}, {"point": "ཡིག་སྦྱོར་དང་ བརྡ་སྤྲོད།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'translation-english-to-dzongkha'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Typed from a scan - compare with the RCSC PDF. (Instruction line only; the English notice has a text layer.)", "The official Dzongkha name of the Ministry of Works and Human Settlement in the model answer should be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "source": {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 3.0, 3 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In Bhutan''s young democracy, new political parties are formed before almost every general election, while some older parties lose or disappear. Do you think having more political parties is good for the growth and stability of democracy in Bhutan? (10 marks)', 'In my view, more political parties are good for Bhutan''s democracy, provided they compete on ideas and follow the rules.

Benefits:
1. Choice: voters can choose among different policies and leaders instead of only two.
2. Competition of ideas: parties have to study national problems - jobs, the economy, health, education - and offer better solutions.
3. Accountability: if the ruling party fails, voters can replace it; a strong opposition and active new parties keep the government alert.
4. Participation: new parties bring new people, including young and women candidates, into politics.

Risks:
1. Division: in a small, close-knit society, party politics can split families and villages; Bhutan''s leaders have often warned against this.
2. Personality and regional loyalties may replace policies.
3. Weak parties that form only before elections may not survive or may make unrealistic promises; campaigns are costly.

What is needed: the Election Commission''s rules on finance and conduct, the two-round system (primary round and general election) that produces a clear government and opposition, informed voters who judge parties on their pledges and record, and parties that remain united as Bhutanese after the election.

Conclusion: a healthy number of serious parties strengthens democracy; the quality of parties matters more than the number.', null, '[{"point": "Clear stand", "marks": 2}, {"point": "Benefits: more choice for voters, competition of ideas and policies, accountability of government and opposition, wider participation", "marks": 4}, {"point": "Risks and conditions: division in a small society, regionalism and personal loyalties, election costs, unstable parties; need for clean campaigns, ECB rules, informed voters; conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-democracy'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'NB3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'NB3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'NB3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'NB3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'NB3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'James Watt''s most important improvement to the steam engine, patented in 1769, was', null, 'Watt added a separate condenser to Newcomen''s engine, so the cylinder stayed hot and far less fuel was wasted.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the railway locomotive', false, 1), ('B', 'the internal combustion chamber', false, 2), ('C', 'the separate condenser', true, 3), ('D', 'the steam turbine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year did Bhutan conduct its first Population and Housing Census?', null, 'The first Population and Housing Census of Bhutan (PHCB) was held in 2005; the second was in 2017.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2010', false, 1), ('B', '1995', false, 2), ('C', '2000', false, 3), ('D', '2005', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''The Circle of Karma'', the first novel in English by a Bhutanese woman, was written by', null, 'Kunzang Choden''s novel The Circle of Karma was published in 2005.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chador Wangmo', false, 1), ('B', 'Kunzang Choden', true, 2), ('C', 'Dorji Penjore', false, 3), ('D', 'Karma Ura', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'RENEW, the Bhutanese non-profit organisation that supports victims of domestic and gender-based violence, was founded in 2004 by', null, 'RENEW (Respect, Educate, Nurture and Empower Women) was founded by Her Majesty Gyalyum Sangay Choden Wangchuck in 2004.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Her Majesty Gyaltsuen Jetsun Pema Wangchuck', false, 1), ('B', 'Ashi Kesang Choden Wangchuck', false, 2), ('C', 'Her Majesty Gyalyum Sangay Choden Wangchuck', true, 3), ('D', 'Her Majesty Gyalyum Dorji Wangmo Wangchuck', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'TCP/IP, the basic communication protocols that make the internet work, were developed in the 1970s by', null, 'Vinton Cerf and Robert Kahn designed TCP/IP and are often called the ''fathers of the internet''; Tim Berners-Lee later invented the World Wide Web, which runs on the internet.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tim Berners-Lee and Robert Cailliau', false, 1), ('B', 'Vinton Cerf and Robert Kahn', true, 2), ('C', 'Bill Gates and Paul Allen', false, 3), ('D', 'Charles Babbage and Ada Lovelace', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ མཛད་སྒོ་འདི་ འབྲུག་གི་ལམ་སྲོལ་ནང་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ནིའི་དོན་ལུ་ འབད་སྲོལ་ཡོད་པའི་ མཛད་སྒོ་གལ་ཆེན་ཅིག་ཨིན། ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱི་ དུས་ལས་ཚུར་ དར་ཏེ་ཡོདཔ་ཨིན་ཟེར་ སླབ་སྲོལ་ཡོད།

མཛད་སྒོ་འདི་ རྒྱལ་པོའི་ ཁྲི་མངའ་གསོལ་དང་ རྫོང་དང་ ལྷ་ཁང་གསརཔ་ཚུ་གི་ རབ་གནས་ ལོ་གསར་ དེ་ལས་ གོ་གནས་གསརཔ་ ཐོབ་པའི་སྐབས་ཚུ་ནང་ འབད་སྲོལ་ཡོད། གཉེན་སྒྲིག་གི་ སྐབས་ལུ་ཡང་ འབད་ནི་ཡོད།

མཛད་སྒོའི་སྐབས་ མི་ཚུ་ གོ་གནས་དང་ རིམ་པ་ལྟར་ གྲལ་བཅད་དེ་ སྡོད་དགོཔ་ཨིན། དེ་ལས་ གསོལ་ཇ་དང་ འབྲས་དཀར་ ཤིང་ཏོག་ཚུ་ རིམ་པ་བཞིན་དུ་ དྲངས་ཏེ་ བཀྲ་ཤིས་ཀྱི་ སྨོན་ལམ་ཚུ་ བཏབ་ཨིན། ཟས་དྲངས་ཐངས་ཀྱི་ རིམ་པ་འདི་ཡང་ ལམ་སྲོལ་ལྟར་ ངེས་ཏེ་ཡོདཔ་ལས་ གུས་ཞབས་དང་ལྡནམ་སྦེ་ འབད་དགོ།

ད་རེས་ནངས་པ་ ན་གཞོན་ལེ་ཤ་ཅིག་གིས་ མཛད་སྒོ་འདི་གི་ དོན་དག་ ཧ་མ་གོཝ་ལས་ ལམ་སྲོལ་འདི་ ཉམས་སྲུང་འབད་ནིའི་དོན་ལུ་ ཕམ་དང་ སློབ་དཔོན་ཚུ་གིས་ ལམ་སྟོན་འབད་དགོཔ་ཨིན།

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིནམ་ལས་ དྲི་བ་ལྔའི་ལན་བྲིས། (སྐུགས་ ༤x༥=༢༠)
༡- བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ མཛད་སྒོ་འདི་ ག་ཅིའི་དོན་ལུ་ འབད་སྲོལ་ཡོདཔ་སྨོ? (༤)', 'བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ མཛད་སྒོ་འདི་ འབྲུག་གི་ལམ་སྲོལ་ནང་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ནིའི་དོན་ལུ་ འབད་སྲོལ་ཡོདཔ་ཨིན། ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱི་ དུས་ལས་ཚུར་ དར་ཡོད་པའི་ མཛད་སྒོ་གལ་ཆེན་ཅིག་ཨིན།', null, '[{"point": "རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ནིའི་དོན་ལུ།", "marks": 2}, {"point": "ལམ་སྲོལ་ནང་ མཛད་སྒོ་གལ་ཆེན་ཅིག་ / ཞབས་དྲུང་གི་དུས་ལས་ དར་ཡོདཔ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2012r1-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢- ཡིག་རྒྱུགས་ནང་ལྟར་ མཛད་སྒོ་འདི་ དུས་སྐབས་ ག་ཅི་ཚུ་ནང་ འབད་སྲོལ་ཡོདཔ་སྨོ? དུས་སྐབས་ བཞི་བྲིས། (༤)', 'རྒྱལ་པོའི་ ཁྲི་མངའ་གསོལ། རྫོང་དང་ ལྷ་ཁང་གསརཔ་ཚུ་གི་ རབ་གནས། ལོ་གསར། གོ་གནས་གསརཔ་ ཐོབ་པའི་སྐབས། གཉེན་སྒྲིག་གི་སྐབས། (ག་རུང་ བཞི)', null, '[{"point": "དུས་སྐབས་ བཞི་ (ཁྲི་མངའ་གསོལ། རྫོང་དང་ལྷ་ཁང་གི་ རབ་གནས། ལོ་གསར། གོ་གནས་གསརཔ་ཐོབ་པའི་སྐབས། གཉེན་སྒྲིག) - རེ་ལུ་ ༡", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2012r1-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣- བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ ལམ་སྲོལ་འདི་ ད་རེས་ནངས་པའི་ དུས་ཚོད་ནང་ ཉམས་སྲུང་འབད་དགོཔ་ཡོད་མེད་ཀྱི་ ཁྱོད་རའི་ཁ་ཐུག་ལས་ རྒྱབ་སྐྱོར་ ཡང་ན་ རྒྱབ་འགལ་གྱི་ བསམ་འཆར་ཐུང་ཀུ་ཅིག་བྲིས། (༤)', 'ངེ་གི་བསམ་འཆར་ལུ་ བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ ལམ་སྲོལ་འདི་ ཉམས་སྲུང་འབད་དགོཔ་ཨིན། དེ་འབདཝ་ད་ འ་ནི་འདི་ འབྲུག་གི་ ངོ་རྐྱེན་དང་ ལམ་སྲོལ་ ཁྱད་པར་ཅན་ཅིག་ཨིནམ་ལས་ ང་བཅས་ར་གི་ ངོས་འཛིན་ ཉམས་སྲུང་འབད་ཚུགས། མཛད་སྒོ་འདི་ནང་ གུས་ཞབས་དང་ གྲལ་རིམ་ཚུ་ སྦྱོང་ཚུགས་ནི་དང་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ཚུགས། ན་གཞོན་ཚུ་ལུ་ དོན་དག་ ཧ་གོ་ཚུགསཔ་སྦེ་ ཕམ་དང་ སློབ་དཔོན་ཚུ་གིས་ སློབ་སྟོན་འབད་དགོ།', null, '[{"point": "བསམ་འཆར་ གསལ་ཏོག་ཏོ།", "marks": 1}, {"point": "རྒྱུ་མཚན་ ཉུང་མཐའ་ གཉིས་ (ལམ་སྲོལ་དང་ ངོ་རྐྱེན། རྟེན་འབྲེལ། གུས་ཞབས། ན་གཞོན་ལུ་ སློབ་སྟོན།)", "marks": 2}, {"point": "ཡིག་སྡེབ་དང་ བརྡ་སྤྲོད་ ཀྲིག་ཀྲི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2012r1-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤- འོག་གི་ཚིག་གསུམ་གྱི་ གོ་དོན་བྲིས། (༤)
༡- རྟེན་འབྲེལ།  ༢- རབ་གནས།  ༣- གྲལ་བཅད།', 'རྟེན་འབྲེལ - ལཱ་ཅིག་གི་ འགོ་ལུ་ བཀྲ་ཤིས་པའི་ ལྟས་དང་ རྒྱུ་རྐྱེན་ ལེགས་ཤོམ་ འཛོམས་པ། རབ་གནས - ལྷ་ཁང་ ཡང་ན་ རྟེན་གསརཔ་ཚུ་ བྱིན་གྱིས་རློབ་པའི་ མཛད་སྒོ། གྲལ་བཅད - རིམ་པ་ལྟར་ གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ སྡོད་པ།', null, '[{"point": "རྟེན་འབྲེལ - བཀྲ་ཤིས་པའི་ ལྟས་ / རྒྱུ་རྐྱེན་ ལེགས་ཤོམ་ འཛོམས་པ། (auspicious connection/ sign)", "marks": 2}, {"point": "རབ་གནས - ལྷ་ཁང་ རྟེན་ཚུ་ བྱིན་གྱིས་རློབ་པའི་ མཛད་སྒོ། (consecration)", "marks": 1}, {"point": "གྲལ་བཅད - གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ སྡོད་པ། (sit in rows)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2012r1-dz', 4, null, null, null, null)
  returning id
)
insert into me_q select 'D4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥- འོག་གི་ཚིག་ཚུ་གི་ རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (༤)
༡- གོ་རིམ།  ༢- ཁག་ཆེ།  ༣- སྲུང་སྐྱོབ།  ༤- ཉེ་ཆར།', 'གོ་རིམ = རིམ་པ། ཁག་ཆེ = གལ་ཆེན། སྲུང་སྐྱོབ = ཉམས་སྲུང་། ཉེ་ཆར = ད་རེས་ནངས་པ།', null, '[{"point": "གོ་རིམ → རིམ་པ། ཁག་ཆེ → གལ་ཆེན། སྲུང་སྐྱོབ → ཉམས་སྲུང་། ཉེ་ཆར → ད་རེས་ནངས་པ། (ཚིག་རེ་ལུ་ ༡)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Synonyms: a Dzongkha teacher should confirm the expected words."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2012, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2012r1-dz', 5, null, null, null, null)
  returning id
)
insert into me_q select 'D5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D5';
commit;
