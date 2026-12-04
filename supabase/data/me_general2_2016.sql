-- ME Paper II (General): BCSE 2016, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'case-study-and-comprehension', 'Case study and comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-environment', 'General knowledge: Bhutan environment' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-foreign-relations', 'General knowledge: Bhutan foreign relations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-constitution-of-bhutan', 'General knowledge: Constitution of Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-environment', 'General knowledge: environment' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-geography', 'General knowledge: geography' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-health', 'General knowledge: health' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-history', 'General knowledge: history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-inventions', 'General knowledge: inventions' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-literature', 'General knowledge: literature' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-people', 'General knowledge: people' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-science', 'General knowledge: science' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-space', 'General knowledge: space' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-sports-history', 'General knowledge: sports history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-economy', 'General knowledge: world economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-organisations', 'General knowledge: world organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-education', 'Subjective: education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-employment', 'Subjective: employment' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-teachers', 'Subjective: teachers' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-world-affairs', 'Subjective: world affairs' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-corruption', 'Topical issues: corruption' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-education', 'Topical issues: education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-local-government', 'Topical issues: local government' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-world-affairs', 'Topical issues: world affairs' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

The Three Rules of Epidemics (An excerpt from the book: ''The Tipping Point'')

By Malcolm Gladwell

In the mid-1990s, the city of Baltimore was attacked by an epidemic of syphilis (a sexually transmitted disease). In the space of a year, from 1995 to 1996, the number of children born with the disease increased by 500 percent. If you look at Baltimore''s syphilis rates on a graph, the line runs straight for years and then, when it hits 1995, rises almost at a right angle.

What caused Baltimore''s syphilis problem to tip? According to the Centres for Disease Control, the problem was crack cocaine. Crack is known to cause a dramatic increase in the kind of risky sexual behaviour that leads to the spread of things like HIV and syphilis. It brings far more people into poor areas to buy drugs, which then increases the likelihood that they will take an infection home with them to their own neighbourhood. It changes the patterns of social connections between neighbourhoods. Crack, the CDC said, was the little push that the syphilis problem needed to turn into a raging epidemic.

John Zenilman of Johns Hopkins University in Baltimore, an expert on sexually transmitted diseases, has another explanation: the breakdown of medical services in the city''s poorest neighbourhoods. "In 1990-91, we had thirty-six thousand patient visits at the city''s sexually transmitted disease clinics," Zenilman says. "Then the city decided to gradually come back because of budgetary problems. The number of clinicians [medical personnel] went from seventeen to ten. The number of physicians went from three to essentially nobody. Patient visits dropped to twenty-one thousand. There also was a similar drop in the amount of field outreach staff. There was a lot of politics - things that used to happen, like computer upgrades, didn''t happen. It was a worst-case scenario of city bureaucracy not functioning. They would run out of drugs."

When there were 36,000 patient visits a year in the STD clinics of Baltimore''s inner city, in other words, the disease was kept in equilibrium. At some point between 36,000 and 21,000 patient visits a year, according to Zenilman, the disease erupted. It began spilling out of the inner city, up the streets and highways that connect those neighbourhoods to the rest of the city. Suddenly, people who might have been infectious for a week before getting treated were now going around infecting others for two or three or four weeks before they got cured. The breakdown in treatment made syphilis a much bigger issue than it had been before.

There is a third theory, which belongs to John Potterat, one of the country''s leading epidemiologists. His culprits are the physical changes in those years affecting East and West Baltimore, the heavily depressed neighbourhoods on either side of Baltimore''s downtown, where the syphilis problem was centred. In the mid-1990s, he points out, the city of Baltimore embarked on a highly publicized policy of dynamiting the old 1960s-style public housing high-rises in East and West Baltimore. Two of the most publicized demolitions - Lexington Terrace in West Baltimore and Lafayette Courts in East Baltimore - were huge projects, housing hundreds of families that served as centres for crime and infectious disease. At the same time, people began to move out of the old row houses in East and West Baltimore, as those began to deteriorate as well.

"It was absolutely striking," Potterat says, of the first time he toured East and West Baltimore. "Fifty percent of the row houses were boarded up, and there was also a process where they destroyed the projects. What happened was a kind of hollowing out. This fuelled the diaspora. For years, syphilis had been confined to a specific region of Baltimore, within highly confined sociosexual networks. The housing dislocation process served to move these people to other parts of Baltimore, and they took their syphilis and other behaviours with them."

What is interesting about these three explanations is that none of them is at all dramatic. The CDC thought that crack was the problem. But it wasn''t as if crack came to Baltimore for the first time in 1995. It had been there for years. What they were saying is that there was a subtle increase in the severity of the crack problem in the mid-1990s, and that change was enough to set off the syphilis epidemic. Zenilman, likewise, wasn''t saying that the STD clinics in Baltimore were shut down. They were simply scaled back, the number of clinicians cut from seventeen to ten. Nor was Potterat saying that all Baltimore was hollowed out. All it took, he said, was the demolition of a handful of housing projects and the abandonment of homes in key downtown neighbourhoods to send syphilis over the top. It takes only the smallest of changes to shatter an epidemic''s equilibrium.

The second, and perhaps more interesting, fact about these explanations is that all of them are describing a very different way of tipping an epidemic. The CDC is talking about the overall context for the disease - how the introduction and growth of an addictive drug can so change the environment of a city that it can cause a disease to tip. Zenilman is talking about the disease itself. When the clinics were cut back, syphilis was given a second life. It had been an acute infection. It was now a chronic infection. It had become a lingering problem that stayed around for weeks. Potterat, for his part, was focused on the people who were carrying syphilis. Syphilis, he was saying, was a disease carried by a certain kind of person in Baltimore - a very poor, probably drug-using, sexually active individual. If that kind of person was suddenly transported from his or her old neighbourhood to a new one - to a new part of town, where syphilis had never been a problem before - the disease would have an opportunity to tip.

There is more than one way to tip an epidemic, in other words. Epidemics are a function of the people who transmit infectious agents, the infectious agent itself, and the environment in which the infectious agent is operating. And when an epidemic tips, when it is jolted out of equilibrium, it tips because something has happened, some change has occurred in one (or two or three) of those areas. These three agents of change I call the Law of the Few, the Stickiness Factor, and the Power of Context.

Question 1
How does Professor John Zenilman''s explanation of the syphilis epidemic in Baltimore differ from John Potterat''s? (10 marks)', 'Both experts reject the idea of one dramatic cause, but they look at different parts of the problem.

Zenilman''s explanation is about health services. Budget cuts reduced Baltimore''s sexually transmitted disease clinics: clinicians fell from seventeen to ten, physicians from three to almost none, outreach staff were cut, computer upgrades did not happen and the clinics ran out of drugs. Patient visits dropped from 36,000 to 21,000 a year. As a result, infected people who used to be treated within a week went untreated for two, three or four weeks and infected many more people. Somewhere between 36,000 and 21,000 visits the disease lost its equilibrium and spread out of the inner city.

Potterat''s explanation is about housing and movement of people. In the mid-1990s the city blew up large public housing projects such as Lexington Terrace and Lafayette Courts, and half the row houses in East and West Baltimore were boarded up. This "hollowing out" scattered residents. Syphilis had been confined to tight social and sexual networks in one area; now the people who carried it moved to other parts of the city and took the disease with them.

The key difference: Zenilman focuses on the disease itself - poor treatment turned it from a short, acute infection into a lingering one - while Potterat focuses on the carriers - a small group of people who were moved into new neighbourhoods where syphilis had not been a problem.', null, '[{"point": "Zenilman: breakdown of medical services - STD clinic budgets cut, clinicians 17 to 10, physicians 3 to almost none, visits 36,000 to 21,000, outreach cut, drugs ran out; infected people untreated for weeks", "marks": 4}, {"point": "Potterat: physical change in housing - demolition of public high-rises (Lexington Terrace, Lafayette Courts), boarded-up row houses, ''hollowing out'' that scattered infected people from confined networks to new areas", "marks": 4}, {"point": "The difference stated: Zenilman focuses on the disease itself (acute became chronic - stickiness), Potterat on the people carrying it and where they moved (the few/ carriers)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2016b2-a', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

The Three Rules of Epidemics (An excerpt from the book: ''The Tipping Point'')

By Malcolm Gladwell

In the mid-1990s, the city of Baltimore was attacked by an epidemic of syphilis (a sexually transmitted disease). In the space of a year, from 1995 to 1996, the number of children born with the disease increased by 500 percent. If you look at Baltimore''s syphilis rates on a graph, the line runs straight for years and then, when it hits 1995, rises almost at a right angle.

What caused Baltimore''s syphilis problem to tip? According to the Centres for Disease Control, the problem was crack cocaine. Crack is known to cause a dramatic increase in the kind of risky sexual behaviour that leads to the spread of things like HIV and syphilis. It brings far more people into poor areas to buy drugs, which then increases the likelihood that they will take an infection home with them to their own neighbourhood. It changes the patterns of social connections between neighbourhoods. Crack, the CDC said, was the little push that the syphilis problem needed to turn into a raging epidemic.

John Zenilman of Johns Hopkins University in Baltimore, an expert on sexually transmitted diseases, has another explanation: the breakdown of medical services in the city''s poorest neighbourhoods. "In 1990-91, we had thirty-six thousand patient visits at the city''s sexually transmitted disease clinics," Zenilman says. "Then the city decided to gradually come back because of budgetary problems. The number of clinicians [medical personnel] went from seventeen to ten. The number of physicians went from three to essentially nobody. Patient visits dropped to twenty-one thousand. There also was a similar drop in the amount of field outreach staff. There was a lot of politics - things that used to happen, like computer upgrades, didn''t happen. It was a worst-case scenario of city bureaucracy not functioning. They would run out of drugs."

When there were 36,000 patient visits a year in the STD clinics of Baltimore''s inner city, in other words, the disease was kept in equilibrium. At some point between 36,000 and 21,000 patient visits a year, according to Zenilman, the disease erupted. It began spilling out of the inner city, up the streets and highways that connect those neighbourhoods to the rest of the city. Suddenly, people who might have been infectious for a week before getting treated were now going around infecting others for two or three or four weeks before they got cured. The breakdown in treatment made syphilis a much bigger issue than it had been before.

There is a third theory, which belongs to John Potterat, one of the country''s leading epidemiologists. His culprits are the physical changes in those years affecting East and West Baltimore, the heavily depressed neighbourhoods on either side of Baltimore''s downtown, where the syphilis problem was centred. In the mid-1990s, he points out, the city of Baltimore embarked on a highly publicized policy of dynamiting the old 1960s-style public housing high-rises in East and West Baltimore. Two of the most publicized demolitions - Lexington Terrace in West Baltimore and Lafayette Courts in East Baltimore - were huge projects, housing hundreds of families that served as centres for crime and infectious disease. At the same time, people began to move out of the old row houses in East and West Baltimore, as those began to deteriorate as well.

"It was absolutely striking," Potterat says, of the first time he toured East and West Baltimore. "Fifty percent of the row houses were boarded up, and there was also a process where they destroyed the projects. What happened was a kind of hollowing out. This fuelled the diaspora. For years, syphilis had been confined to a specific region of Baltimore, within highly confined sociosexual networks. The housing dislocation process served to move these people to other parts of Baltimore, and they took their syphilis and other behaviours with them."

What is interesting about these three explanations is that none of them is at all dramatic. The CDC thought that crack was the problem. But it wasn''t as if crack came to Baltimore for the first time in 1995. It had been there for years. What they were saying is that there was a subtle increase in the severity of the crack problem in the mid-1990s, and that change was enough to set off the syphilis epidemic. Zenilman, likewise, wasn''t saying that the STD clinics in Baltimore were shut down. They were simply scaled back, the number of clinicians cut from seventeen to ten. Nor was Potterat saying that all Baltimore was hollowed out. All it took, he said, was the demolition of a handful of housing projects and the abandonment of homes in key downtown neighbourhoods to send syphilis over the top. It takes only the smallest of changes to shatter an epidemic''s equilibrium.

The second, and perhaps more interesting, fact about these explanations is that all of them are describing a very different way of tipping an epidemic. The CDC is talking about the overall context for the disease - how the introduction and growth of an addictive drug can so change the environment of a city that it can cause a disease to tip. Zenilman is talking about the disease itself. When the clinics were cut back, syphilis was given a second life. It had been an acute infection. It was now a chronic infection. It had become a lingering problem that stayed around for weeks. Potterat, for his part, was focused on the people who were carrying syphilis. Syphilis, he was saying, was a disease carried by a certain kind of person in Baltimore - a very poor, probably drug-using, sexually active individual. If that kind of person was suddenly transported from his or her old neighbourhood to a new one - to a new part of town, where syphilis had never been a problem before - the disease would have an opportunity to tip.

There is more than one way to tip an epidemic, in other words. Epidemics are a function of the people who transmit infectious agents, the infectious agent itself, and the environment in which the infectious agent is operating. And when an epidemic tips, when it is jolted out of equilibrium, it tips because something has happened, some change has occurred in one (or two or three) of those areas. These three agents of change I call the Law of the Few, the Stickiness Factor, and the Power of Context.

Question 2
How does the author refute the Centres for Disease Control''s explanation for the spread of the syphilis epidemic in Baltimore? (10 marks)', 'The CDC said the cause was crack cocaine: the drug encourages risky sexual behaviour, draws people from other areas into poor neighbourhoods to buy drugs, and changes the social links between neighbourhoods, so it gave the syphilis problem "the little push" it needed.

The author questions this in several ways:
1. He points out that crack "wasn''t as if" it came to Baltimore for the first time in 1995 - it had been there for years. If crack alone caused the epidemic, the rise should have begun earlier, not suddenly in 1995.
2. Therefore the CDC can only be claiming a "subtle increase in the severity" of the crack problem - a small change, not a dramatic new cause.
3. He sets the CDC view beside two other explanations - Zenilman''s cuts in clinics and Potterat''s housing demolitions - each equally plausible and each also a small change. This shows the CDC''s single-cause explanation is incomplete.

Strictly speaking, the author does not reject the CDC view completely; he reinterprets it. He keeps it as an example of the "power of context" - how a change in the environment can tip a disease - and argues that epidemics are a function of the carriers, the agent and the environment. His real point is that no single dramatic cause explains the epidemic; small changes in any of these areas can tip it.', null, '[{"point": "CDC explanation stated: crack cocaine increased risky sexual behaviour, brought outsiders into poor areas, changed social connections - the ''little push''", "marks": 3}, {"point": "Author''s point: crack was not new - it had been in Baltimore for years; so the CDC can only mean a subtle increase in severity; crack alone cannot explain the sudden tip in 1995", "marks": 4}, {"point": "Note that the author does not fully reject it: he places it as one of three explanations (context/ environment), each describing a small change; epidemics have more than one cause", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2016b2-a', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

The Three Rules of Epidemics (An excerpt from the book: ''The Tipping Point'')

By Malcolm Gladwell

In the mid-1990s, the city of Baltimore was attacked by an epidemic of syphilis (a sexually transmitted disease). In the space of a year, from 1995 to 1996, the number of children born with the disease increased by 500 percent. If you look at Baltimore''s syphilis rates on a graph, the line runs straight for years and then, when it hits 1995, rises almost at a right angle.

What caused Baltimore''s syphilis problem to tip? According to the Centres for Disease Control, the problem was crack cocaine. Crack is known to cause a dramatic increase in the kind of risky sexual behaviour that leads to the spread of things like HIV and syphilis. It brings far more people into poor areas to buy drugs, which then increases the likelihood that they will take an infection home with them to their own neighbourhood. It changes the patterns of social connections between neighbourhoods. Crack, the CDC said, was the little push that the syphilis problem needed to turn into a raging epidemic.

John Zenilman of Johns Hopkins University in Baltimore, an expert on sexually transmitted diseases, has another explanation: the breakdown of medical services in the city''s poorest neighbourhoods. "In 1990-91, we had thirty-six thousand patient visits at the city''s sexually transmitted disease clinics," Zenilman says. "Then the city decided to gradually come back because of budgetary problems. The number of clinicians [medical personnel] went from seventeen to ten. The number of physicians went from three to essentially nobody. Patient visits dropped to twenty-one thousand. There also was a similar drop in the amount of field outreach staff. There was a lot of politics - things that used to happen, like computer upgrades, didn''t happen. It was a worst-case scenario of city bureaucracy not functioning. They would run out of drugs."

When there were 36,000 patient visits a year in the STD clinics of Baltimore''s inner city, in other words, the disease was kept in equilibrium. At some point between 36,000 and 21,000 patient visits a year, according to Zenilman, the disease erupted. It began spilling out of the inner city, up the streets and highways that connect those neighbourhoods to the rest of the city. Suddenly, people who might have been infectious for a week before getting treated were now going around infecting others for two or three or four weeks before they got cured. The breakdown in treatment made syphilis a much bigger issue than it had been before.

There is a third theory, which belongs to John Potterat, one of the country''s leading epidemiologists. His culprits are the physical changes in those years affecting East and West Baltimore, the heavily depressed neighbourhoods on either side of Baltimore''s downtown, where the syphilis problem was centred. In the mid-1990s, he points out, the city of Baltimore embarked on a highly publicized policy of dynamiting the old 1960s-style public housing high-rises in East and West Baltimore. Two of the most publicized demolitions - Lexington Terrace in West Baltimore and Lafayette Courts in East Baltimore - were huge projects, housing hundreds of families that served as centres for crime and infectious disease. At the same time, people began to move out of the old row houses in East and West Baltimore, as those began to deteriorate as well.

"It was absolutely striking," Potterat says, of the first time he toured East and West Baltimore. "Fifty percent of the row houses were boarded up, and there was also a process where they destroyed the projects. What happened was a kind of hollowing out. This fuelled the diaspora. For years, syphilis had been confined to a specific region of Baltimore, within highly confined sociosexual networks. The housing dislocation process served to move these people to other parts of Baltimore, and they took their syphilis and other behaviours with them."

What is interesting about these three explanations is that none of them is at all dramatic. The CDC thought that crack was the problem. But it wasn''t as if crack came to Baltimore for the first time in 1995. It had been there for years. What they were saying is that there was a subtle increase in the severity of the crack problem in the mid-1990s, and that change was enough to set off the syphilis epidemic. Zenilman, likewise, wasn''t saying that the STD clinics in Baltimore were shut down. They were simply scaled back, the number of clinicians cut from seventeen to ten. Nor was Potterat saying that all Baltimore was hollowed out. All it took, he said, was the demolition of a handful of housing projects and the abandonment of homes in key downtown neighbourhoods to send syphilis over the top. It takes only the smallest of changes to shatter an epidemic''s equilibrium.

The second, and perhaps more interesting, fact about these explanations is that all of them are describing a very different way of tipping an epidemic. The CDC is talking about the overall context for the disease - how the introduction and growth of an addictive drug can so change the environment of a city that it can cause a disease to tip. Zenilman is talking about the disease itself. When the clinics were cut back, syphilis was given a second life. It had been an acute infection. It was now a chronic infection. It had become a lingering problem that stayed around for weeks. Potterat, for his part, was focused on the people who were carrying syphilis. Syphilis, he was saying, was a disease carried by a certain kind of person in Baltimore - a very poor, probably drug-using, sexually active individual. If that kind of person was suddenly transported from his or her old neighbourhood to a new one - to a new part of town, where syphilis had never been a problem before - the disease would have an opportunity to tip.

There is more than one way to tip an epidemic, in other words. Epidemics are a function of the people who transmit infectious agents, the infectious agent itself, and the environment in which the infectious agent is operating. And when an epidemic tips, when it is jolted out of equilibrium, it tips because something has happened, some change has occurred in one (or two or three) of those areas. These three agents of change I call the Law of the Few, the Stickiness Factor, and the Power of Context.

Question 3
The author blames three agents: "Law of the Few", "the Stickiness Factor" and "the Power of Context" for the Syphilis epidemic in Baltimore. What is the author inferring to by the three agents? (10 marks)', 'By the three agents the author means the three areas in which a small change can tip an epidemic out of equilibrium. He says epidemics depend on the people who transmit the infection, the infectious agent itself and the environment in which it operates.

1. The Law of the Few refers to the people who carry and transmit the disease. A small number of particular individuals can cause a large spread. In Baltimore this is Potterat''s explanation: a few very poor, probably drug-using, sexually active people were moved by housing demolitions into new neighbourhoods and spread syphilis there.

2. The Stickiness Factor refers to the infectious agent - how memorable or lasting it is, how long it "sticks". In Baltimore this is Zenilman''s explanation: when clinics were cut, syphilis was no longer treated quickly; an acute infection became chronic and infected people stayed infectious for weeks.

3. The Power of Context refers to the environment or circumstances. Changes in conditions can change behaviour and transmission. In Baltimore this is the CDC''s explanation: more severe crack use changed the city''s environment, encouraged risky behaviour and altered social connections.

The author infers that epidemics are not caused by single dramatic events; they "tip" when a small change happens in one, two or all three of these areas. In the book he applies the same three rules to social epidemics such as fashions, crime and ideas.', null, '[{"point": "Law of the Few: the people who transmit the agent - a small number of carriers (Potterat''s poor, mobile, sexually active individuals moved to new areas) can spread an epidemic", "marks": 3}, {"point": "Stickiness Factor: the infectious agent itself - how long it ''sticks'' (Zenilman: untreated, acute infection became chronic and lasted weeks)", "marks": 3}, {"point": "Power of Context: the environment - surrounding conditions (CDC: crack cocaine changing the city''s environment and social connections)", "marks": 3}, {"point": "Overall inference: epidemics tip through small changes in any of the three; can be applied to social trends", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2016b2-a', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

The Three Rules of Epidemics (An excerpt from the book: ''The Tipping Point'')

By Malcolm Gladwell

In the mid-1990s, the city of Baltimore was attacked by an epidemic of syphilis (a sexually transmitted disease). In the space of a year, from 1995 to 1996, the number of children born with the disease increased by 500 percent. If you look at Baltimore''s syphilis rates on a graph, the line runs straight for years and then, when it hits 1995, rises almost at a right angle.

What caused Baltimore''s syphilis problem to tip? According to the Centres for Disease Control, the problem was crack cocaine. Crack is known to cause a dramatic increase in the kind of risky sexual behaviour that leads to the spread of things like HIV and syphilis. It brings far more people into poor areas to buy drugs, which then increases the likelihood that they will take an infection home with them to their own neighbourhood. It changes the patterns of social connections between neighbourhoods. Crack, the CDC said, was the little push that the syphilis problem needed to turn into a raging epidemic.

John Zenilman of Johns Hopkins University in Baltimore, an expert on sexually transmitted diseases, has another explanation: the breakdown of medical services in the city''s poorest neighbourhoods. "In 1990-91, we had thirty-six thousand patient visits at the city''s sexually transmitted disease clinics," Zenilman says. "Then the city decided to gradually come back because of budgetary problems. The number of clinicians [medical personnel] went from seventeen to ten. The number of physicians went from three to essentially nobody. Patient visits dropped to twenty-one thousand. There also was a similar drop in the amount of field outreach staff. There was a lot of politics - things that used to happen, like computer upgrades, didn''t happen. It was a worst-case scenario of city bureaucracy not functioning. They would run out of drugs."

When there were 36,000 patient visits a year in the STD clinics of Baltimore''s inner city, in other words, the disease was kept in equilibrium. At some point between 36,000 and 21,000 patient visits a year, according to Zenilman, the disease erupted. It began spilling out of the inner city, up the streets and highways that connect those neighbourhoods to the rest of the city. Suddenly, people who might have been infectious for a week before getting treated were now going around infecting others for two or three or four weeks before they got cured. The breakdown in treatment made syphilis a much bigger issue than it had been before.

There is a third theory, which belongs to John Potterat, one of the country''s leading epidemiologists. His culprits are the physical changes in those years affecting East and West Baltimore, the heavily depressed neighbourhoods on either side of Baltimore''s downtown, where the syphilis problem was centred. In the mid-1990s, he points out, the city of Baltimore embarked on a highly publicized policy of dynamiting the old 1960s-style public housing high-rises in East and West Baltimore. Two of the most publicized demolitions - Lexington Terrace in West Baltimore and Lafayette Courts in East Baltimore - were huge projects, housing hundreds of families that served as centres for crime and infectious disease. At the same time, people began to move out of the old row houses in East and West Baltimore, as those began to deteriorate as well.

"It was absolutely striking," Potterat says, of the first time he toured East and West Baltimore. "Fifty percent of the row houses were boarded up, and there was also a process where they destroyed the projects. What happened was a kind of hollowing out. This fuelled the diaspora. For years, syphilis had been confined to a specific region of Baltimore, within highly confined sociosexual networks. The housing dislocation process served to move these people to other parts of Baltimore, and they took their syphilis and other behaviours with them."

What is interesting about these three explanations is that none of them is at all dramatic. The CDC thought that crack was the problem. But it wasn''t as if crack came to Baltimore for the first time in 1995. It had been there for years. What they were saying is that there was a subtle increase in the severity of the crack problem in the mid-1990s, and that change was enough to set off the syphilis epidemic. Zenilman, likewise, wasn''t saying that the STD clinics in Baltimore were shut down. They were simply scaled back, the number of clinicians cut from seventeen to ten. Nor was Potterat saying that all Baltimore was hollowed out. All it took, he said, was the demolition of a handful of housing projects and the abandonment of homes in key downtown neighbourhoods to send syphilis over the top. It takes only the smallest of changes to shatter an epidemic''s equilibrium.

The second, and perhaps more interesting, fact about these explanations is that all of them are describing a very different way of tipping an epidemic. The CDC is talking about the overall context for the disease - how the introduction and growth of an addictive drug can so change the environment of a city that it can cause a disease to tip. Zenilman is talking about the disease itself. When the clinics were cut back, syphilis was given a second life. It had been an acute infection. It was now a chronic infection. It had become a lingering problem that stayed around for weeks. Potterat, for his part, was focused on the people who were carrying syphilis. Syphilis, he was saying, was a disease carried by a certain kind of person in Baltimore - a very poor, probably drug-using, sexually active individual. If that kind of person was suddenly transported from his or her old neighbourhood to a new one - to a new part of town, where syphilis had never been a problem before - the disease would have an opportunity to tip.

There is more than one way to tip an epidemic, in other words. Epidemics are a function of the people who transmit infectious agents, the infectious agent itself, and the environment in which the infectious agent is operating. And when an epidemic tips, when it is jolted out of equilibrium, it tips because something has happened, some change has occurred in one (or two or three) of those areas. These three agents of change I call the Law of the Few, the Stickiness Factor, and the Power of Context.

Question 4
Of the three explanations, which one could have contributed more to the Syphilis epidemic in Baltimore? Why? (10 marks)', '(Any of the three may be chosen if well argued. Sample answer.)

In my view, Zenilman''s explanation - the breakdown of medical services - contributed most.

1. It acted on every infected person. When clinic visits fell from 36,000 to 21,000 a year, clinicians from seventeen to ten and physicians to almost none, and the clinics even ran out of drugs, people who used to be cured within a week stayed infectious for two to four weeks. Each person could therefore infect two to four times as many others. This multiplies the spread across the whole city.
2. It fits the timing. The cuts were made gradually in the early 1990s, and the passage says that somewhere between 36,000 and 21,000 visits the disease "erupted" - matching the sudden rise in 1995.
3. It explains why the other causes became dangerous. Crack had been in Baltimore for years without an epidemic, and people moving to new neighbourhoods would not spread syphilis so widely if they were treated quickly. Good treatment had kept the disease in equilibrium; its loss removed the brake.

The other explanations were real too: crack increased risky behaviour (context), and the demolitions carried the disease to new areas (the few). Most likely the three worked together. But the failure of treatment, which turned an acute infection into a chronic one, was the change that most directly allowed syphilis to tip. It is also the lesson most useful for Bhutan: strong, well-funded public health services keep diseases in check.', null, '[{"point": "A clear choice of one explanation (any is acceptable if justified)", "marks": 2}, {"point": "Justification from the passage with figures/ evidence (e.g. Zenilman: 36,000 to 21,000 visits, 17 to 10 clinicians, infectious 2-4 weeks instead of one; or Potterat: demolitions, 50% row houses boarded up, carriers moved to new areas; or CDC: crack as context)", "marks": 5}, {"point": "Why the others contributed less, or how they interacted; conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2016b2-a', 4, null, null, null, null)
  returning id
)
insert into me_q select 'A4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'A4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Bhutan is the 27th least corrupt nation out of 175 countries, according to the 2015 Corruption Perceptions Index reported by Transparency International. Corruption Rank in Bhutan averaged 36.70 from 2006 until 2015, reaching an all-time high of 49 in 2009 and a record low of 27 in 2015 (http://www.tradingeconomics.com/bhutan/corruption-rank).

Discuss the causes of corruption in Bhutan. Suggest some strategies to check corruption in Bhutan? (10 marks)', 'Bhutan is one of the least corrupt countries in Asia, but corruption still exists.

Causes:
1. A small, closely-knit society: almost everyone is related or known to each other, so nepotism, favouritism and "who you know" influence recruitment, promotions, contracts and services.
2. Discretion and weak systems: where officials have wide discretion - in procurement, construction contracts, land transactions, licensing and recruitment - and where processes are not transparent, opportunities for bribes and collusion arise.
3. Materialism and pressure of living costs: rising aspirations for houses, cars and status tempt some people to make money quickly.
4. Culture and tolerance: giving gifts to officials is sometimes seen as courtesy, and petty corruption is tolerated; people hesitate to report because of relationships or fear.
5. Weak enforcement in the past: slow investigations and light punishments reduced the deterrent effect.

Strategies:
1. Strengthen the Anti-Corruption Commission, Royal Audit Authority and courts with skilled staff, independence and resources, and ensure quick, firm punishment.
2. Reduce discretion through e-procurement, online public services (G2C) and clear rules, so citizens deal less with individual officials.
3. Enforce asset declaration and conflict-of-interest rules for public servants.
4. Protect whistle-blowers and encourage reporting.
5. Integrity education in schools and training for public servants, with leaders setting an example.
6. Support free media and civil society to expose wrongdoing.

Corruption must be fought both by systems and by values; His Majesty''s call for integrity in public service should guide everyone.', null, '[{"point": "Causes: small, closely-knit society (nepotism, favouritism, ''who you know''); discretion and weak systems in procurement, construction, land and licensing; rising materialism and cost of living; low awareness/ tolerance of petty corruption, gift culture; weak enforcement and fear of reporting", "marks": 5}, {"point": "Strategies: strengthen ACC, RAA and judiciary; transparent e-procurement and online services (reduce discretion); asset declaration; whistle-blower protection; integrity education and leadership by example; strict, quick punishment; media and citizen vigilance", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-corruption'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Shakespeare was discontinued in 2006 with the introduction of New English curriculum. After nine long years, the Royal Education Council (REC) is likely to reintroduce Shakespeare in the English curriculum for secondary schools from the next academic session. (http://www.bbs.bt/news/?p=60908)

Discuss the pros and cons of reintroducing Shakespeare in the Bhutanese education system. (10 marks)', 'Reintroducing Shakespeare has clear benefits and some drawbacks.

Pros:
1. Language: Shakespeare enriches vocabulary and expression; thousands of English words and phrases come from his plays. Studying him raises the standard of English.
2. Universal themes: ambition (Macbeth), jealousy (Othello), justice and mercy (The Merchant of Venice), indecision (Hamlet) and love (Romeo and Juliet) are relevant to every culture and give moral lessons that fit Bhutanese values.
3. Thinking skills: analysing characters, plot and language develops critical thinking, interpretation and essay writing.
4. Global literacy: Shakespeare is part of world culture; students who go abroad for studies or work benefit from knowing him.
5. Drama: performing scenes builds confidence, speaking skills and teamwork.

Cons:
1. Difficulty: Elizabethan English is archaic and poetic, which is hard for students learning English as a second language; weaker students may lose interest.
2. Foreign context: the settings and references are distant from Bhutanese life.
3. Time: the syllabus is crowded; Shakespeare may take time from modern writing, Bhutanese and Asian literature and practical skills such as writing reports and emails.
4. Teachers need training to teach it well; otherwise students may simply memorise notes.

Conclusion: the benefits outweigh the costs if Shakespeare is taught well - with selected or abridged plays, performance, discussion of themes in a Bhutanese context, and alongside Bhutanese and modern literature.', null, '[{"point": "Pros: rich language and vocabulary, high standard of English; universal themes (power, love, jealousy, justice) and moral lessons; critical thinking and literary analysis; cultural literacy for higher studies and exams abroad; drama and performance skills", "marks": 5}, {"point": "Cons: archaic Elizabethan English difficult for second-language learners; foreign context; time taken from modern/ Bhutanese literature and practical communication skills; teachers'' preparedness; risk of rote memorisation", "marks": 4}, {"point": "Balanced conclusion with suggestions (abridged texts, performance, link to Bhutanese values)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-education'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In Britain a referendum - a vote in which everyone (or nearly everyone) of voting age can take part - was held on Thursday 23 June, to decide whether the UK should ''leave'' or ''remain'' in the European Union. ''Leave'' won by 52% to 48%. The referendum turnout was 71.8%, with more than 30 million people voting. If you were allowed to vote for the same referendum, would you vote to ''leave'' or ''remain''? Why? How would your decision make difference to Bhutan? (10 marks)', '(Either choice is acceptable if well argued. Sample answer.)

I would have voted to remain in the European Union.

Why:
1. Economy: the EU single market was the UK''s largest trading partner. Leaving meant new trade barriers, uncertainty for businesses and investment, and a weaker pound.
2. Movement and jobs: EU membership let British citizens live, study and work freely in 27 countries, and EU workers filled important jobs in the UK''s health service and farms.
3. Influence: inside the EU the UK helped shape rules on trade, climate and security; outside, it must follow many of them without a vote.
4. Peace and cooperation: the EU has helped keep peace in Europe and coordinate on climate change and crime.
Supporters of "leave" valued sovereignty, control of immigration and laws, and freedom from EU contributions - real concerns, but in my view not worth the economic cost. (The UK finally left the EU on 31 January 2020.)

Difference to Bhutan: Bhutan''s direct ties are small but real. The UK and EU are development partners - the EU supports Bhutan''s agriculture, climate and governance programmes, and the UK offers scholarships. Britain is a source of tourists, and Bhutanese students and workers live there. A weaker pound or slower European economy can reduce tourism, aid and remittances. Brexit is also a lesson for Bhutan: regional cooperation, such as SAARC or BBIN, brings benefits but must be supported by the people, and major decisions by referendum need full, honest information.', null, '[{"point": "Clear choice of ''leave'' or ''remain''", "marks": 1}, {"point": "Reasons for the choice (remain: single market, free movement, trade, influence, economic stability; leave: sovereignty, control of borders and laws, EU bureaucracy and contributions)", "marks": 4}, {"point": "Difference to Bhutan: UK as development partner, aid and scholarships, tourism and trade, Bhutanese students and workers in UK/ Europe, EU as donor, exchange-rate effects; lesson about referendums and regional integration (SAARC/ BBIN)", "marks": 4}, {"point": "Coherent conclusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-world-affairs'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In recent local government election, the media reported that some former Gups (Local Government Leaders) were being re-nominated. Who would do a better job of serving the TsaWa Sum, the former candidates or the new candidates? Why? (10 marks)', 'Whether a former Gup or a new candidate will serve the Tsa-Wa-Sum (King, Country and People) better depends on the person, not on whether he or she is new.

Case for former Gups:
1. Experience: they know the Local Government Act, planning and budgeting procedures, procurement and how to work with the dzongkhag administration and agencies.
2. Networks: they have built relationships that help get projects approved and completed.
3. A record: voters can judge them by what they actually delivered - roads, water, irrigation - and their honesty.
4. Continuity: projects started in one term can be completed without delay.

Case for new candidates:
1. Fresh ideas and energy to solve old problems in new ways.
2. Many new candidates are younger and better educated, comfortable with ICT and new government systems.
3. Fewer vested interests and less risk of complacency.
4. They can bring more women and youth into local leadership.

My view: a former Gup with a clean, successful record is likely to serve better in the short term, but one who performed poorly should be replaced. A capable new candidate with integrity and a clear plan deserves a chance. What serves the Tsa-Wa-Sum best is integrity, competence and dedication. Voters should judge candidates on merit and record, not on relationships or promises.', null, '[{"point": "A clear stand (former, new, or depends on record)", "marks": 1}, {"point": "For former Gups: experience, knowledge of procedures, plans and budgets, networks with dzongkhag and agencies, proven record, continuity of projects", "marks": 4}, {"point": "For new candidates: fresh ideas and energy, often more educated (functional literacy test), ICT skills, fewer vested interests, youth and women representation", "marks": 4}, {"point": "Conclusion: Tsa-Wa-Sum served best by integrity, competence and commitment, judged by record; voters must choose on merit", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-local-government'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'The Sherig Endowment Fund (SEF) was launched on August 24, 2016 with the objective to provide equitable access to quality education to children across the country. The fund is allocated to promote action research in the schools both private and government, to address challenges related to quality teaching and learning, school management and emerging youth issues. (kuenselonline, 24, August, 2016)

Do Bhutanese students have equitable access to quality education? In your opinion, how can the SEF promote equitable access to quality education? (10 marks)', 'Access to education in Bhutan is broadly equitable: education is free in public schools up to class XII, enrolment at the primary level is nearly universal, and girls and boys attend in equal numbers. Central schools provide boarding, meals and uniforms to students from poor and remote homes.

Quality, however, is not equal:
- Remote rural schools have fewer experienced teachers, poorer laboratories, libraries and ICT facilities, and sometimes multigrade classes, while town schools are better equipped but overcrowded.
- Children with disabilities have limited access to schools with special educational needs programmes.
- Poor families still bear costs such as transport, stationery and private tuition, and some children drop out to work.
- Students who can afford good private schools or tuition gain an advantage.

How the SEF can help:
1. Fund action research by teachers to find practical solutions to local problems - low reading levels, mathematics learning, absenteeism, youth issues - and share what works.
2. Give priority to schools in disadvantaged and remote areas, so their teachers can innovate.
3. Support teacher professional development, mentoring and networks between urban and rural schools.
4. Promote inclusive education for children with disabilities.
5. Monitor and publish results so successful practices are scaled up nationally.

If it targets the weakest schools and turns research into practice, the SEF can make quality, not just access, more equitable.', null, '[{"point": "Access: free education to class X/ XII in public schools, high enrolment and gender parity - access is broadly equitable", "marks": 2}, {"point": "Quality gaps: rural/ remote vs urban schools (teachers, facilities, ICT, laboratories), multigrade and extended classrooms, children with disabilities, poor families'' hidden costs, private vs public", "marks": 4}, {"point": "How SEF can help: fund action research by teachers on local problems; share good practices; support disadvantaged schools, teacher development, inclusive education and youth issues; monitor results", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-education'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'One of the Missions of Bhutanese education system as mentioned in the National Education Policy (2012) is "To build a cadre of highly motivated and competent educators who are endowed with an abiding love of children, a deep love of learning, and who passionately value education as a positive instrument of empowerment". Respond to this statement, contemplating on the personalities of the educators you have had in your education life. (10 marks)', 'The mission describes the teacher every child deserves: someone who is competent, motivated, loves children, loves learning and believes education empowers people. My own teachers showed me why this matters.

(Sample reflection.) My class teacher in primary school in a small village knew every child''s family and problems. When I missed school during harvest, she walked to our house to talk to my parents and lent me her notes. Her love of children kept many of us in school. In middle school, my science teacher had a deep love of learning: he read constantly, brought newspaper articles to class and let us make simple experiments with local materials. He showed that learning does not stop when you leave school. My English teacher in higher secondary believed that education was empowerment; she encouraged shy students, including girls from rural homes, to join debates, and many of them became confident leaders.

I also met teachers who were tired and demotivated, who read from textbooks and punished mistakes. Their classes taught me that competence without care, or a job done only for a salary, does not inspire students.

To build the cadre the policy describes, Bhutan must select people who truly want to teach, train them well, give them continuous professional development, reduce excessive workload and paperwork, provide fair pay and incentives for remote postings, and give teachers the respect they deserve. Teachers like the ones who shaped me are the foundation of GNH education.', null, '[{"point": "Response to the statement: what motivated, competent, caring, learning-loving educators mean and why they matter", "marks": 3}, {"point": "Reflection on own teachers with concrete examples (positive and/ or negative) linked to the qualities in the statement", "marks": 4}, {"point": "How to achieve the mission (selection, training, professional development, incentives, workload, respect) and conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-teachers'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', '"The Royal Government shall place employment generation at the core of national and local socio-economic development planning to address the employment needs of its citizens particularly, the youth and vulnerable sections of the society. Each local government/dzongkhag shall be responsible for the creation of local employment opportunities" (National Employment Policy, 2013).

Share your opinions on the implementation of this policy. (10 marks)', 'The National Employment Policy 2013 rightly puts jobs at the centre of planning, but in my opinion its implementation has been only partly successful.

Achievements: the government has run several programmes - youth employment and internship schemes, overseas employment, guaranteed employment programmes, skills training in technical institutes, and soft loans and start-up support through bodies such as the Loden Foundation and financial institutions. Five-year plans include employment targets, and labour market information has improved.

Gaps:
1. Youth unemployment remains high, especially among educated youth in towns, and many are leaving for Australia and other countries.
2. The private sector is small, so most job seekers still wait for civil service or corporate jobs.
3. Dzongkhags were made responsible for local jobs, but most lack the budget, expertise and clear plans to create them; local employment usually means short-term construction work.
4. There is a skills mismatch: graduates with general degrees while the economy needs technicians, and construction and farm jobs are filled by foreign workers because Bhutanese avoid blue-collar work.

Suggestions:
- Give dzongkhags clear employment targets, funds and support to develop local enterprises - agro-processing, cottage industries, community tourism, handicrafts.
- Reform TVET so it is attractive and linked to industry, and promote the dignity of labour.
- Improve access to credit and markets for start-ups.
- Monitor and publish results regularly.

The policy is sound; what is needed is stronger, coordinated implementation and accountability.', null, '[{"point": "Achievements: employment programmes (Youth Employment Skills, Direct/ Overseas Employment, Guaranteed Employment Programme), TVET, start-up and credit schemes, employment in five-year plans", "marks": 3}, {"point": "Gaps: youth unemployment remains high; limited private sector; jobs concentrated in towns; dzongkhags lack funds, capacity and plans for local jobs; skills mismatch; preference for civil service; reliance on foreign workers", "marks": 4}, {"point": "Opinion and suggestions (local enterprises, agro-processing, tourism, cottage industries, TVET reform, dignity of labour, monitoring of dzongkhag targets)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-employment'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The great Victoria Desert is located in', null, 'The Great Victoria Desert lies in Western Australia and South Australia; it is Australia''s largest desert.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-geography'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Australia', true, 1), ('B', 'West Africa', false, 2), ('C', 'North America', false, 3), ('D', 'Canada', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The luminous coloured ring, surrounding the sun is called the', null, 'The corona is the Sun''s outer atmosphere, seen as a glowing ring around the Sun during a total solar eclipse.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-science'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Comet', false, 1), ('B', 'Asteroid', false, 2), ('C', 'Nebula', false, 3), ('D', 'Corona', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following organisations is NOT a constitutional body?', null, 'The Constitution establishes the Election Commission, Royal Audit Authority, Royal Civil Service Commission and Anti-Corruption Commission (Articles 24-27); the National Environment Commission is set up by law, not by the Constitution.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'National Environment Commission', true, 1), ('B', 'Royal Audit Authority', false, 2), ('C', 'Royal Civil Service Commission', false, 3), ('D', 'Anti Corruption Commission', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United States dropped atomic bombs on the Japanese cities of Hiroshima and Nagasaki in', null, 'Hiroshima was bombed on 6 August 1945 and Nagasaki on 9 August 1945.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-history'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1941', false, 1), ('B', '1942', false, 2), ('C', '1945', true, 3), ('D', '1940', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The North Atlantic Treaty Organization (NATO) is an intergovernmental military alliance based on the North Atlantic Treaty. When was NATO signed?', null, 'The North Atlantic Treaty was signed in Washington on 4 April 1949.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-organisations'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1990', false, 1), ('B', '1949', true, 2), ('C', '1950', false, 3), ('D', '1948', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is known as the father of Modern Medicine?', null, 'The Greek physician Hippocrates is called the father of medicine; Euclid, Pythagoras and Eratosthenes were mathematicians.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-people'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Euclid', false, 1), ('B', 'Erastosthenes', false, 2), ('C', 'Pythagoras', false, 3), ('D', 'Hippocrates', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Whenever the National Assembly is dissolved, the Druk Gyalpo shall appoint an Interim Government headed by a Chief Advisor to enable the Election Commission to hold free and fair election. Who shall be the Chief Advisor as per the Constitution?', null, 'Under Article 19 the Chief Justice of Bhutan is appointed Chief Advisor of the Interim Government, as in 2013, 2018 and 2023.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Attorney General', false, 1), ('B', 'Chairperson of the National Council', false, 2), ('C', 'Chairperson of the Royal Privy Council', false, 3), ('D', 'Chief Justice of Bhutan', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Olympic games were first held in ________ by the Greeks in honour of God Zeus at Mount Olympus in Greece.', null, 'The first recorded ancient Olympic Games were held in 776 BC (at Olympia, in honour of Zeus).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-sports-history'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '780 BC', false, 1), ('B', '790 BC', false, 2), ('C', '776 BC', true, 3), ('D', '800 BC', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who invented the first practical steam powered railroad locomotive in 1814?', null, 'George Stephenson built his first locomotive, Blucher, in 1814.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-inventions'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'George Stephenson', true, 1), ('B', 'Henry Ford', false, 2), ('C', 'Benjamin Franklin', false, 3), ('D', 'Thomas Edison', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many bones does a typical adult human skeleton consist of?', null, 'An adult skeleton typically has 206 bones.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-science'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '206', true, 1), ('B', '205', false, 2), ('C', '203', false, 3), ('D', '202', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who said, "This country isn''t just carbon neutral, it is carbon negative"?', null, 'Prime Minister Tshering Tobgay said this about Bhutan in his February 2016 TED talk.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-environment'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Agriculture and Forests Minister Lyonpo Yeshey Dorji', false, 1), ('B', 'Prime Minister Lyonchen Tshering Tobgay', true, 2), ('C', 'Health Minister Lyonpo Tandin Wangchuk', false, 3), ('D', 'National Environment Commission Secretary Chencho Norbu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What official title was Catherine given when she married Prince William?', null, 'On their marriage in 2011 Catherine became the Duchess of Cambridge; since September 2022 she has been the Princess of Wales.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-people'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Queen of Cambridge', false, 1), ('B', 'The Queen of England', false, 2), ('C', 'The Duchess of England', false, 3), ('D', 'The Duchess of Cambridge', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who was the Astronaut who stepped on the moon with his left foot in 1969?', null, 'Neil Armstrong stepped onto the Moon first, with his left foot, on 21 July 1969 (Apollo 11).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-space'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buzz Aldrin', false, 1), ('B', 'Yuri Collins', false, 2), ('C', 'Neil Armstrong', true, 3), ('D', 'Sally Ride', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which organ produces insulin?', null, 'Insulin is produced by the beta cells of the islets of Langerhans in the pancreas.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-health'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Pancreas', true, 2), ('C', 'Kidney', false, 3), ('D', 'Liver', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following organisations is Bhutan NOT a member of?', null, 'Bhutan is a member of ICAO, SAARC and WIPO; ASEAN is an association of Southeast Asian countries.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-foreign-relations'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ASEAN', true, 1), ('B', 'WIPO', false, 2), ('C', 'ICAO', false, 3), ('D', 'SAARC', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which ocean did the Titanic sink on 15 April 1912 after hitting an iceberg?', null, 'The Titanic sank in the North Atlantic Ocean on its first voyage.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-history'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pacific Ocean', false, 1), ('B', 'Atlantic Ocean', true, 2), ('C', 'Southern Ocean', false, 3), ('D', 'Arctic Ocean', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year did Euro coins and banknotes enter circulation?', null, 'The euro was introduced for accounts in 1999; coins and notes entered circulation on 1 January 2002.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-economy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1993', false, 1), ('B', '1960', false, 2), ('C', '2002', true, 3), ('D', '1999', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who wrote David Copperfield?', null, '''David Copperfield'' (1850) is a novel by Charles Dickens.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-literature'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "source": {"title": "BCSE 2016 Main Examination, General category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'D.H. Lawrence', false, 1), ('B', 'George Bernard Shaw', false, 2), ('C', 'Anton Chekhov', false, 3), ('D', 'Charles Dickens', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'The election of a President of the United States is followed closely all over the world, including in small countries far from America.

In your opinion, why does a US presidential election matter to a small country like Bhutan? Justify your answer with practical reasons. (10 marks)', 'In my opinion a US presidential election matters to Bhutan, even though we have no formal diplomatic relations with the United States, because the policies of the world''s largest economy and military power reach every country.

1. The economy: US decisions on trade, interest rates and the dollar affect global growth, oil prices and exchange rates. Since the Ngultrum is pegged to the Indian rupee and India trades heavily with the US, changes in America reach Bhutan through India, affecting prices of fuel and imported goods.
2. Climate change: Bhutan is highly exposed to glacial melting and floods. Whether a US president supports or withdraws from agreements such as the Paris Agreement affects global emissions and climate finance for vulnerable countries.
3. Aid and the UN: the US is a major funder of UN agencies, global health programmes and development banks that support Bhutan''s projects.
4. People: many Bhutanese study or work in the US, and US visa and immigration policies affect them; American tourists are also an important market for high-value tourism.
5. Peace and security: US relations with China and India affect stability in our region.
6. Democracy: as a young democracy, Bhutan can learn from both the strengths and weaknesses of American elections - peaceful transfer of power, but also polarisation and misinformation.

So, while Bhutanese cannot vote in it, a US election can influence our economy, environment and people; it is wise to follow it and understand its effects.', null, '[{"point": "Clear opinion (it matters, or matters only indirectly) stated", "marks": 1}, {"point": "Economic reasons: US policy affects the global economy, oil prices, the dollar and interest rates, trade rules, and through India the Indian rupee and Bhutan''s economy; tourism from the US", "marks": 3}, {"point": "Global issues: climate change commitments (Paris Agreement), development aid and funding of UN agencies, global health, security and peace in Asia", "marks": 3}, {"point": "People and values: Bhutanese students and workers in the US, visa and immigration policy; example of democracy and peaceful transfer of power; conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-world-affairs'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section C Question 2 of the 2016 paper (asked candidates to predict the result of the November 2016 US election - out of date). Opinion question; no contested facts."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2n', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C2n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C2n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C2n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C2n';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Paris Agreement on climate change was adopted at COP21 in the year', null, 'The Paris Agreement was adopted on 12 December 2015 at COP21 and entered into force in November 2016.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-environment'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or flawed item of the 2016 paper. Source: UNFCCC, ''The Paris Agreement'', https://unfccc.int/process-and-meetings/the-paris-agreement"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2018', false, 1), ('B', '2015', true, 2), ('C', '2012', false, 3), ('D', '2009', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which part of the human brain mainly controls balance and coordination of movement?', null, 'The cerebellum, at the back of the brain, coordinates movement and balance; the medulla controls breathing and heartbeat.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-science'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or flawed item of the 2016 paper. Source: MedlinePlus (US National Library of Medicine), ''Brain components'', https://medlineplus.gov/ency/imagepages/9549.htm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2016, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypothalamus', false, 1), ('B', 'Cerebrum', false, 2), ('C', 'Cerebellum', true, 3), ('D', 'Medulla oblongata', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;
