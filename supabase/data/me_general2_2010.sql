-- ME Paper II (General): BCSE 2010, batch 3: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'case-study-and-comprehension', 'Case study and comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan', 'General knowledge: Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-democracy', 'General knowledge: Bhutan democracy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-media', 'General knowledge: Bhutan media' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-sports', 'General knowledge: Bhutan sports' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-constitution-of-bhutan', 'General knowledge: Constitution of Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-united-nations', 'General knowledge: United Nations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-awards', 'General knowledge: awards' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-international-organisations', 'General knowledge: international organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-literature', 'General knowledge: literature' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-regional-organisations', 'General knowledge: regional organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-science', 'General knowledge: science' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-affairs', 'General knowledge: world affairs' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-economy', 'General knowledge: world economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-events', 'General knowledge: world events' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-history', 'General knowledge: world history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-leaders', 'General knowledge: world leaders' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-royal-addresses', 'Subjective: Royal addresses' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-united-nations', 'Subjective: United Nations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-disaster-management', 'Topical issues: disaster management' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-poverty-and-regional-development', 'Topical issues: poverty and regional development' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-tourism-and-mice', 'Topical issues: tourism and MICE' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL FOUR questions that follow.

The Loss of Privacy

The first thing that the globalization of communication through the Internet threatened was the notion of boundaries - a notion as old as the human race, in fact as old as the animal kingdom. Ethology teaches us that every animal recognizes around itself, and its fellows, a bubble of respect, a territorial area within which it feels safe, and that it will see as an adversary whoever steps over that boundary. Social anthropology has shown us how this protective bubble varies according to cultures. In certain cultures, for example, the closeness of another person is an expression of familiarity; in others it is seen as intrusive and aggressive.

On the human level, this area of protection was extended from the individual to the community. The boundary - of the city, region, realm - has always been viewed as a kind of collective enlargement of the individual bubble of protection. We need only think of how obsessed the Latin mentality was with boundaries, so much so that Rome''s own foundation myth centers on a territorial violation: Romulus traced a boundary and killed his brother because his brother did not respect it. In crossing the Rubicon, Julius Caesar felt the same distress that perhaps seized Remus before he violated the boundary marked by his brother. Caesar knew that by crossing that river he was invading Roman territory under arms. That he later established a bridgehead in Rimini and marched on Rome is irrelevant: the sacrilege occurs when you cross the boundary, and it is irreversible. The die is cast. The Greeks knew the boundary of the polis, and the boundary was marked by the use of the language - or by its various dialects. The barbarians began where people no longer spoke Greek.

Sometimes the notion of (political) boundaries has been so obsessive as to result in the construction of a wall inside the city itself, to establish who must stay on one side and who on the other. Stepping over an inner-city boundary exposed East Germans to the same punishment inflicted on the legendary Remus. The example of East Berlin tells us something that concerns every boundary: a boundary protects a community not only from attack by outsiders but also from their gaze. Walls both physical and linguistic can help a despotic regime keep its subjects in ignorance of what is happening elsewhere, but in general they guarantee citizens that no intruder will gain knowledge of their customs, riches, inventions, or agricultural systems. The Great Wall of China did not only defend the subjects of the Celestial Empire from invasion, it also safeguarded the secret of silk production. Conversely, people have always paid for this communal privacy by accepting the loss of individual privacy. Inquisitions of various kinds, secular and religious, had the right to watch over the behavior and even thoughts of subjects, not to mention customs, regulations and tax laws, hence it has always been thought just that the private wealth of citizens be known to the state.

With the Internet the very definition of the nation-state is being put into question. The Internet is not only an instrument that enables the establishment of international and multilingual chat lines. The fact that today a city in Pomerania can pair itself with a town in Estremadura, finding common interests online and doing business independently of the road and rail networks, which still cross frontiers. Today, amidst an unstoppable wave of migrants, it is getting easier and easier for a Muslim community in Rome to link up with a Muslim community in Berlin.

Question 1 (10 Marks)
How important were boundaries and walls to the community and society described in the passage and what purpose did they serve?', 'According to the passage, boundaries were extremely important - so important that the writer says they are "as old as the human race, in fact as old as the animal kingdom". Just as every animal has a "bubble of respect" around itself, human communities extended this bubble to the city, the region and the kingdom.

Their importance is shown by how seriously they were treated. Rome''s foundation myth tells of Romulus killing his brother Remus for crossing the boundary he had traced. When Julius Caesar crossed the Rubicon with his army, the act itself was the sacrilege - "the die is cast". For the Greeks, the boundary of the polis was marked by language: beyond it lived the "barbarians". Some societies even built walls inside a city, like the Berlin Wall, and East Germans who crossed it faced death.

Purposes served by boundaries and walls:
1. Protection from attack: they kept enemies and invaders out.
2. Protection from the outsiders'' gaze: they kept a community''s customs, wealth, inventions and farming systems secret. The Great Wall of China not only kept invaders out but also protected the secret of silk production.
3. Identity and belonging: they defined who was a member of the community and who was a stranger.
4. Political control: walls, physical or linguistic, could also help a despotic regime keep its own people ignorant of what was happening elsewhere.

The writer adds that this communal privacy had a price: people accepted the loss of individual privacy. Inquisitions, customs officials and tax laws gave rulers the right to watch citizens'' behaviour, thoughts and wealth. So boundaries protected the community as a whole, while the individual inside was open to the state''s gaze.', null, '[{"point": "Importance: boundaries are as old as humanity and even the animal kingdom - the individual ''bubble of respect'' extended to the community (city, region, realm); near-sacred status - Romulus and Remus, Caesar crossing the Rubicon as an irreversible sacrilege; for the Greeks the language marked the boundary of the polis", "marks": 4}, {"point": "Purposes: protection from attack by outsiders; protection from outsiders'' gaze - keeping customs, riches, inventions and farming methods secret (Great Wall and the secret of silk); identity - who belongs and who is a ''barbarian''; political control - the Berlin Wall, keeping a despotic regime''s subjects ignorant of the outside world", "marks": 4}, {"point": "The price: communal privacy was paid for with loss of individual privacy - inquisitions, customs, tax laws, the state knowing citizens'' wealth", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2010b3-a', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL FOUR questions that follow.

The Loss of Privacy

The first thing that the globalization of communication through the Internet threatened was the notion of boundaries - a notion as old as the human race, in fact as old as the animal kingdom. Ethology teaches us that every animal recognizes around itself, and its fellows, a bubble of respect, a territorial area within which it feels safe, and that it will see as an adversary whoever steps over that boundary. Social anthropology has shown us how this protective bubble varies according to cultures. In certain cultures, for example, the closeness of another person is an expression of familiarity; in others it is seen as intrusive and aggressive.

On the human level, this area of protection was extended from the individual to the community. The boundary - of the city, region, realm - has always been viewed as a kind of collective enlargement of the individual bubble of protection. We need only think of how obsessed the Latin mentality was with boundaries, so much so that Rome''s own foundation myth centers on a territorial violation: Romulus traced a boundary and killed his brother because his brother did not respect it. In crossing the Rubicon, Julius Caesar felt the same distress that perhaps seized Remus before he violated the boundary marked by his brother. Caesar knew that by crossing that river he was invading Roman territory under arms. That he later established a bridgehead in Rimini and marched on Rome is irrelevant: the sacrilege occurs when you cross the boundary, and it is irreversible. The die is cast. The Greeks knew the boundary of the polis, and the boundary was marked by the use of the language - or by its various dialects. The barbarians began where people no longer spoke Greek.

Sometimes the notion of (political) boundaries has been so obsessive as to result in the construction of a wall inside the city itself, to establish who must stay on one side and who on the other. Stepping over an inner-city boundary exposed East Germans to the same punishment inflicted on the legendary Remus. The example of East Berlin tells us something that concerns every boundary: a boundary protects a community not only from attack by outsiders but also from their gaze. Walls both physical and linguistic can help a despotic regime keep its subjects in ignorance of what is happening elsewhere, but in general they guarantee citizens that no intruder will gain knowledge of their customs, riches, inventions, or agricultural systems. The Great Wall of China did not only defend the subjects of the Celestial Empire from invasion, it also safeguarded the secret of silk production. Conversely, people have always paid for this communal privacy by accepting the loss of individual privacy. Inquisitions of various kinds, secular and religious, had the right to watch over the behavior and even thoughts of subjects, not to mention customs, regulations and tax laws, hence it has always been thought just that the private wealth of citizens be known to the state.

With the Internet the very definition of the nation-state is being put into question. The Internet is not only an instrument that enables the establishment of international and multilingual chat lines. The fact that today a city in Pomerania can pair itself with a town in Estremadura, finding common interests online and doing business independently of the road and rail networks, which still cross frontiers. Today, amidst an unstoppable wave of migrants, it is getting easier and easier for a Muslim community in Rome to link up with a Muslim community in Berlin.

Question 2 (10 Marks)
The Internet has now caused the collapse of boundaries and the very definition of the nation-state is being put into question. Please discuss.', 'The writer argues that the Internet has broken down the boundaries that once protected and defined communities, and so it questions the very idea of the nation-state - a people sharing a territory, laws and identity under one government.

How the Internet weakens boundaries:
1. Instant flow of information: news, ideas, films and opinions cross borders in seconds. A government can no longer easily keep its people unaware of the outside world, nor keep its own affairs hidden.
2. Communities beyond borders: as the passage says, a city in Pomerania (Poland/Germany) can pair with a town in Estremadura (Spain), and migrant communities in Rome and Berlin can link up. People may feel closer to an online community abroad than to their neighbours.
3. Business without frontiers: online shopping, freelancing, digital payments and remote work let people trade and earn regardless of roads, railways and customs posts.
4. Global platforms: much of what citizens read and share is controlled by foreign companies, not by their own state.

Why this questions the nation-state: states find it harder to protect their culture and language, to tax and regulate cross-border business, to enforce their laws on content hosted abroad, and to defend against cyber-crime and foreign interference. Identity and loyalty can become divided.

However, "collapse" is too strong. Nation-states remain the main actors: they still control physical borders, passports, citizenship, armies and laws, and they are adapting with cyber laws, data-protection rules, digital taxes and e-government. Bhutan, for example, has embraced the Internet for services and communication while trying to protect its culture, security and values through law and education. The Internet has made boundaries more porous rather than abolishing them, and the challenge for each state is to gain its benefits without losing its identity and sovereignty.', null, '[{"point": "How the Internet weakens boundaries: information, ideas and money cross borders instantly; communities link across countries (the passage: a city in Pomerania with a town in Estremadura, Muslim communities in Rome and Berlin); online trade and work independent of roads, rail and frontiers; diaspora and migrant networks; global platforms owned abroad", "marks": 4}, {"point": "Challenges to the nation-state: harder to control information, culture and language; tax, law and jurisdiction over cross-border online business; cyber-crime and security; loyalties and identities beyond the nation; states lose the ''wall'' that hid their customs and riches", "marks": 3}, {"point": "Balanced view: states still matter and adapt - firewalls, data-protection and cyber laws, digital taxes, national ID and e-government; physical borders, passports and citizenship remain; Bhutan example (ICT and Media Act, cyber security, protecting culture while using the Internet); conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2010b3-a', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL FOUR questions that follow.

The Loss of Privacy

The first thing that the globalization of communication through the Internet threatened was the notion of boundaries - a notion as old as the human race, in fact as old as the animal kingdom. Ethology teaches us that every animal recognizes around itself, and its fellows, a bubble of respect, a territorial area within which it feels safe, and that it will see as an adversary whoever steps over that boundary. Social anthropology has shown us how this protective bubble varies according to cultures. In certain cultures, for example, the closeness of another person is an expression of familiarity; in others it is seen as intrusive and aggressive.

On the human level, this area of protection was extended from the individual to the community. The boundary - of the city, region, realm - has always been viewed as a kind of collective enlargement of the individual bubble of protection. We need only think of how obsessed the Latin mentality was with boundaries, so much so that Rome''s own foundation myth centers on a territorial violation: Romulus traced a boundary and killed his brother because his brother did not respect it. In crossing the Rubicon, Julius Caesar felt the same distress that perhaps seized Remus before he violated the boundary marked by his brother. Caesar knew that by crossing that river he was invading Roman territory under arms. That he later established a bridgehead in Rimini and marched on Rome is irrelevant: the sacrilege occurs when you cross the boundary, and it is irreversible. The die is cast. The Greeks knew the boundary of the polis, and the boundary was marked by the use of the language - or by its various dialects. The barbarians began where people no longer spoke Greek.

Sometimes the notion of (political) boundaries has been so obsessive as to result in the construction of a wall inside the city itself, to establish who must stay on one side and who on the other. Stepping over an inner-city boundary exposed East Germans to the same punishment inflicted on the legendary Remus. The example of East Berlin tells us something that concerns every boundary: a boundary protects a community not only from attack by outsiders but also from their gaze. Walls both physical and linguistic can help a despotic regime keep its subjects in ignorance of what is happening elsewhere, but in general they guarantee citizens that no intruder will gain knowledge of their customs, riches, inventions, or agricultural systems. The Great Wall of China did not only defend the subjects of the Celestial Empire from invasion, it also safeguarded the secret of silk production. Conversely, people have always paid for this communal privacy by accepting the loss of individual privacy. Inquisitions of various kinds, secular and religious, had the right to watch over the behavior and even thoughts of subjects, not to mention customs, regulations and tax laws, hence it has always been thought just that the private wealth of citizens be known to the state.

With the Internet the very definition of the nation-state is being put into question. The Internet is not only an instrument that enables the establishment of international and multilingual chat lines. The fact that today a city in Pomerania can pair itself with a town in Estremadura, finding common interests online and doing business independently of the road and rail networks, which still cross frontiers. Today, amidst an unstoppable wave of migrants, it is getting easier and easier for a Muslim community in Rome to link up with a Muslim community in Berlin.

Question 3 (10 Marks)
How can the Internet and the ICT in general be harnessed to increase good governance and enhance the achievement of Gross National Happiness (GNH)?', 'Information and communication technology (ICT), and above all the Internet, can be a powerful tool for good governance and for each pillar of Gross National Happiness.

Good governance:
1. Transparency: governments can publish laws, budgets, plans, decisions and tenders online so that citizens can see how public money is used.
2. Efficient services: online public services (e-government) - applying for licences, certificates, permits and tax returns, and paying fees digitally - save citizens travel and time, especially in remote areas, and reduce opportunities for bribery and favouritism.
3. Accountability: online grievance systems, feedback portals and social media allow people to report problems and hold officials to account.
4. Participation: draft bills and policies can be posted for public comment, and Parliament proceedings can be streamed, bringing citizens closer to decision-making.
5. Better decisions: digital data helps planners target resources where they are most needed.

Other GNH pillars:
- Sustainable and equitable development: e-commerce and mobile banking open markets to farmers and small businesses; e-learning and telemedicine bring education and health care to remote villages.
- Preservation of culture: ICT can digitise and promote Dzongkha, archives, texts, music and crafts, and share Bhutanese culture with the world.
- Environmental conservation: satellite data and sensors monitor forests, wildlife, glacial lakes and disasters; online work and meetings reduce travel and paper.

Conditions: these benefits come only if everyone has affordable connectivity and digital skills; otherwise the digital divide will widen inequality. Strong cyber security, data protection and media literacy are also needed to deal with fraud, misinformation and harmful content. Used wisely, ICT can make government more open and efficient and help Bhutan achieve GNH.', null, '[{"point": "Good governance (about 5 marks): transparency - publishing budgets, laws, decisions, procurement online; efficient e-services (G2C single window, online applications, digital payments, digital ID) reducing delays and corruption; accountability - grievance redress, feedback, Right to Information; participation - online consultation on draft laws and policies, live Parliament; data for evidence-based planning", "marks": 5}, {"point": "Other GNH pillars (about 4 marks): socio-economic development - e-commerce, market access for farmers, jobs, e-learning and telemedicine for remote areas; culture - digitising and promoting Dzongkha, archives, heritage; environment - monitoring forests, glaciers, disasters, less travel and paper", "marks": 4}, {"point": "Conditions/ risks: connectivity and digital literacy for all (digital divide), cyber security and privacy, misinformation, harmful content; conclusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2010b3-a', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL FOUR questions that follow.

The Loss of Privacy

The first thing that the globalization of communication through the Internet threatened was the notion of boundaries - a notion as old as the human race, in fact as old as the animal kingdom. Ethology teaches us that every animal recognizes around itself, and its fellows, a bubble of respect, a territorial area within which it feels safe, and that it will see as an adversary whoever steps over that boundary. Social anthropology has shown us how this protective bubble varies according to cultures. In certain cultures, for example, the closeness of another person is an expression of familiarity; in others it is seen as intrusive and aggressive.

On the human level, this area of protection was extended from the individual to the community. The boundary - of the city, region, realm - has always been viewed as a kind of collective enlargement of the individual bubble of protection. We need only think of how obsessed the Latin mentality was with boundaries, so much so that Rome''s own foundation myth centers on a territorial violation: Romulus traced a boundary and killed his brother because his brother did not respect it. In crossing the Rubicon, Julius Caesar felt the same distress that perhaps seized Remus before he violated the boundary marked by his brother. Caesar knew that by crossing that river he was invading Roman territory under arms. That he later established a bridgehead in Rimini and marched on Rome is irrelevant: the sacrilege occurs when you cross the boundary, and it is irreversible. The die is cast. The Greeks knew the boundary of the polis, and the boundary was marked by the use of the language - or by its various dialects. The barbarians began where people no longer spoke Greek.

Sometimes the notion of (political) boundaries has been so obsessive as to result in the construction of a wall inside the city itself, to establish who must stay on one side and who on the other. Stepping over an inner-city boundary exposed East Germans to the same punishment inflicted on the legendary Remus. The example of East Berlin tells us something that concerns every boundary: a boundary protects a community not only from attack by outsiders but also from their gaze. Walls both physical and linguistic can help a despotic regime keep its subjects in ignorance of what is happening elsewhere, but in general they guarantee citizens that no intruder will gain knowledge of their customs, riches, inventions, or agricultural systems. The Great Wall of China did not only defend the subjects of the Celestial Empire from invasion, it also safeguarded the secret of silk production. Conversely, people have always paid for this communal privacy by accepting the loss of individual privacy. Inquisitions of various kinds, secular and religious, had the right to watch over the behavior and even thoughts of subjects, not to mention customs, regulations and tax laws, hence it has always been thought just that the private wealth of citizens be known to the state.

With the Internet the very definition of the nation-state is being put into question. The Internet is not only an instrument that enables the establishment of international and multilingual chat lines. The fact that today a city in Pomerania can pair itself with a town in Estremadura, finding common interests online and doing business independently of the road and rail networks, which still cross frontiers. Today, amidst an unstoppable wave of migrants, it is getting easier and easier for a Muslim community in Rome to link up with a Muslim community in Berlin.

Question 4 (10 Marks)
It is often observed that, privacy issues are to the information economy (age), what environmental concerns and consumer protection have been to the industrial society. Do you agree? Please discuss.', 'I largely agree with the observation.

The meaning of the comparison: the industrial revolution brought great wealth, but also side-effects - smoke, polluted rivers, unsafe food and dangerous products. Over time these harms led to public movements, new laws, regulators and a new awareness: environmental protection and consumer protection became central issues of industrial society. In the information economy, the raw material is data, much of it personal - what we buy, where we go, whom we talk to, what we believe. Its misuse is the new "pollution".

Why I agree:
1. Scale of collection: companies and governments now collect personal information on an enormous scale through apps, social media, cameras and digital services, often without people understanding it.
2. New harms: data breaches, identity theft, online fraud, stalking, profiling and targeted manipulation of consumers and voters harm people just as unsafe products did.
3. Loss of control: as the passage shows, communities once protected their secrets behind walls; today the individual is exposed to anyone with access to data.
4. The same response: just as industrialisation produced environmental and consumer laws, the information age has produced data-protection laws (such as the EU''s General Data Protection Regulation), privacy regulators and growing public demand for control over personal information.

Some qualifications: environmental and consumer concerns have not gone away and are still vital; privacy harms are often invisible and harder to measure; and privacy must be balanced against security, public health and convenience.

For Bhutan, which is moving rapidly to digital services and digital identity, privacy and data protection must be built in from the start - through clear laws, secure systems and public awareness - just as environmental protection was built into its development philosophy.', null, '[{"point": "Meaning of the analogy: industry''s by-products (pollution, unsafe goods) created harms that needed new laws, regulators and public movements; in the information economy, personal data is the raw material and its misuse (surveillance, leaks, profiling) is the new ''pollution''", "marks": 3}, {"point": "Arguments for agreeing: data collected on a huge scale by companies and governments; breaches, identity theft, cyber-fraud, manipulation of voters and consumers; loss of individual control as in the passage (loss of individual privacy); rise of data-protection laws (e.g. EU GDPR), privacy regulators, consumer awareness - just as environmental and consumer laws followed industrialisation", "marks": 4}, {"point": "Qualifications/ other view: environment and consumer safety remain central today; privacy is harder to see and measure; trade-offs with security and convenience; Bhutan context (digital ID, data protection, cyber security rules); clear stand and conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2010b3-a', 4, null, null, null, null)
  returning id
)
insert into me_q select 'A4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'A4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The Chamkhar town fire in Bumthang on October 26, 2010 gutted 59 shops and houses seriously affecting 266 people in a span of about three hours. What needs to be done to mitigate and avoid the recurrence of such fire hazards in our towns and rural settlements. (10 marks)', 'The Chamkhar fire showed how quickly fire can destroy a whole town where old timber buildings stand close together. Similar fires have struck other towns and villages over the years. To reduce the risk:

Prevention:
1. Better town planning: when towns are rebuilt or new ones are planned, leave fire breaks, open spaces and enough distance between buildings, and wide roads for fire engines.
2. Building codes: enforce the use of fire-resistant materials and firewalls between attached shops and houses, while keeping traditional architecture in appearance.
3. Safe electricity: much fire is caused by faulty or overloaded wiring. Wiring should be done by licensed electricians and inspected regularly.
4. Safe household habits: careful use of bukharis, butter lamps, incense, candles and LPG cylinders, especially at night; awareness campaigns in homes, schools and monasteries.
5. Rural settlements: clear dry vegetation around houses, store firewood safely, and avoid burning near houses in the dry season.

Preparedness and response:
1. Water: install fire hydrants and water storage tanks in every town and large village.
2. Fire services: more fire stations and fire engines suited to narrow roads, with trained personnel in every dzongkhag.
3. Community action: train volunteers (including De-suups) and local residents, hold fire drills, and keep extinguishers in shops, hotels, offices and homes.
4. Early warning: smoke detectors and alarms in public buildings and commercial areas.
5. Recovery: encourage fire insurance for houses and businesses, and keep dzongkhag disaster management plans up to date.

Fire safety is everyone''s responsibility. With good planning, strict standards and alert communities, tragedies like the Chamkhar fire can be prevented or at least kept small.', null, '[{"point": "Causes recognised: closely packed timber buildings, faulty electrical wiring and overloaded circuits, open fires, butter lamps and bukhari, LPG, poor access and water supply, few fire engines", "marks": 2}, {"point": "Prevention and planning (about 4 marks): town planning with fire breaks and spacing between buildings; building codes - fire-resistant materials, firewalls between attached shops; safe certified wiring and inspections; safe use of stoves, lamps and gas; awareness in homes and schools", "marks": 4}, {"point": "Preparedness and response (about 4 marks): fire hydrants and water reservoirs; more and better-equipped fire stations and trained personnel; community volunteers and drills; extinguishers in shops and homes; access roads; early warning; insurance and relief planning; DDM role and dzongkhag disaster plans", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-disaster-management'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Kept although the live 2012 question on the Wangdue Dzong fire also asks how to ''mitigate and avoid the recurrence of such fire hazards'': that one is about heritage and religious buildings, this one about towns and rural settlements. Editor may decide whether to treat it as a repeat."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'According to the Small Area Estimation of Poverty in Rural Bhutan released to coincide with the World Statistics Day on October 20, 2010, Samtse and Zhemgang are the poorest Dzongkhags. Why do you think this is so and what can be done to improve and hasten the development of these two Dzongkhags. (10 marks)', 'The 2010 Small Area Estimation of Poverty, prepared by the National Statistics Bureau and the World Bank, mapped rural poverty down to the gewog level and found the highest poverty in a few dzongkhags, including Samtse and Zhemgang.

Why these dzongkhags were poor:
1. Remoteness and terrain: Zhemgang in particular has steep terrain, scattered villages and, at the time, poor road access, which raises the cost of everything and cuts people off from markets and services.
2. Subsistence farming: most households depended on small-scale farming with low yields, small or poor-quality landholdings and heavy crop losses to wild animals.
3. Few jobs and markets: there were few industries, businesses or tourism opportunities to provide cash income.
4. Human development: lower levels of education and skills and larger households made it harder to escape poverty.
5. Disasters and climate: Samtse''s monsoon floods and landslides damage farms and infrastructure; Samtse also has a large rural population, so many poor households in number.

What can be done:
1. Connectivity: build and maintain farm roads and bridges, and improve electricity and mobile coverage so that villages reach markets and services.
2. Agriculture: irrigation, improved seeds, cash crops (cardamom, oranges, ginger, areca), livestock and fisheries, cooperatives, cold storage and guaranteed market links; protection against wildlife damage.
3. Targeted programmes: support for the poorest households - land, housing, rural livelihood schemes and social protection.
4. People: better schools, scholarships, vocational training and health services, especially for women and youth.
5. Diversified economy: eco-tourism in Zhemgang''s rich forests and Royal Manas National Park, and industries and trade in Samtse''s border areas.
6. Good local governance: dzongkhag and gewog plans that target the poorest areas, with regular monitoring.

Later poverty surveys show that poverty in Bhutan has fallen a great deal since 2010, but remote rural areas still need special attention so that development reaches everyone.', null, '[{"point": "Reasons (about 5 marks): remoteness, rugged terrain and poor road access (Zhemgang); scattered settlements; dependence on subsistence farming, small or poor landholdings, crop loss to wildlife and floods; limited markets and few jobs or industries; lower education and skills, larger households; weaker access to health and services; Samtse - large rural population, many poor households, border and monsoon disasters", "marks": 5}, {"point": "Measures (about 5 marks): farm roads and connectivity; commercial and irrigated agriculture, cash crops, livestock, cooperatives and market links; targeted poverty programmes (e.g. land, housing, rural livelihood support); education, vocational skills and health services; small industries, eco-tourism (Zhemgang''s forests and Royal Manas), Samtse industrial estates; disaster protection; local government planning and monitoring", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-poverty-and-regional-development'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Kept as history. Source: NSB and World Bank, ''Small Area Estimation of Poverty in Rural Bhutan'' (June 2010), https://openknowledge.worldbank.org/entities/publication/350e5b5b-0e67-5e53-9b30-ceb736447f43; World Bank feature ''Poverty mapping in Bhutan'' (1 Nov 2010), https://www.worldbank.org/en/news/feature/2010/11/01/poverty-mapping-in-bhutan"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Promoting Bhutan as a destination for Meeting, Incentive, Conference and Event (MICE), is one of the Government''s policies. What are the strengths of Bhutan for MICE and what more needs to be done to promote Bhutan as a MICE destination? (10 marks)', 'MICE tourism - Meetings, Incentives, Conferences and Events - brings high-spending visitors and can fill hotels in the off-season, which suits Bhutan''s "high value, low volume" tourism policy.

Strengths of Bhutan:
1. Uniqueness: living Buddhist culture, dzongs, festivals and traditional architecture make Bhutan an unforgettable venue.
2. Environment: clean air, forests and mountain scenery offer a peaceful setting for retreats and incentive trips.
3. Safety and stability: Bhutan is safe, peaceful and politically stable.
4. Brand: Gross National Happiness and environmental leadership make Bhutan an attractive place for conferences on sustainability, well-being, leadership and mindfulness.
5. Experience: Bhutan hosted the 16th SAARC Summit in Thimphu in 2010 and many international meetings since, showing it can organise high-level events.
6. Hospitality: a growing number of good hotels and luxury resorts.

What more needs to be done:
1. Venues: build convention centres and large meeting halls with modern equipment.
2. Air connectivity: more flights and routes, more capacity than Paro airport alone can provide, and reliable schedules.
3. Accommodation: more international-standard rooms, also outside Thimphu and Paro.
4. ICT: fast, reliable Internet and communication facilities for events.
5. Skills: train event managers, interpreters, chefs and service staff.
6. Policy: simple visa procedures and attractive fee packages for conference groups, and off-season incentives.
7. Marketing: a dedicated MICE promotion unit, presence at international fairs and partnerships with airlines and global organisers.
8. Spread benefits: hold events in different dzongkhags and seasons so that more communities gain.

With these steps Bhutan can become a niche MICE destination for small, high-quality events without compromising its culture and environment.', null, '[{"point": "Strengths (about 5 marks): unique culture, festivals and architecture; pristine environment and peaceful setting; safety and political stability; GNH and ''high value, low volume'' brand attractive for retreats and conferences on sustainability and well-being; experience of hosting the 16th SAARC Summit (2010) and international meetings; growing hotels, including luxury resorts", "marks": 5}, {"point": "What more is needed (about 5 marks): convention centres and large halls; better air connectivity and more flights (limited Paro airport, Gelephu airport plans); more hotel rooms of international standard outside Thimphu and Paro; reliable ICT and Internet; trained event managers and service staff; easier visa and fee packages for MICE groups; marketing and a MICE promotion body; spreading events across seasons and regions", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-tourism-and-mice'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Bureaucratic. Ineffective. Undemocratic. Are some of the adjectives used by critics to describe the United Nations. However, some argue that the relevance of the United Nations is evident from the ongoing work of the more than two dozen organizations comprising the UN system. Discuss the UN''s importance in the 21st century. (10 marks)', 'Critics call the United Nations bureaucratic, ineffective and undemocratic, and there is some truth in this. Decision-making is slow; the Security Council is often blocked by the veto of its five permanent members, as in the wars in Syria and Ukraine; the permanent membership reflects the world of 1945, not today; and the UN has failed to prevent some tragedies. Yet the UN remains important in the 21st century.

1. A forum for all nations: with 193 members, the UN is the only place where every country, large or small, has a voice and a vote in the General Assembly. For small states like Bhutan (a member since 1971) it gives international recognition and a platform.
2. Peace and security: UN peacekeepers serve in many conflict zones, and UN envoys mediate in crises. Bhutan itself contributes peacekeepers.
3. Humanitarian work: the World Food Programme, UNHCR and UNICEF feed millions, protect refugees and help children in disasters and wars.
4. Health: the World Health Organization coordinates action against diseases, as during the COVID-19 pandemic, and supports vaccination worldwide.
5. Development: the Millennium Development Goals and now the Sustainable Development Goals (2015-2030) set a shared agenda to end poverty, hunger and inequality. UN agencies helped countries like Bhutan in education, health and planning.
6. Climate and environment: the UN climate convention and the Paris Agreement are the main framework for global action on climate change.
7. Rights and law: human rights treaties, the International Court of Justice and international law set standards for how states should behave.
8. Global rules: specialised agencies set standards for aviation, telecommunications, weather data and more, which the modern world depends on.

In my view the UN is imperfect but indispensable. Problems like climate change, pandemics, terrorism and refugees cannot be solved by any country alone. The answer to its weaknesses is reform - of the Security Council, its finances and its efficiency - not abandonment.', null, '[{"point": "Critics'' points acknowledged: slow bureaucracy; Security Council veto and paralysis (e.g. Syria, Ukraine); unrepresentative permanent membership; failures in some conflicts; dependence on member funding", "marks": 3}, {"point": "Importance (about 5 marks): forum for all 193 states, voice for small states like Bhutan (member since 1971); peacekeeping and conflict mediation; humanitarian aid and refugees (WFP, UNHCR, UNICEF); health (WHO - pandemics, vaccines); development goals (MDGs, SDGs 2030); climate change (UNFCCC, Paris Agreement); human rights, international law (ICJ); specialised agencies setting global standards (ICAO, ITU, WMO)", "marks": 5}, {"point": "Conclusion: indispensable but needs reform (Security Council, efficiency); clear stand", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-united-nations'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which book among the following four is not a short list for the Man Booker Prize for fiction for 2010?', null, 'Room, The Long Song and C were on the 2010 Man Booker shortlist (the winner was Howard Jacobson''s The Finkler Question); Labyrinth (2005) by Kate Mosse was not. The paper misprinted the name as ''Kate Moss''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-literature'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Misprint corrected: ''Kate Moss'' -> Kate Mosse. Source: The Booker Prizes, 2010 shortlist, https://thebookerprizes.com/the-booker-library/prize-years/2010"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'C by Tom McCarthy', false, 1), ('B', 'Labyrinth by Kate Mosse', true, 2), ('C', 'Room by Emma Donoghue', false, 3), ('D', 'The Long Song by Andrea Levy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mario Vargas Llosa who was awarded the Nobel Prize for Literature, 2010 is from:', null, 'Mario Vargas Llosa (1936-2025) was born in Arequipa, Peru, and is regarded as a Peruvian writer; he also took Spanish citizenship in 1993, but Peru is his home country.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-awards'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NobelPrize.org, ''Mario Vargas Llosa - Facts'', https://www.nobelprize.org/prizes/literature/2010/vargas_llosa/facts/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spain', false, 1), ('B', 'Peru', true, 2), ('C', 'Argentina', false, 3), ('D', 'Mexico', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which beverage is brewed from the plant Camellia sinensis?', null, 'Tea comes from the leaves of Camellia sinensis; coffee comes from the beans of the Coffea plant, wine from grapes and beer from cereal grains.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-science'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tea', true, 1), ('B', 'Coffee', false, 2), ('C', 'Beer', false, 3), ('D', 'Wine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Court of Justice is located in:', null, 'The ICJ, the main judicial organ of the UN, sits in the Peace Palace in The Hague, Netherlands.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-international-organisations'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Geneva', false, 1), ('B', 'Paris', false, 2), ('C', 'New York', false, 3), ('D', 'Hague', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations Day is observed on:', null, 'UN Day, 24 October, marks the day in 1945 when the UN Charter came into force.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-united-nations'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'September 24', false, 1), ('B', 'October 10', false, 2), ('C', 'October 28', false, 3), ('D', 'October 24', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Operation "Desert Storm" was the war between:', null, 'Operation Desert Storm (January-February 1991) was the US-led coalition''s campaign to drive Iraqi forces out of Kuwait in the Gulf War.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-history'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'America and its allies against Iraq', true, 1), ('B', 'Iraq and Iran', false, 2), ('C', 'Shiite Iraqis and Northern Iraqis', false, 3), ('D', 'Iraq and the Kurds', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Oscar Awards" are given for excellence in the field of:', null, 'The Oscars (Academy Awards) are given by the Academy of Motion Picture Arts and Sciences for achievement in film.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-awards'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Film', true, 1), ('B', 'Journalism', false, 2), ('C', 'Sport', false, 3), ('D', 'Social Service', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first woman Chancellor of Germany is:', null, 'Angela Merkel became Germany''s first woman Chancellor in 2005 and served until 2021. Helen Clark was Prime Minister of New Zealand, Michelle Bachelet President of Chile and Eugenia Charles Prime Minister of Dominica.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-leaders'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Misprints corrected: ''Helen Clarke'' -> Helen Clark; ''Mary Eugene Charles'' -> Mary Eugenia Charles."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mary Eugenia Charles', false, 1), ('B', 'Helen Clark', false, 2), ('C', 'Angela Merkel', true, 3), ('D', 'Michelle Bachelet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the author of the ''Adventures of Tom Sawyer''?', null, 'The Adventures of Tom Sawyer (1876) was written by the American author Mark Twain (Samuel Clemens).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-literature'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alexander Dumas', false, 1), ('B', 'Charles Dickens', false, 2), ('C', 'Mark Twain', true, 3), ('D', 'Rudyard Kipling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The number of miners trapped for 68 days at the San Jose mine accident in Chile in August, 2010 was:', null, 'Thirty-three miners were trapped after the collapse of 5 August 2010 and all were rescued on 13-14 October 2010, after 69 days underground (often reported as 68-69 days).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-events'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '46', false, 1), ('B', '53', false, 2), ('C', '30', false, 3), ('D', '33', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Nobel Prize for physics for 2010 was awarded to:', null, 'Geim and Novoselov won the 2010 physics prize for their experiments on graphene. Option a won the 2010 economics prize, option b the 2010 chemistry prize and option c the 2010 medicine prize.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-awards'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'D19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Richard F Heck, Ei-ichi Negishi & Akira Suzuki', false, 1), ('B', 'Andre Geim & Konstantin Novoselov', true, 2), ('C', 'Peter A. Diamond, Dale T. Mortensen & Christopher A. Pissarides', false, 3), ('D', 'Robert G. Edwards', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'In his Coronation Address to the nation in November 2008, His Majesty King Jigme Khesar Namgyel Wangchuck pledged: "Throughout my reign I will never rule you as a King. I will protect you as a parent, care for you as a brother and serve you as a son."

Explain this pledge in your own words and discuss what it tells us about the role of the monarchy in Bhutan''s democracy. (10 marks)', 'In plain words, His Majesty promised that he would not use the throne to command or dominate the people. Instead he would be bound to them by three close family relationships:
- As a parent, he would protect the people - watching over their safety, the country''s sovereignty and their future, as a father or mother protects a child.
- As a brother, he would care for them - standing beside them as an equal companion, sharing their joys and hardships.
- As a son, he would serve them - working for them and respecting them, as a son serves and honours his parents.
The pledge therefore defines kingship not as power and privilege but as duty, care and service.

What it tells us about the monarchy in Bhutan''s democracy:
1. Since 2008 Bhutan has been a democratic constitutional monarchy. Political power is exercised by elected governments, and the King, as Head of State, stands above party politics as the symbol of unity of the nation.
2. The King is the protector of the Constitution, the nation''s sovereignty and security, and of the people''s well-being.
3. Through his Royal Prerogatives and initiatives - land kidu and other kidu, the De-suung programme, scholarships, relief during disasters and the COVID-19 pandemic, and long-term national visions - His Majesty has shown the pledge in practice, often travelling to the remotest villages himself.
4. The monarchy is a source of stability and continuity that supports democracy rather than competing with it; the Fourth King himself gave up absolute power to the people.

The pledge explains why the people of Bhutan regard the monarchy with deep trust and affection: it is a monarchy that serves rather than rules, and that sees the people''s happiness as its purpose.', null, '[{"point": "Meaning in own words: kingship not as power over people but as duty and service; three relationships - protector (parent), carer/ equal companion (brother), servant who works for and respects the people (son); ''give everything and keep nothing''", "marks": 4}, {"point": "Role of the monarchy in the democracy: Head of State and symbol of unity (Constitution Article 2); guardian of the Constitution, sovereignty and security; above party politics; Royal Prerogatives (kidu, land, citizenship, honours); Royal initiatives - kidu, De-suung, education and civil service reforms, Gelephu Mindfulness City; monarchy that handed power to the people", "marks": 4}, {"point": "Examples/ significance and conclusion", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-royal-addresses'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section C Question 3 of the 2010 paper (where His Majesty gave a Royal Address on 25 October 2010 in India and the quote ''Life is a marathon...'' - the venue and quote could not be confirmed on the web). Sources: Taipei Times, report on the coronation address (9 Nov 2008), https://www.taipeitimes.com/News/world/archives/2008/11/09/2003428149; Wikipedia, ''Jigme Khesar Namgyel Wangchuck'', https://en.wikipedia.org/wiki/Jigme_Khesar_Namgyel_Wangchuck"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3n', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C3n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C3n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C3n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C3n';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year did His Majesty Jigme Singye Wangchuck command the drafting of the Constitution of Bhutan?', null, 'In September 2001 the Fourth Druk Gyalpo commanded that a written Constitution be drafted; the Drafting Committee began work that year. The first draft was released in 2005 and the Constitution was adopted on 18 July 2008. In 1998 he devolved executive powers to an elected Council of Ministers.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 1 of the 2010 paper (same fact; flawed: options a and d were both ''2001''). Source: Wikipedia, ''Constitution of Bhutan'', https://en.wikipedia.org/wiki/Constitution_of_Bhutan"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2008', false, 1), ('B', '2005', false, 2), ('C', '1998', false, 3), ('D', '2001', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Buddha Dordenma statue at Kuenselphodrang, overlooking Thimphu valley, completed?', null, 'The giant seated Shakyamuni Buddha statue at Kuenselphodrang was completed in September 2015; it also commemorates the 60th birth anniversary of the Fourth Druk Gyalpo.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 2 of the 2010 paper (size of the statue ''being built'' - out of date and unclear: 169 ft / 51.5 m in many sources, 54 m / 177 ft on the Thimphu Thromde site). Sources: Wikipedia, ''Buddha Dordenma statue'', https://en.wikipedia.org/wiki/Buddha_Dordenma_statue; Thimphu Thromde, ''Buddha Dordenma'', https://thimphu.gov.bt/buddha-dordenma/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2015', true, 1), ('B', '2019', false, 2), ('C', '2008', false, 3), ('D', '2011', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s Under-19 women''s cricket team reached the final of the ACC Under-19 Women''s Championship held in Singapore in October 2010. Which team beat Bhutan in the final?', null, 'Nepal beat Bhutan by five wickets in the final on 12 October 2010; Bhutan had beaten Hong Kong in the semi-final, and Bhutan''s Devika Darjee was named bowler of the tournament.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-sports'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 3 of the 2010 paper (who was three times ''woman of the match'' - could not be confirmed). Sources: Hong Kong Cricket Association, ACC U-19 Women''s Championship 2010 results, https://i.imgci.com/db/ARCHIVE/2010-11/OTHERS/HKG_LOCAL/ACCU19WC2010.html; ESPNcricinfo, ''Bhutan find success on debut'', https://www.espncricinfo.com/women/content/story/382236.html"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Malaysia', false, 1), ('B', 'Thailand', false, 2), ('C', 'Hong Kong', false, 3), ('D', 'Nepal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The New Strategic Arms Reduction Treaty (New START) was signed by US President Barack Obama and Russian President Dmitry Medvedev in April 2010 in which city?', null, 'New START was signed at Prague Castle on 8 April 2010; it limited each side to 1,550 deployed strategic warheads. It entered into force in February 2011 and expired in February 2026.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-affairs'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 9 of the 2010 paper (by what fraction the two nations ''will reduce'' their stockpiles - unclear: about 30% below the 2002 ceiling; the treaty has since expired). Sources: US Air Force, ''President Obama, President Medvedev sign New START treaty'', https://www.af.mil/News/Article-Display/Article/117047/president-obama-president-medvedev-sign-new-start-treaty; Wikipedia, ''New START'', https://en.wikipedia.org/wiki/New_START"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Moscow', false, 1), ('B', 'Helsinki', false, 2), ('C', 'Prague', true, 3), ('D', 'Geneva', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of the Kingdom of Bhutan, the Lhengye Zhungtshog (Council of Ministers) is headed by:', null, 'Article 20 of the Constitution says the Lhengye Zhungtshog consists of the Ministers headed by the Prime Minister; the Druk Gyalpo is Head of State and the Speaker presides over the National Assembly.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 12 of the 2010 paper (which Cabinet session in October 2010 was held by video conference - could not be confirmed). Source: The Constitution of the Kingdom of Bhutan (2008), Article 20, https://www.nab.gov.bt/assets/templates/images/constitution-of-bhutan-2008.pdf"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Druk Gyalpo', false, 1), ('B', 'The Prime Minister', true, 2), ('C', 'The Speaker', false, 3), ('D', 'The Cabinet Secretary', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2010, which country overtook Japan to become the world''s second largest economy?', null, 'China''s nominal GDP passed Japan''s in 2010, making it the second largest economy after the United States (the full-year figures were confirmed in February 2011).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-economy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 14 of the 2010 paper (''The world''s second largest economy is'' - a figure that changes). Source: BBC News, ''China overtakes Japan as world''s second-biggest economy'' (14 Feb 2011), https://www.bbc.com/news/business-12427321"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'India', false, 1), ('B', 'Germany', false, 2), ('C', 'China', true, 3), ('D', 'the United Kingdom', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year did Bhutan host the Sixteenth SAARC Summit in Thimphu?', null, 'The 16th SAARC Summit was held in Thimphu on 28-29 April 2010, the Silver Jubilee year of SAARC; it was the first summit hosted by Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-regional-organisations'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 15 of the 2010 paper (''The present Chairperson of SAARC'' - out of date). Source: SAARC Secretariat, ''Summits'', https://www.saarc-sec.org/index.php/about-saarc/summits"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2016', false, 1), ('B', '2014', false, 2), ('C', '2010', true, 3), ('D', '2007', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Druk Neytshuel, which began publishing in August 2010, was Bhutan''s first private newspaper published in which language?', null, 'Druk Neytshuel was the first privately owned Dzongkha newspaper; its first issue came out on 29 August 2010. It closed in 2019 because of low readership and finances.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-media'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 18 of the 2010 paper (''the latest newspaper'' to start on 29 August 2010 - out of date). Sources: Himal Southasian, ''Bhutan media decline: Druk Neytshuel shut down'' (2019), https://www.himalmag.com/comment/bhutan-media-decline-druk-neytshuel-shut-down-mediafile-2019; ECOI, annual media freedom report on Bhutan (2010), https://www.ecoi.net/doc/201415"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dzongkha', true, 1), ('B', 'Nepali', false, 2), ('C', 'English', false, 3), ('D', 'Hindi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which session of Bhutan''s First Parliament began on 28 May 2010 and concluded on 14 July 2010?', null, 'The fifth session of the First Parliament ran from 28 May to 14 July 2010; it passed bills such as the Water Bill. The first session was in 2008 and two sessions were held each year.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-democracy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section D Question 20 of the 2010 paper (the session ''started on 25 May 2010'' - flawed date: Parliament''s records give 28 May). Sources: National Assembly of Bhutan, proceedings of the 5th session, https://parliament.bt/uploads/topics/17017671193667.pdf; Bhutan News Service, https://bhutannewsservice.org/?p=4178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2010, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The fourth session', false, 1), ('B', 'The fifth session', true, 2), ('C', 'The sixth session', false, 3), ('D', 'The third session', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;
