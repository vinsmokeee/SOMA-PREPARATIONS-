-- ME Paper II (Dzongkha category): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-and-the-un', 'Current affairs: Bhutan and the UN' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-foreign-relations', 'Current affairs: Bhutan foreign relations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-institutions', 'Current affairs: Bhutan institutions' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-books', 'Current affairs: books' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-education', 'Current affairs: education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-international-organisations', 'Current affairs: international organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-regional-organisations', 'Current affairs: regional organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-sports', 'Current affairs: sports' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world', 'Current affairs: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-disaster-management', 'Essay: disaster management' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-youth-and-health', 'Essay: youth and health' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-youth-and-society', 'Essay: youth and society' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

A recent health survey found that Bhutanese youth account for more than half of those who consume alcohol. Discuss and provide your views on how to address this problem. (25 marks)', 'Introduction: Alcohol has long been part of Bhutanese social life, but a health survey showing that young people make up more than half of all drinkers is alarming. When the young drink heavily, the cost falls on their health, their families and the future of the nation.
Causes: Alcohol is cheap and easy to find; bars are everywhere in towns, and ara is brewed in many homes. Drinking is accepted at festivals, rituals and family gatherings, so children grow up seeing it as normal. Peer pressure, the wish to look grown-up, unemployment and boredom push many young people towards bars. Some drink to escape family problems or stress about studies and jobs.
Effects: Alcohol-related liver disease is among the leading causes of death in Bhutan. Drunk driving causes road accidents, and many fights, thefts and cases of domestic violence involve alcohol. Students who drink lose interest in studies, and young workers lose their jobs, which in turn breaks families.
Solutions: First, the law must be enforced: shops and bars must not sell alcohol to anyone under the legal age, and opening hours and licences must be checked. Higher taxes can make alcohol less attractive. Parents should set an example by not drinking in front of children or offering them alcohol. Schools should teach the dangers of alcohol through counselling and life-skills lessons. The government and communities should give youth better choices: sports facilities, youth centres, skills training and jobs. Those already dependent need counselling and rehabilitation without shame. Religious leaders and well-known personalities can also speak out against harmful drinking.
Conclusion: Youth drinking is not only a personal problem but a national one. With strict enforcement, caring families, good schools and real opportunities, we can help our young people choose a healthier path.', null, '[{"point": "Introduction: the problem stated and why youth drinking is serious", "marks": 4}, {"point": "Causes: easy availability and cheap alcohol, social and cultural acceptance (ara, festivals), peer pressure, unemployment and boredom, family problems, advertising", "marks": 6}, {"point": "Effects: health (liver disease is a leading cause of death), accidents, violence and crime, school failure, family breakdown", "marks": 5}, {"point": "Solutions: enforce the legal drinking age and bar hours, taxes, family and school role, youth centres and sports, counselling and rehabilitation, community and religious leaders, role models", "marks": 7}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-youth-and-health'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

The gang culture among the youth is a growing menace which must be eliminated. Do you think that adequate measures are being taken by the concerned authorities? If not, what other measures could be adopted to address the issue? (25 marks)', 'Introduction: In our towns, groups of young people fighting, bullying and committing petty crimes have become a worrying sight. Gang culture threatens public safety and the future of the youth involved. The authorities have taken some steps, but in my view these are not yet enough.
Why youth join gangs: Many young people who have left school or cannot find jobs have too much free time. Some come from broken families and find in a gang the sense of belonging and protection they miss at home. Peer pressure, alcohol and drugs, and the glamour of gangsters in films and on the internet also play a part. Migration to towns has weakened the close watch that village communities once kept on their children.
Present measures: The police have increased patrols, arrested gang members and held awareness programmes in schools. Schools have counsellors, and youth centres and sports facilities have been opened in some towns. These are useful, but they mostly react after the problem appears and reach only a part of the youth.
Further measures: Prevention must begin at home: parents need to spend time with their children and know their friends. Schools should identify students at risk early and work with counsellors and the police. More important still, young people need purpose: skills training, apprenticeships, jobs and opportunities to start small businesses. Sports, music, arts and volunteer programmes give them positive ways to belong. Former gang members who have changed could act as mentors, and offenders should receive counselling and rehabilitation, not only punishment. Communities, religious leaders and the media can help by speaking out and setting good examples.
Conclusion: Gang culture can be eliminated only if the whole society works together. Police action must be combined with care, opportunity and guidance, so that young people find in their families and communities what they now seek in gangs.', null, '[{"point": "Introduction and a clear answer to ''are measures adequate?''", "marks": 4}, {"point": "Causes of gangs: unemployment and idleness, broken families, peer pressure and the need to belong, alcohol and drugs, influence of films and media, migration to towns", "marks": 5}, {"point": "Present measures and their limits: police patrols and arrests, school counselling, youth centres - mostly reactive, limited reach", "marks": 6}, {"point": "Further measures: family and community role, skills and jobs, sports and arts, mentoring, counselling and rehabilitation, school-police partnership, media", "marks": 7}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-youth-and-society'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

The police have warned that the hazard of fire is very high and several Bhutanese towns and villages are fire-prone. What are the preventive strategies that you would put in place to prevent such tragedies as the Wamrong and Chamkhar fires? (25 marks)', 'Introduction: Fires such as those that destroyed much of Wamrong and Chamkhar towns left many families homeless and businesses ruined in a few hours. Many of our towns and villages are at risk because houses are built of wood and close together, winters are dry and windy, and we use bukharis, butter lamps, gas and old electrical wiring. Preventing such tragedies needs action on several fronts.
Safer buildings and planning: Town plans must leave enough space between buildings and wide access roads for fire engines. New buildings should use fire-resistant materials where possible and have fire exits, and building codes should be enforced. Electrical wiring must be installed by licensed electricians and inspected regularly, since short circuits cause many fires.
Preparedness: Every town should have working fire hydrants, water storage tanks and a trained fire service with enough vehicles. Shops, hotels, offices and schools should keep fire extinguishers and smoke alarms, and staff should know how to use them. Villages far from fire stations should form trained volunteer fire groups with simple equipment, and early warning by siren or phone must reach everyone quickly.
Awareness and safe habits: Most fires start from carelessness. People should never leave bukharis, butter lamps, incense or cooking fires unattended, should check gas cylinders and switch off appliances before leaving home, and should not overload electrical sockets. Schools and offices should hold fire drills, and the media and local leaders should run campaigns especially in the dry season. Farmers should take care when burning fields to avoid forest fires that may spread to settlements.
Conclusion: Fire can destroy in minutes what took generations to build. With better planning, preparedness and above all careful habits, we can protect our towns and villages from another Wamrong or Chamkhar.', null, '[{"point": "Introduction: why towns and villages are fire-prone (wooden and closely built houses, electrical faults, bukharis, dry winters, wind)", "marks": 4}, {"point": "Building and planning: fire-resistant materials, space between buildings, fire exits, building codes, wiring standards and inspections", "marks": 6}, {"point": "Preparedness: fire hydrants and water tanks, extinguishers, trained fire brigades and volunteers, access roads for fire engines, early warning", "marks": 6}, {"point": "Awareness and behaviour: safe use of bukharis, butter lamps, LPG and electricity; drills in schools and offices; forest-fire precautions", "marks": 6}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-disaster-management'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You are a retired civil servant living in a remote village in one of the Dzongkhags. Write a letter to the Gup requesting him to help you process your proposal to form a milk cooperative/Tshogpa in order to generate cash income for the farmers in your village. Share with him your ideas on how the milk will be collected, transported and marketed. Inform him that you are willing to devote time and effort towards this venture. (20 marks)', 'Dorji Tshering (retired civil servant)
Village: Kheng Nyakhar, Zhemgang
20 November 2010

The Gup
Nangkor Gewog
Zhemgang Dzongkhag

Subject: Request for help to form a milk cooperative in our village

Dear Gup,

As you know, after retiring from the civil service I returned to our village two years ago. I have seen that almost every household keeps cows, but most of the milk is used at home or wasted, and families earn very little cash. I propose that we form a milk cooperative (tshogpa) so that our farmers can earn a regular income.

Twenty-five households have already agreed to join. Milk would be collected every morning at a collection point near the community lhakhang, where it will be measured and tested and the amount recorded for each member. A member with a pick-up truck has agreed to carry the milk in clean cans along the farm road to the dairy collection centre in town. We will sell fresh milk to the dairy and to schools, and turn the surplus into butter and cheese for the weekend market.

I humbly request you to help us register the cooperative with the concerned authorities, put our proposal to the gewog and dzongkhag livestock offices for training and equipment, and support the improvement of the farm road.

I am willing to give my time and experience to keep the records and accounts and to manage the cooperative until it can run on its own.

Thank you for your kind support.

Yours sincerely,
(Signature)
Dorji Tshering', null, '[{"point": "Formal letter layout addressed to the Gup with subject line", "marks": 4}, {"point": "Introduction of yourself and the proposal (milk cooperative/ tshogpa, members, cash income)", "marks": 4}, {"point": "Plan: collection (collection point, times, testing), transport (vehicle/ farm road, cold chain), marketing (dairy plant, town, butter and cheese)", "marks": 7}, {"point": "Request for help with registration and support; commitment of your time; at least 150 words", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You are the manager of a private cultural dance troupe in Thimphu. Write a letter to the Secretary of the Department of Culture requesting his assistance in exploring financial support for the purpose of participating in a cultural festival abroad. Be specific about the country you wish to travel to and provide details about your company. In addition, highlight your objectives and the benefits from such cultural exchange programmes for the country and for the company. (20 marks)', 'Manager
Druk Zhungdra Cultural Troupe
Post Box 123, Thimphu
18 November 2010

The Secretary
Department of Culture
Ministry of Home and Cultural Affairs
Thimphu

Subject: Request for assistance in seeking financial support to take part in a cultural festival in Japan

Dear Sir,

Druk Zhungdra Cultural Troupe is a private company registered in 2005. Our 18 dancers and musicians perform mask dances, zhungdra and boedra songs, and folk dances at hotels, festivals and official functions in Bhutan, and we have performed in India and Nepal.

We have been invited to perform at an international folk festival in Japan in April 2011. The organisers will provide accommodation, but we must pay our own air fares and other travel costs, estimated at Nu 1.2 million, which our small company cannot afford.

Our objectives are to present Bhutan''s unique culture to an international audience, to learn from performers of other countries and to build links for future exchanges. Such programmes promote Bhutan as a tourist destination, strengthen friendship between our peoples, which is especially valuable with Japan, a long-standing development partner, and support the preservation of our culture, a pillar of Gross National Happiness. For our company, the exposure will raise our standards and bring new invitations and income, allowing us to employ more young artists.

I therefore request your kind assistance in exploring financial support from the Department, other agencies or sponsors, and in providing a letter of support. I enclose our company profile, the invitation letter and a cost estimate.

Yours faithfully,
(Signature)
Karma Wangmo, Manager', null, '[{"point": "Formal letter layout, correct addressee and subject", "marks": 4}, {"point": "Details of the troupe (name, year founded, members, repertoire, past performances) and the festival (country, dates, invitation)", "marks": 5}, {"point": "Objectives and benefits for the country (promotion of culture, tourism, diplomacy, GNH) and the company (exposure, income, skills)", "marks": 7}, {"point": "Clear request (help to find sponsors/ grants, letter of support, costs estimated), polite close; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'The following passage is a declaration from the ''Tree of Life'' by His Holiness the XIV Dalai Lama. Read it carefully and answer ALL the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Peace and the survival of life on earth as we know it are threatened by human activities which lack a commitment to humanitarian values.

Destruction of nature and natural resources results from ignorance, greed and lack of respect for the earth''s living things. This lack of respect extends even to earth''s human descendants, the future generations who will inherit a vastly degraded planet if world peace does not become a reality, and destruction of the natural environment continues at the present rate.

Our ancestors viewed the earth as rich and bountiful, which it is. Many people in the past also saw nature as inexhaustibly sustainable, which we now know is the case if we care for it.

It is not difficult to forgive destruction in the past which resulted from ignorance. Today, however, we have access to more information, and it is essential that we re-examine ethically what we have inherited, what we are responsible for and what we will pass on to coming generations.

Clearly this is a pivotal generation. Global communication is possible, yet confrontations more often than meaningful dialogues for peace take place. Our marvels of science and technology are matched if not outweighed by many current tragedies, including human starvation in some parts of the world, and extinction of other life forms.

Exploration of outer space takes place at the same time as the earth''s own oceans, seas and fresh water areas grow extremely polluted, and their life forms are still largely unknown or misunderstood. Many of the earth''s habitats, animals, plants, insects and even micro-organisms that we know are rare and may not be known at all by future generations. We have the capability and the responsibility; we must act before it is too late.

Question A (5 x 1 = 5 marks)
Each question below is followed by four responses. Write the correct option against each question, for example 6 (b).
1. According to the author, life on earth is threatened by:
a) human beings who devour other living beings  b) nuclear activities  c) human activities which lack humanitarian values  d) poverty and hunger
2. What usually happens instead of a meaningful dialogue for peace?
a) Conflict and disagreements among nations  b) Significant actions and change among nations  c) Effective decisions  d) Policies that make a positive difference
3. Which is the most correct statement from the following?
a) The earth is infinitely rich and bountiful.  b) Mankind can reap the earth''s resources freely and lavishly.  c) The earth is rich and bountiful if we use its resources sustainably.  d) The earth is capable of replenishing itself without our help.
4. Our progress in science and technology goes hand in hand with:
a) peace and stability in the world  b) tragic and overriding socio-economic issues  c) survival of the earth''s life forms  d) none of the above
5. The key message from the passage is:
a) All is well in the world.  b) The need to adopt an ethical and responsible approach.  c) Humankind are well informed and take responsible actions.  d) Destruction is a way of life and cannot be avoided.', '1 (c)  2 (a)  3 (c)  4 (b)  5 (b)
1: the first sentence: "human activities which lack a commitment to humanitarian values".
2: "confrontations more often than meaningful dialogues for peace take place".
3: nature is "inexhaustibly sustainable ... if we care for it".
4: our marvels of science "are matched if not outweighed by many current tragedies, including human starvation".
5: we must "re-examine ethically" and act responsibly "before it is too late".', null, '[{"point": "1 (c)", "marks": 1}, {"point": "2 (a)", "marks": 1}, {"point": "3 (c)", "marks": 1}, {"point": "4 (b)", "marks": 1}, {"point": "5 (b)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2010b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
What in your opinion are the main environmental challenges facing Bhutan and how would you address these challenges?', 'Bhutan is often praised as a carbon-negative country with over 70 percent forest cover, but it faces real environmental challenges.
First, waste: towns such as Thimphu and Phuentsholing produce more plastic and household waste every year, and much ends up in rivers and on roadsides. This can be addressed by waste segregation at home, recycling, fines for littering and fewer single-use plastics.
Second, climate change: glaciers are melting and glacial lakes may burst (GLOFs), while rainfall has become erratic, hurting farmers. We need early warning systems, the lowering of dangerous lakes and climate-resilient farming.
Third, development pressure: roads, hydropower projects, mining and the growth of towns cut forests, cause landslides and pollute rivers, and vehicle numbers keep rising. Every project should have a strict environmental assessment, and clean transport such as electric vehicles should be promoted.
As the passage says, we must act ethically and responsibly now, so that our children inherit a healthy country.', null, '[{"point": "Two or three real challenges (waste in towns, climate change - glacial lakes/ GLOFs, erratic rain, forest fires; human-wildlife conflict; pressure from roads, hydropower, mining and urbanisation; water shortages, vehicle emissions)", "marks": 3}, {"point": "A sensible way to address each (waste segregation and recycling, enforcing laws, EIAs, early warning and lake lowering, community forestry, electric vehicles, awareness), linked to the passage''s call for ethical responsibility", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2010b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 x 1 = 5 marks)
Given below are five words selected from the passage ''Tree of Life'' that you have just read. For each word, pick a word from the box that has the OPPOSITE meaning, for example 11 (a).
1. Humanitarian  2. Degrade  3. Bountiful  4. Pivotal  5. Confrontation
Box: a) acquiescence  b) scarce  c) unfeeling  d) insignificant  e) enhance', '1 (c) unfeeling - humanitarian = caring about human welfare.
2 (e) enhance - degrade = make worse; enhance = make better.
3 (b) scarce - bountiful = plentiful.
4 (d) insignificant - pivotal = of central importance.
5 (a) acquiescence - confrontation = open opposition; acquiescence = quiet acceptance.', null, '[{"point": "1 Humanitarian - (c) unfeeling", "marks": 1}, {"point": "2 Degrade - (e) enhance", "marks": 1}, {"point": "3 Bountiful - (b) scarce", "marks": 1}, {"point": "4 Pivotal - (d) insignificant", "marks": 1}, {"point": "5 Confrontation - (a) acquiescence", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Word 3 changed: the paper''s ''Marvel'' (box partner ''Nonchalant'', not a true opposite of the noun in ''our marvels of science'') was replaced by ''Bountiful'' (from the passage) with ''Scarce'' in the box."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2010b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 x 1 = 5 marks)
Given below are five more words selected from the passage ''Tree of Life''. For each word, pick a word from the box that has the OPPOSITE meaning, for example 11 (a).
1. Inexhaustible  2. Extinction  3. Survival  4. Rare  5. Ethical
Box: a) death  b) unscrupulous  c) limited  d) common  e) being', '1 (c) limited - inexhaustible = that can never be used up.
2 (e) being - extinction = dying out completely; being = existence.
3 (a) death - survival = staying alive.
4 (d) common - rare = seldom found.
5 (b) unscrupulous - ethical = morally right; unscrupulous = without moral principles.', null, '[{"point": "1 Inexhaustible - (c) limited", "marks": 1}, {"point": "2 Extinction - (e) being", "marks": 1}, {"point": "3 Survival - (a) death", "marks": 1}, {"point": "4 Rare - (d) common", "marks": 1}, {"point": "5 Ethical - (b) unscrupulous", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2010b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy in translation, and correctness of spelling, grammar and punctuation) (25 marks)

༉ འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་དགོངས་དོན་དང་འཁྲིལ་ རྒྱལ་ཁབ་ནང་ རྩ་ཁྲིམས་ཅན་གྱི་གཙུག་སྡེ་ཚུ་ ཁྲི་འགན་ལྡན་པའི་རྣམ་གཞག་གི་ཐོག་ལས་ སྒྲིང་སྒྲིང་བཟོ་ཐབས་ལུ་དམིགས་ཏེ་ འཛིན་སྐྱོང་ལྷན་སྡེ་དང་ཁྲིམས་བཟོ་ལྷན་སྡེ་མ་བརྩི་བར་ དྲང་ཁྲིམས་ལྷན་སྡེ་དང་ རྩ་ཁྲིམས་ཅན་གྱི་གཙུག་སྡེ་ཚུ་ རང་དབང་ཅན་གྱི་གཙུག་སྡེ་བཞག་དགོཔ་སྦེ་ རྒྱལ་ཡོངས་ཚོགས་སྡེ་གིས་ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱི་དཔྱད་ཡིག་ ༢༠༠༩ ཅན་མའི་གུ་ཉིན་གྲངས་ ༢ ཀྱི་རིང་ གྲོས་བསྡུར་གནང་པའི་ཤུལ་ལུ་གྲོས་འཆམ་བྱུང་ཡི།

རང་དབང་གི་རྩ་ཁྲིམས་ཅན་གྱི་གཙུག་སྡེ་དེ་ཡང་ དྲང་ཁྲིམས་ལྷན་སྡེ་དང་འབྲུག་གི་བཙག་འཐུ་ལྷན་ཚོགས་ ངན་ལྷད་བཀག་སྡོམ་ལྷན་ཚོགས་ དེ་ལས་ རྒྱལ་གཞུང་རྩིས་ཞིབ་དབང་འཛིན་ཨིན་པས།', 'In keeping with the spirit of the Constitution of Bhutan, and with the aim of strengthening the constitutional bodies in the country through a system of accountability, the National Council, after deliberating for two days on the Royal Civil Service Commission''s Civil Service Bill 2009, agreed that the judiciary and the constitutional bodies should be kept as independent bodies, and not be counted under the executive and the legislature.

The independent constitutional bodies are the Judiciary, the Election Commission of Bhutan, the Anti-Corruption Commission and the Royal Audit Authority.', null, '[{"point": "Accuracy: the meaning of both sentences kept (the National Council agreed, after two days of deliberation on the Civil Service Bill 2009, that the judiciary and constitutional bodies be independent, not under the executive and legislature)", "marks": 10}, {"point": "Completeness: all details (in keeping with the Constitution; to strengthen constitutional bodies through accountability; executive and legislature; Bill 2009; two days; the four independent bodies - judiciary, Election Commission, Anti-Corruption Commission, Royal Audit Authority)", "marks": 6}, {"point": "Clarity and natural English; correct names of institutions", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing.", "Typed from a scan - compare with the RCSC PDF (its text layer drops stacked letters; typed from the page image): check every syllable, especially ཁྲི་འགན (as printed; usually འགན་ཁྲི), མ་བརྩི་བར, དཔྱད་ཡིག and ཀྱི after ༢."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which student-driven initiative, taken up by Bhutanese schools from 2010, encourages students to act on something that bothers them?', null, 'Design for Change, a design-thinking movement founded in India in 2009 by Kiran Bir Sethi, asks children to ''feel, imagine, do and share'' a change; Bhutanese schools joined its 2010 contest.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'V1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Design for Change', true, 1), ('B', 'Change with a Meaning', false, 2), ('C', 'Education for GNH', false, 3), ('D', 'Education and Change', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which famous British scientist wrote the book ''The Grand Design'' (2010)?', null, 'The Grand Design (2010) was written by Stephen Hawking with Leonard Mlodinow.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-books'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Isaac Newton', false, 1), ('B', 'Stephen Hawking', true, 2), ('C', 'Rowan Williams', false, 3), ('D', 'Douglas Adams', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the UN Human Development Index 2010, which country enjoyed the best quality of life?', null, 'The UNDP Human Development Report 2010 ranked Norway first, followed by Australia.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'V5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Switzerland', false, 1), ('B', 'Bhutan', false, 2), ('C', 'Australia', false, 3), ('D', 'Norway', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During the UN High Level Plenary Meeting on the Millennium Development Goals (MDGs) in New York in September 2010, Lyonchhen Jigmi Y. Thinley proposed to include', null, 'On 20 September 2010 the Prime Minister proposed that happiness be included as the ninth Millennium Development Goal.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-and-the-un'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'V6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wellbeing targets under Goal 1, ''Halving Extreme Poverty and Hunger''', false, 1), ('B', 'labour participation targets under Goal 3, ''Gender Equality and Empowerment''', false, 2), ('C', 'living standards as the ninth MDG', false, 3), ('D', 'happiness as the ninth MDG', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country won the most medals at the 2010 Commonwealth Games in Delhi?', null, 'Australia topped the 2010 Commonwealth Games medal table with 177 medals (74 gold); India was second.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-sports'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'V7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Canada', false, 1), ('B', 'Australia', true, 2), ('C', 'India', false, 3), ('D', 'England', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the author of the book ''What Makes You Not a Buddhist''?', null, 'What Makes You Not a Buddhist (2007) was written by Dzongsar Jamyang Khyentse Rinpoche.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-books'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'V8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chatral Rinpoche', false, 1), ('B', 'Dungse Thinley Norbu Rinpoche', false, 2), ('C', 'Dzongsar Jamyang Khyentse Rinpoche', true, 3), ('D', 'Sogyal Rinpoche', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country hosted the G20 Summit in November 2010?', null, 'The G20 Seoul Summit was held on 11-12 November 2010 (the June 2010 summit was in Toronto, Canada).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-international-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'V9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'United States of America', false, 1), ('B', 'England', false, 2), ('C', 'Republic of Korea', true, 3), ('D', 'Japan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which country is the SAARC Tuberculosis and HIV/AIDS Centre (STAC) located?', null, 'STAC, set up in 1992 as the SAARC Tuberculosis Centre and renamed in 2005, is at Thimi, Bhaktapur, near Kathmandu, Nepal.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-regional-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: SAARC Tuberculosis and HIV/AIDS Centre, https://www.saarctb.org/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nepal', true, 1), ('B', 'Bangladesh', false, 2), ('C', 'Bhutan', false, 3), ('D', 'Sri Lanka', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which agency publishes Bhutan''s official Poverty Analysis Reports and national statistics?', null, 'The National Statistics Bureau (NSB) is the central statistical agency; it publishes the Poverty Analysis Reports (PAR 2007, 2012, 2017, 2022).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-institutions'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: National Statistics Bureau of Bhutan, https://www.nsb.gov.bt/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Centre for Bhutan Studies and GNH Research', false, 1), ('B', 'National Statistics Bureau', true, 2), ('C', 'Royal Audit Authority', false, 3), ('D', 'Royal Monetary Authority', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan was admitted as a member of the United Nations in the year', null, 'Bhutan was admitted to the United Nations on 21 September 1971.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-foreign-relations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: United Nations, Member States, https://www.un.org/en/about-us/member-states"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1971', true, 1), ('B', '1981', false, 2), ('C', '1961', false, 3), ('D', '1985', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V13';
commit;
