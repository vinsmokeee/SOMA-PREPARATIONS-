-- ME Paper II (General): BCSE 2019, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'case-study-and-comprehension', 'Case study and comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-democracy', 'General knowledge: Bhutan democracy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-history', 'General knowledge: Bhutan history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-monarchy', 'General knowledge: Bhutan monarchy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-india-relations', 'General knowledge: Bhutan-India relations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-constitution-of-bhutan', 'General knowledge: Constitution of Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-awards', 'General knowledge: awards' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-books', 'General knowledge: books' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-constitutions', 'General knowledge: constitutions' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-geography', 'General knowledge: geography' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-health', 'General knowledge: health' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-history', 'General knowledge: history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-people', 'General knowledge: people' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-science', 'General knowledge: science' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world', 'General knowledge: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-economy', 'General knowledge: world economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-democracy-and-tolerance', 'Subjective: democracy and tolerance' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-family-and-career', 'Subjective: family and career' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-personal-qualities', 'Subjective: personal qualities' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-technology-and-society', 'Subjective: technology and society' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-gender-equality', 'Topical issues: gender equality' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-human-trafficking', 'Topical issues: human trafficking' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-social-media-and-lifestyle', 'Topical issues: social media and lifestyle' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-sustainable-urbanisation', 'Topical issues: sustainable urbanisation' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

Amazon deforestation is driven by criminal networks, report finds.

Dom Phillips in Rio de Janeiro, Tue 17 Sep 2019 (The Guardian, International Edition)

Criminals threaten and attack government officials, forest defenders and indigenous people, Human Rights Watch finds.

Deforestation in the Brazilian Amazon is a lucrative business largely driven by criminal networks that threaten and attack government officials, forest defenders and indigenous people who try to stop them, according to a new report by Human Rights Watch.

Rainforest Mafias concludes that Brazil''s failure to police these gangs threatens its abilities to meet its commitments under the Paris climate deal - such as eliminating illegal deforestation by 2030. It was published a week before the UN Climate Action Summit.

Ricardo Salles, Brazil''s environment minister in the government of far-right president Jair Bolsonaro, has argued that poverty drives degradation, and that development of the Amazon will help stop deforestation.

But the report''s author, Cesar Muñoz Acebes, argues that Amazon needs to be better policed.

"As long as you have this level of violence, lawlessness and impunity for the crimes committed by these criminal groups it will be impossible for Brazil to rein in deforestation," he said. "These criminal networks will attack anyone who stands in their way."

The report documents 28 killings in which it found evidence that "those responsible were engaged in illegal deforestation and saw their victims as obstacles".

Victims included indigenous people, forest residents and environmental agents, and only two cases went to trial. It cites "serious flaws" in investigations of six killings. More than 300 killings were counted by the Pastoral Land Commission, a not-for-profit group connected to the Catholic Church, over the last decade in the Amazon, of which just 14 went to trial.

Officials and environmentalists told the Guardian that the report echoed their experiences working in the Amazon.

"There is a lack of people, a lack of resources, a lack of logistics and a lack of will," said Antonio de Oliveira, a retired federal police officer previously seconded to indigenous agency Funai. He worked with the Guardians, a brigade of Guajajara indigenous people who forcibly expelled loggers from their heavily depleted Araribóia reserve in Maranhão state on the east of the Amazon.

Oliveira received several death threats and came under fire from loggers during one operation, when an environment agency official sitting next to him was hit in the arm. Nobody was jailed.

He agreed with the report''s assertion that illegal loggers have become more brazen since Bolsonaro launched a strong series of attacks on environmental agencies for levying fines and destroying loggers'' equipment, and promised to develop protected environment areas.

"The situation has got worse," he said. "There is a sort of encouragement to people to enter, to invade."

Paulo Bonavigo, president of Ecoporé, a not-for-profit group in Rondônia working on sustainable forest projects, said loggers operate freely in one protected area his group monitors. "There are lookouts, there is a radio network. These guys are organised," he said.

Speaking anonymously because environment agencies officials are banned from talking to the media, an employee from the Chico Mendes Institute who worked in Pará state said the men working on illegal deforestation and mining in the forest are badly paid, poorly educated and exploited by rich bosses. "Deforestation is not exactly slave work but it is not far off."

Bolsonaro has promised "zero tolerance" of environmental crime. But he and his ministers also called international concern over the Amazon an attack on Brazilian sovereignty, rubbished official government data as lies, and said they will counter deforestation by developing the Amazon.

Many involved in land grabbing, illegal mining and deforestation in protected areas voted for Bolsonaro - including a group of gold miners who recently blocked an Amazon highway recently and called on him for support after a recent crackdown by environmental agencies.

On Friday the foreign minister, Ernesto Araújo, and the US secretary of state, Mike Pompeo, agreed to promote private sector development in the Amazon and announced a $100m biodiversity conservation fund led by private sectors.

The same day, the finance minister, Paulo Guedes, told foreign reporters that "there is still a precarious scientific basis" to climate change science. "We will sustainably develop the Amazon," Guedes said.

Question 1
The lucrative business of deforestation in the Brazilian Amazon seems to have criminal shades to it. Contrast the criminal acts mentioned in the passage with the treatment of the environment in Bhutan. (10 marks)', 'The passage describes deforestation in the Brazilian Amazon as a lucrative business run by criminal networks. These gangs carry out illegal logging, land grabbing and illegal mining in protected areas, and they threaten, attack and even kill those who try to stop them - government officials, forest defenders and indigenous people. Human Rights Watch documented 28 such killings, and more than 300 killings were counted over a decade, yet only a handful went to trial. The gangs are organised, with lookouts and radio networks, and they exploit poorly paid, poorly educated workers. Impunity and weak policing encourage them.

Bhutan presents a sharp contrast. Conservation is written into the Constitution: Article 5 requires that a minimum of 60 percent of the land remain under forest for all time, and today about 71 percent is forested. Every Bhutanese is a trustee of the country''s natural resources. More than half of the country is protected as national parks, wildlife sanctuaries and biological corridors, and the Forest and Nature Conservation Act regulates timber use. Environmental conservation is one of the pillars of Gross National Happiness, and Bhutan is carbon negative. Forest crimes do occur (illegal felling, poaching), but they are small-scale and are prosecuted by the Department of Forests and the courts. Communities manage community forests, and Buddhist respect for all life reinforces protection.

In short, in the Amazon forests are treated as loot for criminals, while in Bhutan they are a national heritage protected by law, policy and culture.', null, '[{"point": "Criminal acts in the passage: organised illegal logging/ land grabbing/ illegal mining; threats, attacks and 28 documented killings of officials, forest defenders and indigenous people; lookouts and radio networks; exploitation of poor workers; impunity (few trials)", "marks": 4}, {"point": "Bhutan''s treatment of the environment: Constitution Article 5 - at least 60% forest cover for all time (about 71% now); every citizen a trustee; protected areas and biological corridors (over half the country); Forest and Nature Conservation Act; carbon neutral/ negative; conservation is a GNH pillar", "marks": 4}, {"point": "Clear contrast (lawlessness and profit vs. rule of law, community and religious respect for nature) and a conclusion", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2019b2-a', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

Amazon deforestation is driven by criminal networks, report finds.

Dom Phillips in Rio de Janeiro, Tue 17 Sep 2019 (The Guardian, International Edition)

Criminals threaten and attack government officials, forest defenders and indigenous people, Human Rights Watch finds.

Deforestation in the Brazilian Amazon is a lucrative business largely driven by criminal networks that threaten and attack government officials, forest defenders and indigenous people who try to stop them, according to a new report by Human Rights Watch.

Rainforest Mafias concludes that Brazil''s failure to police these gangs threatens its abilities to meet its commitments under the Paris climate deal - such as eliminating illegal deforestation by 2030. It was published a week before the UN Climate Action Summit.

Ricardo Salles, Brazil''s environment minister in the government of far-right president Jair Bolsonaro, has argued that poverty drives degradation, and that development of the Amazon will help stop deforestation.

But the report''s author, Cesar Muñoz Acebes, argues that Amazon needs to be better policed.

"As long as you have this level of violence, lawlessness and impunity for the crimes committed by these criminal groups it will be impossible for Brazil to rein in deforestation," he said. "These criminal networks will attack anyone who stands in their way."

The report documents 28 killings in which it found evidence that "those responsible were engaged in illegal deforestation and saw their victims as obstacles".

Victims included indigenous people, forest residents and environmental agents, and only two cases went to trial. It cites "serious flaws" in investigations of six killings. More than 300 killings were counted by the Pastoral Land Commission, a not-for-profit group connected to the Catholic Church, over the last decade in the Amazon, of which just 14 went to trial.

Officials and environmentalists told the Guardian that the report echoed their experiences working in the Amazon.

"There is a lack of people, a lack of resources, a lack of logistics and a lack of will," said Antonio de Oliveira, a retired federal police officer previously seconded to indigenous agency Funai. He worked with the Guardians, a brigade of Guajajara indigenous people who forcibly expelled loggers from their heavily depleted Araribóia reserve in Maranhão state on the east of the Amazon.

Oliveira received several death threats and came under fire from loggers during one operation, when an environment agency official sitting next to him was hit in the arm. Nobody was jailed.

He agreed with the report''s assertion that illegal loggers have become more brazen since Bolsonaro launched a strong series of attacks on environmental agencies for levying fines and destroying loggers'' equipment, and promised to develop protected environment areas.

"The situation has got worse," he said. "There is a sort of encouragement to people to enter, to invade."

Paulo Bonavigo, president of Ecoporé, a not-for-profit group in Rondônia working on sustainable forest projects, said loggers operate freely in one protected area his group monitors. "There are lookouts, there is a radio network. These guys are organised," he said.

Speaking anonymously because environment agencies officials are banned from talking to the media, an employee from the Chico Mendes Institute who worked in Pará state said the men working on illegal deforestation and mining in the forest are badly paid, poorly educated and exploited by rich bosses. "Deforestation is not exactly slave work but it is not far off."

Bolsonaro has promised "zero tolerance" of environmental crime. But he and his ministers also called international concern over the Amazon an attack on Brazilian sovereignty, rubbished official government data as lies, and said they will counter deforestation by developing the Amazon.

Many involved in land grabbing, illegal mining and deforestation in protected areas voted for Bolsonaro - including a group of gold miners who recently blocked an Amazon highway recently and called on him for support after a recent crackdown by environmental agencies.

On Friday the foreign minister, Ernesto Araújo, and the US secretary of state, Mike Pompeo, agreed to promote private sector development in the Amazon and announced a $100m biodiversity conservation fund led by private sectors.

The same day, the finance minister, Paulo Guedes, told foreign reporters that "there is still a precarious scientific basis" to climate change science. "We will sustainably develop the Amazon," Guedes said.

Question 2
"There is a sort of encouragement to people to enter, to invade." What does this actually refer to? Support this reference with arguments given in the passage. (10 marks)', 'The statement, made by retired federal police officer Antonio de Oliveira, refers to the way the attitude and policies of President Bolsonaro''s government indirectly encourage illegal loggers, land grabbers and miners to enter and invade the protected areas and indigenous reserves of the Amazon. It does not mean an open invitation; it means the signals from the top make criminals feel they can act without fear.

The passage gives several arguments to support this:
1. Bolsonaro launched a series of attacks on the environmental agencies for levying fines and destroying loggers'' equipment - the very tools used to stop illegal logging. Loggers therefore became "more brazen".
2. He promised to develop the protected environment areas, suggesting they would be opened up.
3. He and his ministers called international concern over the Amazon an attack on Brazil''s sovereignty, rubbished official deforestation data as lies, and the finance minister questioned the science of climate change.
4. Many land grabbers, illegal miners and loggers voted for Bolsonaro; gold miners blocked a highway and called on him for support after a crackdown.
5. Loggers now operate freely in protected areas with lookouts and radio networks, and environment officials are banned from speaking to the media.

Together these show that, despite the promise of "zero tolerance", the government''s words and actions have weakened enforcement and encouraged invasion of the forest.', null, '[{"point": "Meaning: the government''s attitude and words make illegal loggers, land grabbers and miners feel free to enter and invade protected forests and indigenous reserves", "marks": 3}, {"point": "Support: Bolsonaro attacked environmental agencies for fining loggers and destroying their equipment; promised to develop protected areas; loggers became more brazen (''the situation has got worse'')", "marks": 4}, {"point": "Further support: government called international concern an attack on sovereignty, called official data lies, plans to ''develop'' the Amazon; miners and land grabbers voted for him and asked for his support; loggers operate freely and organised; officials banned from speaking", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2019b2-a', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

Amazon deforestation is driven by criminal networks, report finds.

Dom Phillips in Rio de Janeiro, Tue 17 Sep 2019 (The Guardian, International Edition)

Criminals threaten and attack government officials, forest defenders and indigenous people, Human Rights Watch finds.

Deforestation in the Brazilian Amazon is a lucrative business largely driven by criminal networks that threaten and attack government officials, forest defenders and indigenous people who try to stop them, according to a new report by Human Rights Watch.

Rainforest Mafias concludes that Brazil''s failure to police these gangs threatens its abilities to meet its commitments under the Paris climate deal - such as eliminating illegal deforestation by 2030. It was published a week before the UN Climate Action Summit.

Ricardo Salles, Brazil''s environment minister in the government of far-right president Jair Bolsonaro, has argued that poverty drives degradation, and that development of the Amazon will help stop deforestation.

But the report''s author, Cesar Muñoz Acebes, argues that Amazon needs to be better policed.

"As long as you have this level of violence, lawlessness and impunity for the crimes committed by these criminal groups it will be impossible for Brazil to rein in deforestation," he said. "These criminal networks will attack anyone who stands in their way."

The report documents 28 killings in which it found evidence that "those responsible were engaged in illegal deforestation and saw their victims as obstacles".

Victims included indigenous people, forest residents and environmental agents, and only two cases went to trial. It cites "serious flaws" in investigations of six killings. More than 300 killings were counted by the Pastoral Land Commission, a not-for-profit group connected to the Catholic Church, over the last decade in the Amazon, of which just 14 went to trial.

Officials and environmentalists told the Guardian that the report echoed their experiences working in the Amazon.

"There is a lack of people, a lack of resources, a lack of logistics and a lack of will," said Antonio de Oliveira, a retired federal police officer previously seconded to indigenous agency Funai. He worked with the Guardians, a brigade of Guajajara indigenous people who forcibly expelled loggers from their heavily depleted Araribóia reserve in Maranhão state on the east of the Amazon.

Oliveira received several death threats and came under fire from loggers during one operation, when an environment agency official sitting next to him was hit in the arm. Nobody was jailed.

He agreed with the report''s assertion that illegal loggers have become more brazen since Bolsonaro launched a strong series of attacks on environmental agencies for levying fines and destroying loggers'' equipment, and promised to develop protected environment areas.

"The situation has got worse," he said. "There is a sort of encouragement to people to enter, to invade."

Paulo Bonavigo, president of Ecoporé, a not-for-profit group in Rondônia working on sustainable forest projects, said loggers operate freely in one protected area his group monitors. "There are lookouts, there is a radio network. These guys are organised," he said.

Speaking anonymously because environment agencies officials are banned from talking to the media, an employee from the Chico Mendes Institute who worked in Pará state said the men working on illegal deforestation and mining in the forest are badly paid, poorly educated and exploited by rich bosses. "Deforestation is not exactly slave work but it is not far off."

Bolsonaro has promised "zero tolerance" of environmental crime. But he and his ministers also called international concern over the Amazon an attack on Brazilian sovereignty, rubbished official government data as lies, and said they will counter deforestation by developing the Amazon.

Many involved in land grabbing, illegal mining and deforestation in protected areas voted for Bolsonaro - including a group of gold miners who recently blocked an Amazon highway recently and called on him for support after a recent crackdown by environmental agencies.

On Friday the foreign minister, Ernesto Araújo, and the US secretary of state, Mike Pompeo, agreed to promote private sector development in the Amazon and announced a $100m biodiversity conservation fund led by private sectors.

The same day, the finance minister, Paulo Guedes, told foreign reporters that "there is still a precarious scientific basis" to climate change science. "We will sustainably develop the Amazon," Guedes said.

Question 3
The report cites "serious flaws" in taking offenders to trial. What are some of the reasons mentioned to support the report''s claim? (10 marks)', 'The Human Rights Watch report "Rainforest Mafias" says that crimes linked to illegal deforestation are rarely punished. The passage gives the following evidence and reasons.

Evidence of the flaws:
- Of the 28 killings documented by the report, only two cases went to trial, and there were "serious flaws" in the investigations of six killings.
- The Pastoral Land Commission counted more than 300 killings in the Amazon over the last decade, of which just 14 went to trial.
- Antonio de Oliveira received death threats and came under fire from loggers; an official next to him was shot in the arm, yet nobody was jailed.

Reasons for the failure:
1. Weak policing - in Oliveira''s words there is "a lack of people, a lack of resources, a lack of logistics and a lack of will".
2. Violence, lawlessness and impunity - the criminal networks are organised (lookouts, radio networks) and "will attack anyone who stands in their way", so witnesses and officials are intimidated.
3. Political attitude - the government attacked environmental agencies for fining loggers, rubbished official data and treated foreign concern as an attack on sovereignty, which weakened enforcement and investigations.
4. Officials are banned from speaking to the media, so abuses are not exposed.
5. The labourers are poor and exploited while the rich bosses behind them stay hidden, making it hard to reach those truly responsible.

These reasons explain why offenders are seldom brought to trial and why deforestation continues.', null, '[{"point": "Evidence of the flaws: of 28 documented killings only two went to trial; ''serious flaws'' in investigations of six killings; over 300 killings in a decade (Pastoral Land Commission), just 14 tried; Oliveira shot at, nobody jailed", "marks": 4}, {"point": "Reasons: lack of people, resources, logistics and will in policing; violence, lawlessness and impunity of organised criminal networks who attack anyone in their way", "marks": 3}, {"point": "Reasons: weakened environmental agencies and political attacks on them, officials banned from speaking, government denial of data/ protection of supporters; poor workers used while rich bosses escape", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2019b2-a', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

Amazon deforestation is driven by criminal networks, report finds.

Dom Phillips in Rio de Janeiro, Tue 17 Sep 2019 (The Guardian, International Edition)

Criminals threaten and attack government officials, forest defenders and indigenous people, Human Rights Watch finds.

Deforestation in the Brazilian Amazon is a lucrative business largely driven by criminal networks that threaten and attack government officials, forest defenders and indigenous people who try to stop them, according to a new report by Human Rights Watch.

Rainforest Mafias concludes that Brazil''s failure to police these gangs threatens its abilities to meet its commitments under the Paris climate deal - such as eliminating illegal deforestation by 2030. It was published a week before the UN Climate Action Summit.

Ricardo Salles, Brazil''s environment minister in the government of far-right president Jair Bolsonaro, has argued that poverty drives degradation, and that development of the Amazon will help stop deforestation.

But the report''s author, Cesar Muñoz Acebes, argues that Amazon needs to be better policed.

"As long as you have this level of violence, lawlessness and impunity for the crimes committed by these criminal groups it will be impossible for Brazil to rein in deforestation," he said. "These criminal networks will attack anyone who stands in their way."

The report documents 28 killings in which it found evidence that "those responsible were engaged in illegal deforestation and saw their victims as obstacles".

Victims included indigenous people, forest residents and environmental agents, and only two cases went to trial. It cites "serious flaws" in investigations of six killings. More than 300 killings were counted by the Pastoral Land Commission, a not-for-profit group connected to the Catholic Church, over the last decade in the Amazon, of which just 14 went to trial.

Officials and environmentalists told the Guardian that the report echoed their experiences working in the Amazon.

"There is a lack of people, a lack of resources, a lack of logistics and a lack of will," said Antonio de Oliveira, a retired federal police officer previously seconded to indigenous agency Funai. He worked with the Guardians, a brigade of Guajajara indigenous people who forcibly expelled loggers from their heavily depleted Araribóia reserve in Maranhão state on the east of the Amazon.

Oliveira received several death threats and came under fire from loggers during one operation, when an environment agency official sitting next to him was hit in the arm. Nobody was jailed.

He agreed with the report''s assertion that illegal loggers have become more brazen since Bolsonaro launched a strong series of attacks on environmental agencies for levying fines and destroying loggers'' equipment, and promised to develop protected environment areas.

"The situation has got worse," he said. "There is a sort of encouragement to people to enter, to invade."

Paulo Bonavigo, president of Ecoporé, a not-for-profit group in Rondônia working on sustainable forest projects, said loggers operate freely in one protected area his group monitors. "There are lookouts, there is a radio network. These guys are organised," he said.

Speaking anonymously because environment agencies officials are banned from talking to the media, an employee from the Chico Mendes Institute who worked in Pará state said the men working on illegal deforestation and mining in the forest are badly paid, poorly educated and exploited by rich bosses. "Deforestation is not exactly slave work but it is not far off."

Bolsonaro has promised "zero tolerance" of environmental crime. But he and his ministers also called international concern over the Amazon an attack on Brazilian sovereignty, rubbished official government data as lies, and said they will counter deforestation by developing the Amazon.

Many involved in land grabbing, illegal mining and deforestation in protected areas voted for Bolsonaro - including a group of gold miners who recently blocked an Amazon highway recently and called on him for support after a recent crackdown by environmental agencies.

On Friday the foreign minister, Ernesto Araújo, and the US secretary of state, Mike Pompeo, agreed to promote private sector development in the Amazon and announced a $100m biodiversity conservation fund led by private sectors.

The same day, the finance minister, Paulo Guedes, told foreign reporters that "there is still a precarious scientific basis" to climate change science. "We will sustainably develop the Amazon," Guedes said.

Question 4
Several reasons for the inefficiency of the Brazilian government are discussed in the passage with regard to the deforestation problem in the Brazilian Amazon. Compare the inefficiencies of the Brazilian government cited in the passage with the efficient use of forest resources in Bhutan. (10 marks)', 'Inefficiencies of the Brazilian government in the passage:
1. Failure to police the criminal gangs, which threatens Brazil''s ability to meet its Paris commitment of ending illegal deforestation by 2030.
2. A lack of people, resources, logistics and political will, so offenders go free.
3. The government attacked its own environmental agencies for fining loggers and destroying their equipment.
4. Ministers denied official data, questioned climate science and saw development of the Amazon as the answer, while officials were banned from speaking.
5. Supporters involved in land grabbing and illegal mining expect protection, so enforcement is weak.

Bhutan''s efficient use of forest resources:
1. Strong commitment: the Constitution requires at least 60 percent forest cover for all time; forest cover is about 71 percent.
2. Strong institutions and laws: the Department of Forests and Park Services, the Forest and Nature Conservation Act and rules, and a network of protected areas and biological corridors covering over half the country.
3. Sustainable and fair use: timber is harvested under management plans, supplied through the Natural Resources Development Corporation, and rural people receive subsidised timber; community forests give villagers ownership and responsibility.
4. Forests support hydropower, tourism and carbon neutrality; initiatives such as Bhutan for Life fund protected areas.

Comparison: Brazil shows how weak will and development at any cost let criminals destroy forests, whereas Bhutan shows that clear law, political will, community involvement and the values of GNH allow a country to use its forests while keeping them. Bhutan must still guard against illegal logging, sand and stone extraction and pressure from development.', null, '[{"point": "Brazil''s inefficiencies from the passage: failure to police criminal gangs; lack of people, resources, logistics and will; attacks on environmental agencies; denial of data and climate science; development-first view; impunity; risk to Paris commitments", "marks": 4}, {"point": "Bhutan''s efficient use: constitutional 60% forest cover; Department of Forests and Park Services, protected areas and corridors; Forest and Nature Conservation Act and rules; community forests; regulated timber through NRDCL and subsidised rural timber; sustainable hydropower; payment for environmental services/ Bhutan for Life; carbon negative", "marks": 4}, {"point": "Comparison and conclusion (political will and GNH vs. development at any cost; lessons)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2019b2-a', 4, null, null, null, null)
  returning id
)
insert into me_q select 'A4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'A4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The gender issue in Bhutan seems to have lost its push in the recent times. Have the Bhutanese population gone back to the perception of, "Women will never be equal to men in the workplace"? Discuss the perception in the light of what is happening today in Bhutan. (10 marks)', 'Bhutan has not gone back to the old belief that women can never be equal to men at work, but some of the momentum for gender equality has slowed and real gaps remain.

Signs of progress: the Constitution guarantees equality and non-discrimination, and the Labour and Employment Act and Bhutan Civil Service Rules give equal pay and opportunity. Women now make up a large share of civil servants, teachers, nurses and doctors; girls'' enrolment equals or exceeds boys'' in school; and women run many businesses. Women have served as ministers, dzongdas, judges and heads of agencies, and maternity leave has been extended to six months, helping working mothers.

Remaining gaps: women are still under-represented in Parliament and in local government, and few hold executive and board positions. Female labour-force participation is lower than men''s (the 2017 Census shows 52 percent against 73 percent), and female youth unemployment is higher. Women carry most unpaid household and care work, and stereotypes that leadership is a man''s job or that some work is unsuitable for women persist, especially in rural areas.

What is needed: implementation of the National Gender Equality Policy, support from the National Commission for Women and Children, childcare facilities at workplaces, flexible work, mentoring and leadership training for women, and continued public awareness.

So the perception has not returned in law or policy, but attitudes and structures still hold women back; the "push" must be renewed.', null, '[{"point": "Position stated: overall Bhutan has not gone back - legal equality (Constitution, Labour Act, Civil Service Rules), women in civil service, business, professions; examples", "marks": 3}, {"point": "Evidence of remaining gaps: few women in Parliament and local government, few in executive/ senior positions, lower labour-force participation and higher female youth unemployment, unpaid care work, stereotypes", "marks": 4}, {"point": "Measures and balanced conclusion (NCWC, gender policy, childcare/ maternity leave, quotas debate, education, changing attitudes)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-gender-equality'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Artificial intelligence seems to be taking over everything from the human minds. Starting from a simple spelling of a simple word to great Buddhist ideas are now discussed on Facebook and other social media. All one has to do is open his or her smart phone and boom, whatever one wants to know is right there staring at one''s face. Discuss how social media has changed the lifestyle of the urban Bhutanese. (10 marks)', 'Social media has changed daily life in Bhutan''s towns more than almost any other development of the last decade.

Positive changes:
- Information is instant: news, government notices and even Dharma teachings reach people through Facebook, WeChat and YouTube.
- Communication is easy and cheap: families keep in touch with relatives in villages and abroad.
- New livelihoods: young people sell clothes, food and crafts online, advertise services and use mobile banking such as mBoB.
- Civic life: citizens discuss policy, raise funds for the sick and join awareness campaigns, and leaders communicate directly with the public.

Negative changes:
- Many people, especially youth, spend hours on their phones; face-to-face family time and community gatherings have declined.
- Sedentary habits contribute to poor health, poor sleep and weak concentration.
- Rumours and false information spread quickly; cyberbullying, online fraud and misuse of private pictures have increased.
- Constant comparison encourages consumerism, debt and low self-esteem.
- Reading of books and use of Dzongkha decline, and quick answers replace deep thinking.

Conclusion: social media is a tool; whether it improves the urban lifestyle depends on how it is used. Digital literacy in schools, responsible use by parents and leaders, and enforcement of laws such as the Information, Communications and Media Act can help Bhutanese enjoy its benefits while protecting their wellbeing and values.', null, '[{"point": "Positive changes: instant information and news, communication with family and abroad, online business and marketing, mobile banking and services, awareness campaigns, learning, civic participation", "marks": 4}, {"point": "Negative changes: addiction and less face-to-face time, sedentary life and health problems, misinformation and rumours, cyberbullying and online fraud, consumerism and comparison, erosion of reading and of traditional values/ language", "marks": 4}, {"point": "Balanced conclusion with suggestions (digital literacy, mindful use, regulation)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-social-media-and-lifestyle'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Sustainable urban living without the use of excessive natural resources must be our future. Do the government policies reflect this urgency? (10 marks)', 'Sustainable urban living means towns that meet people''s needs while using less land, water, energy and materials and producing less waste. Bhutan''s policies reflect this goal in many ways, but implementation does not yet match the urgency.

Policies that reflect the goal:
- The Constitution and the National Environment Protection Act commit the country to conservation and carbon neutrality, and every policy is screened against GNH.
- Urban plans such as the Thimphu Structure Plan set aside green areas and promote compact neighbourhoods ("urban villages").
- Bhutan Green Building Design Guidelines and energy-efficiency programmes encourage sustainable construction.
- Electric vehicles and taxis have been promoted, city bus services improved, and vehicle import taxes kept high.
- The Waste Prevention and Management Act, the plastic ban and waste segregation campaigns address urban waste.

Gaps:
- Towns such as Thimphu and Phuentsholing are growing fast through rural-urban migration, with congestion, rising car numbers and air pollution.
- Waste collection, sewage treatment and drinking-water supply often fall short, especially in winter.
- Buildings come up on steep slopes, river banks and wetlands, and enforcement of plans and rules is weak.
- Plastic and waste rules are not followed consistently.

Judgement: the policies point in the right direction, but they need stronger enforcement, better public transport, investment in waste and water infrastructure, balanced regional development to reduce migration, and citizens'' own commitment to reduce, reuse and recycle.', null, '[{"point": "Policies that reflect it: Constitution and environment laws, Thimphu Structure Plan and green/ open space, Bhutan Green Building Guidelines, electric vehicle and public transport projects, waste management (Waste Prevention and Management Act, plastic ban), water and energy efficiency, carbon neutrality, GNH screening", "marks": 4}, {"point": "Gaps showing lack of urgency: rapid unplanned growth, traffic and car imports, waste and sewage problems, water shortages, construction on wetlands/ slopes, weak enforcement", "marks": 4}, {"point": "Own judgement and recommendations", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-sustainable-urbanisation'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The buying and selling of humans like a commodity is a lingering stain on the conscience of humanity. But perhaps the most disturbing aspect of human trafficking is that a significant percentage of trafficked people end up working in first world countries for extremely low wages in unacceptable working conditions. How can this be allowed to happen in the supposedly civilized world? (10 marks)', 'Human trafficking - recruiting, moving or holding people by force, fraud or coercion to exploit them - continues even in rich democracies because both strong demand and deep vulnerability exist, and enforcement does not keep up.

Why it is allowed to happen:
1. Demand for cheap labour: agriculture, construction, domestic work, factories and the sex industry in developed countries profit from workers who can be paid little. Long supply chains let companies and consumers ignore how goods are produced.
2. Irregular migration status: trafficked workers often have no legal papers, so they fear the police and deportation more than their exploiters, and rarely complain.
3. Weak enforcement and corruption: labour inspections are limited, penalties are light and some officials are bribed. Traffickers operate as organised international networks and now recruit online.
4. Vulnerability in origin countries: poverty, unemployment, conflict and lack of awareness push people to accept false job offers; debt to recruiters keeps them in bondage.

What should be done:
- Full implementation of the UN Palermo Protocol, with severe punishment for traffickers and those who knowingly use trafficked labour.
- Supply-chain laws requiring companies to check for forced labour; consumer awareness.
- Protection, shelter and legal status for victims, so they can report without fear.
- Cooperation among countries of origin, transit and destination.

Bhutan is not untouched: there have been cases of Bhutanese youth exploited through overseas employment schemes. Bhutan''s Penal Code criminalises trafficking, and safe, regulated overseas employment and awareness are needed to protect our citizens. A "civilised world" must prove it by refusing to profit from human misery.', null, '[{"point": "Why it happens - demand side: demand for cheap labour and services, complex supply chains, consumers and businesses ignoring conditions, corruption, weak labour inspection, migrants'' irregular status", "marks": 4}, {"point": "Why it happens - supply side: poverty, unemployment, conflict, lack of awareness, debt bondage, false recruitment agents; traffickers'' organised networks and online recruitment", "marks": 3}, {"point": "What must be done (Palermo Protocol, laws, cross-border cooperation, victim protection, supply-chain checks, awareness) with a Bhutan link (Penal Code, overseas employment cases, safe migration)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-human-trafficking'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'As democracy sets its foothold on Bhutan, many feel that the ugly sides of democracy have also started to take a toll on the mentality of the Bhutanese. Can the Bhutanese become more tolerant and accept diversity regarding race, religion and political views as people belonging to what the world refers to as a GNH Kingdom? (10 marks)', 'Since the first parliamentary elections in 2008, democracy has strengthened Bhutan''s governance, but it has also shown some "ugly sides": divisions along party lines in families and villages, mudslinging and false rumours on social media during campaigns, occasional regional or ethnic appeals, and intolerance towards people who hold different political views. These trends worry many Bhutanese.

Yet I believe the Bhutanese can become more tolerant and accept diversity, because strong foundations exist:
- The Constitution guarantees equality before the law, freedom of thought, conscience and religion, and forbids discrimination on grounds of race, sex, language, religion or politics. Spiritual heritage is promoted while the State protects all faiths.
- Gross National Happiness values harmony, community vitality and good governance; tolerance is part of being a GNH society.
- Buddhist values of compassion, patience and interdependence, shared by most citizens, teach respect for others.
- Our Kings have repeatedly reminded the people that we are "one nation, one people" and that elections must not divide us.

How to strengthen tolerance:
1. Civic education in schools and communities on democratic values and respectful debate.
2. Responsible use of media and social media, with action against hate speech and false information.
3. Firm enforcement of the Election Commission''s rules on fair campaigning, and parties that reconcile after elections.
4. Inclusive policies that give every region and group a fair share of development.

Democracy does not have to divide us. If every citizen sees differences of opinion as normal and puts the Tsawa Sum first, Bhutan can show the world a tolerant democracy worthy of the name GNH Kingdom.', null, '[{"point": "''Ugly sides'' identified: party polarisation and divisions in families and villages, mudslinging and misuse of social media during elections, regionalism, intolerance of different views", "marks": 3}, {"point": "Yes, Bhutanese can become more tolerant - foundations: Constitution (equality, freedom of thought and religion, Article 3 and 7), GNH values, Buddhist compassion, leadership of the Kings, ''One Nation, One People''", "marks": 4}, {"point": "How: civic education, responsible media and social media use, ECB rules on campaigns, respect after elections, inclusive policies; conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-democracy-and-tolerance'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'You can''t have a happy family life and a successful career at the same time. What are your arguments for and against this concept? (10 marks)', 'Arguments for the statement:
- A successful career often demands long hours, overtime, frequent travel and transfers to remote places; this leaves little time for spouse and children.
- Stress and tiredness from work can be carried home, leading to quarrels and neglect.
- Parents may miss important moments in their children''s lives, and children may be left with relatives or maids.
- In Bhutan, transfers sometimes separate couples for years, and women especially struggle because they still carry most household responsibilities.
- At some point everyone must choose between a promotion or training abroad and staying with the family.

Arguments against the statement:
- Many people do have both: with good planning, time management and clear priorities, work and family can support each other.
- A happy, stable family gives the emotional strength, confidence and motivation that help a person succeed at work.
- Supportive spouses, extended families and shared household duties make balance possible.
- Policies help: six months'' maternity leave, paternity leave, flexible working hours and childcare centres at some workplaces.
- Success should not be measured only by position and money; a career that leaves no time for family is not truly successful.

Conclusion: balancing family and career is difficult and sometimes requires sacrifice, but it is not impossible. I believe that with clear values, mutual support at home and family-friendly workplaces, a person can have a happy family life and a meaningful career at the same time.', null, '[{"point": "Arguments for: long working hours, transfers and travel, competing demands of time, stress carried home, missing children''s important moments, especially hard for women", "marks": 4}, {"point": "Arguments against: balance is possible through planning, priorities, support of spouse and family, flexible work/ maternity and paternity leave, a stable family helps career success; examples", "marks": 4}, {"point": "Personal conclusion", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-family-and-career'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Surviving today has become an uphill task. What personal qualities do you have that help you deal with conflict, challenge, and adversity? (10 marks)', '(Sample answer - candidates write about their own qualities and experiences.)

Life today brings competition for jobs, financial pressure and conflicts at home and work. Several personal qualities help me face these challenges.

1. Patience and self-control: when a conflict arises, I try not to react in anger. In my college hostel, a disagreement between roommates over cleaning duties became heated; I waited until everyone had calmed down, listened to each side and suggested a rota. Patience prevented a small quarrel from becoming a lasting break.

2. Perseverance and resilience: I did not get the results I wanted in my first attempt at an important examination. Instead of giving up, I studied my weak areas, made a timetable and tried again. I learned that failure is a lesson, not an end.

3. Good communication and empathy: I try to understand the feelings and needs of others before judging. As a volunteer during a community programme, I helped settle a dispute among villagers over water sharing by listening to each household and proposing a fair schedule.

4. A positive attitude and faith in my values: our Buddhist teachings remind me that difficulties are impermanent. Meditation, prayer and the support of my family keep me calm and hopeful.

5. Adaptability: I am willing to learn new skills and adjust to new places and people.

These qualities - patience, perseverance, empathy, positivity and adaptability - help me turn problems into opportunities, and I believe they will make me a reliable civil servant who can serve the people even in difficult situations.', null, '[{"point": "At least three relevant qualities clearly named (e.g. patience and self-control, resilience/ perseverance, positive attitude, communication and listening, problem solving, empathy, adaptability, faith/ values)", "marks": 4}, {"point": "Each quality explained with a concrete personal example of a conflict, challenge or adversity", "marks": 4}, {"point": "Reflection: how these qualities will help in public service/ life; honest, coherent writing", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-personal-qualities'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Technology comes in all shapes and sizes. We all know the benefits of technology. Does technology actually connect us more, or isolate us more? What is your personal take on the development of technology with reference to the modern Bhutanese population? (10 marks)', 'Technology both connects and isolates; the result depends on how we use it.

How technology connects us:
- Mobile phones and the internet now reach almost every gewog. A farmer in a remote village can talk to children studying or working in Thimphu, Australia or the Gulf; video calls bring families together across distance.
- Social media groups unite people for community causes, fund-raising and sharing news.
- Government services (G2C), mobile banking, online classes during the pandemic and online businesses link citizens to opportunities that were once far away.

How technology isolates us:
- Many people, especially youth, are absorbed in their phones even when sitting with family; conversations at meals and gatherings have declined.
- Excessive gaming and social media use lead to addiction, loneliness, depression and poor health.
- Online relationships can replace real friendships, and cyberbullying hurts young people.
- The elderly and poor rural households who cannot use or afford technology may feel left behind - a digital divide.
- Traditional community activities such as archery, folk songs and village gatherings receive less time.

My personal take: technology is essential for Bhutan''s development - a small, landlocked, mountainous country needs it to overcome distance and to build a knowledge-based economy. But it should serve our values, not replace them. Schools should teach digital literacy and healthy screen habits; families can keep "phone-free" times for meals and prayers; and the government should extend access to rural and elderly people. Used mindfully, in the spirit of GNH, technology will connect Bhutanese more than it isolates them.', null, '[{"point": "How technology connects: phones, internet and social media link families, villages and Bhutanese abroad; e-services, online learning, business; examples", "marks": 3}, {"point": "How technology isolates: screen addiction, less face-to-face interaction, loneliness, digital divide (rural/ elderly), cyberbullying, decline of community activities", "marks": 4}, {"point": "Personal stand with reference to Bhutan and suggestions for balanced use", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-technology-and-society'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Patient Safety Day is observed on ____________________.', null, 'The World Health Assembly established World Patient Safety Day on 17 September in 2019.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-health'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'November 16', false, 1), ('B', 'December 15', false, 2), ('C', 'October 17', false, 3), ('D', 'September 17', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many countries are recognized by the UN as its members?', null, 'The United Nations has 193 member states (South Sudan joined in 2011 as the 193rd).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '194', false, 1), ('B', '193', true, 2), ('C', '195', false, 3), ('D', '192', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Name the Organisation, which has recently released the 2019 Global Food Policy Report (GFPR).', null, 'The Global Food Policy Report is published every year by the International Food Policy Research Institute (IFPRI).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'International Crops Research Institute for the Semi-Arid Tropics', false, 1), ('B', 'World Food Programme', false, 2), ('C', 'Food and Agriculture Organization', false, 3), ('D', 'International Food Policy Research Institute', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country was the first to prepare a constitution?', null, 'The Constitution of the United States (1787) is the oldest written national constitution still in use; the UK has no single written constitution.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitutions'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'India', false, 1), ('B', 'The UK', false, 2), ('C', 'The USA', true, 3), ('D', 'The USSR', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT the function of the World Bank?', null, 'Exchange rate stability is a function of the International Monetary Fund, not the World Bank.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-economy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To provide loan to private investors belonging to member countries on its own guarantee.', false, 1), ('B', 'To provide long term loan to the member countries.', false, 2), ('C', 'To ensure exchange rate stability.', true, 3), ('D', 'To provides loan mainly for productive activities.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the highest literary award of the world?', null, 'The Nobel Prize in Literature is regarded as the world''s highest literary honour.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-awards'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Booker Prize', false, 1), ('B', 'Nobel Prize', true, 2), ('C', 'Magsaysay Award', false, 3), ('D', 'Pulitzer Prize', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following agencies related to the United Nation was in existence before the Second World War?', null, 'The ILO was founded in 1919 under the League of Nations; FAO (1945), IMF (1945) and WHO (1948) came after the war.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'International Monetary Fund', false, 1), ('B', 'International Labour Organisation', true, 2), ('C', 'World Health Organisation', false, 3), ('D', 'Food and Agriculture Organisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gongsar Ugyen Wangchuck is usually addressed to as ''Sir Ugyen Wangchuck'' because he', null, 'Ugyen Wangchuck was made a Knight Commander of the Order of the Indian Empire (KCIE) by the British in 1905.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-history'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'founded the first school', false, 1), ('B', 'belonged to a royal lineage', false, 2), ('C', 'was knighted', true, 3), ('D', 'started the Wangchuck dynasty', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Day of Democracy observed on 15 September aims to:', null, 'All three are aims stated by the UN for the International Day of Democracy.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'urge all governments to respect their citizens'' right to active, substantive and meaningful participation in democracy.', false, 1), ('B', 'All of the above.', true, 2), ('C', 'inform everyone that a democracy is a process which will happen only with the full participation of and support by the international community, national governing bodies, civil society, and individuals.', false, 3), ('D', 'provide an opportunity to review the state of democracy in the world.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following political leaders was the author of "Decision Points"?', null, '''Decision Points'' (2010) is the memoir of former US President George W. Bush.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-books'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'George W. Bush', true, 1), ('B', 'George W. Washington', false, 2), ('C', 'Donald Trump', false, 3), ('D', 'Barack Obama', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many stars are there in the solar system?', null, 'The Sun is the only star in the solar system.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-science'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'More than a million', false, 1), ('B', 'None', false, 2), ('C', '2', false, 3), ('D', '1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"One People, One State, One leader" was the policy of:', null, '''Ein Volk, ein Reich, ein Fuehrer'' was the slogan of Hitler''s Nazi Germany.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-history'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stalin', false, 1), ('B', 'Mussolini', false, 2), ('C', 'Hitler', true, 3), ('D', 'Lenin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The prevailing issue of Brexit is regarding', null, 'Brexit (''British exit'') is the United Kingdom''s withdrawal from the European Union (completed on 31 January 2020).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'United Kingdom wanting to get out the European Union.', true, 1), ('B', 'shifting the European Union headquarter away from Brussels.', false, 2), ('C', 'Belgium wanting to get out the European Union.', false, 3), ('D', 'the tunnel connecting France and England.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In accordance with the Constitution of the Kingdom of Bhutan, which of the following is the fundamental duties of a Bhutanese citizen?', null, 'All three are fundamental duties under Article 8 of the Constitution (sections 2, 5 and 6).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A person shall not tolerate or participate in acts of injury, torture or killing of another person, terrorism, abuse of women, children or any other person and shall take necessary steps to prevent such acts.', false, 1), ('B', 'A person shall have the responsibility to provide help, to the greatest possible extent, to victims of accidents and in times of natural calamity.', false, 2), ('C', 'A Bhutan citizen shall have the duty to preserve, protect and respect the environment, culture, and heritage of the nation.', false, 3), ('D', 'All of the above.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was His Majesty King Jigme Khesar Namgyel Wangchuck crowned as the Fifth Druk Gyalpo?', null, 'The coronation took place on 6 November 2008 in Thimphu (he had become King on 9 December 2006).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-monarchy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2008', true, 1), ('B', '2009', false, 2), ('C', '2007', false, 3), ('D', '2006', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who was the first woman to become Prime Minister of India?', null, 'Indira Gandhi became India''s first woman Prime Minister in 1966.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-people'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sonia Gandhi', false, 1), ('B', 'Sarojini Naidu', false, 2), ('C', 'Pratibha Patil', false, 3), ('D', 'Indira Gandhi', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s first National Assembly elections under parliamentary democracy were held in:', null, 'The first National Assembly elections were held on 24 March 2008; the National Council elections took place in December 2007 and January 2008.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-democracy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2008', true, 1), ('B', '2013', false, 2), ('C', '2007', false, 3), ('D', '2006', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the Constitution of the Kingdom of Bhutan, the National Assembly shall have a maximum of:', null, 'Article 12 provides for a maximum of fifty-five members; there are currently 47 constituencies.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50 members', false, 1), ('B', '60 members', false, 2), ('C', '55 members', true, 3), ('D', '47 members', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the largest archipelagic (island) country in the world?', null, 'Indonesia, with more than 17,000 islands, is the world''s largest archipelagic state.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-geography'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Philippines', false, 1), ('B', 'Indonesia', true, 2), ('C', 'Japan', false, 3), ('D', 'Maldives', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 720 MW Mangdechhu Hydroelectric Project was jointly inaugurated by the Prime Ministers of Bhutan and India in:', null, 'Prime Ministers Lotay Tshering and Narendra Modi inaugurated Mangdechhu on 17 August 2019.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-india-relations'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2019, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2019', true, 1), ('B', '2018', false, 2), ('C', '2017', false, 3), ('D', '2020', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
