-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'essay-writing', 'Essay writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'language-and-grammar', 'Language and grammar' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'precis-writing', 'Precis writing' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

The 2012 rupee crisis in Bhutan has been described by many as "serious". In your opinion what are the main causes of this crisis and as a teacher, how would you share some solutions with your students to overcome the problem as an individual citizen?', 'Outline (800-word essay):
Introduction - In 2012 Bhutan ran short of Indian rupees. Because almost all our imports come from India and the ngultrum is pegged to the rupee, banks could not meet the demand for rupees, and the Royal Monetary Authority had to limit rupee exchange and loans. Many called the situation serious because it touched every business and household.
Main causes - Bhutan imports far more from India than it exports to India: vehicles, fuel, construction materials, food and consumer goods. Bank credit grew very fast in the years before 2012, much of it for houses, vehicles and personal consumption, and every loan spent on imports drained rupees. Government spending also rose. The building of hydropower projects brought in rupees but also created large demand for imported materials and services, and delays meant the export earnings came later. Hydropower exports could not yet pay for all imports.
Effects - The RMA restricted loans for housing and vehicles and the government banned the import of some vehicles; construction slowed, businesses struggled and people could not easily get rupees for travel, study or medical treatment in India.
As a teacher - I would explain to students, in simple terms, how imports, loans and the rupee are linked, using everyday examples. Through lessons and projects I would teach the difference between needs and wants, the habit of saving, buying local products, avoiding unnecessary loans and luxury goods, saving fuel and electricity, and supporting local farmers and small businesses. School clubs could run savings schemes and "buy Bhutanese" campaigns, and students could interview shopkeepers about the crisis.
Personal view - The crisis was not only a problem for the government; the spending habits of thousands of individuals added up to it.
Conclusion - If each citizen lives within means, saves and supports local production, Bhutan can be more self-reliant and avoid such crises in future.', null, '[{"point": "Introduction: what the rupee crisis was (Bhutan ran short of Indian rupees to pay for imports from India; the ngultrum is pegged to the rupee) and why it was serious", "marks": 4}, {"point": "Causes: heavy imports from India (vehicles, fuel, construction materials, consumer goods), rapid growth of bank credit for housing, vehicles and consumption, government spending, trade deficit with India, hydropower construction-related imports and delays", "marks": 9}, {"point": "Effects: RMA restrictions on rupee and loans, import ban on vehicles, slowdown in construction and business, hardship for traders and people", "marks": 4}, {"point": "As a teacher: lessons and activities on saving, needs versus wants, buying local products, avoiding unnecessary loans and luxury imports, saving fuel, entrepreneurship, self-reliance", "marks": 7}, {"point": "Personal view and conclusion: each citizen''s habits add up to the national economy", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow. Use your own words as far as possible.

With the inexorable growth of urban and industrial centers, governments have realized that the environment also needs to be preserved. This has given rise to growing demand for urban planners, whose role is to promote the best use of land and resources in a particular area for residential, commercial, institutional, and recreational purposes. Among the major issues they need to address are traffic congestion, air pollution, and the impact of growth and change on a community. They usually have to come up with plans with respect to the construction of new school buildings, public housing, and other kinds of infrastructure[1] like roads and bridges. In some cases, they get involved in environmental issues such as pollution control, wetland preservation, forest conservation, and location of new landfills[2].

They may also be consulted in the drafting of legislation on environmental, social, and economic issues such as sheltering the homeless, constructing a new park, or providing for new correctional facilities. Planners need to ensure that proposed[3] community facilities such as schools can meet the changing demands over the years. They must keep abreast of[4] the economic and legal issues that pertain to zoning codes, building codes, and environmental regulations. It is part of their job to ensure that builders and developers observe these codes and regulations. And they must also deal with land-use issues created by population movements.

For instance, because of suburban[5] growth and economic development, more new jobs are created outside cities, thus creating a need for more public transport vehicles to bring workers to their workplaces. Thus, planners need to develop transportation models[6] for this and justify them to planning boards and the public.

The demand for urban planners has, therefore, greatly increased these days. In 2004, a total of 75 colleges and universities in the United States offered an accredited master''s degree program, and 16 offered an accredited bachelor''s degree program in urban or regional planning. These programs need to be accredited by the Planning Accreditation Board, which consists of representatives of the American Institute of Certified Planners, the American Planning Association, and the Association of Collegiate Schools of Planning. A minimum of two years of study is required by most graduate programs in planning.

Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. The primary purpose of the above passage is to: (A) argue for preservation of the natural surroundings (B) show the importance of urban planners in society (C) point out the failures of some university curricula (D) communicate the author''s preference for urbanization
2. The urban planner primarily deals with: (A) maximizing use of every available space within a particular area (B) avoidance of legal problems when building infrastructures (C) finding for the client, suitable places for business investment (D) designing structures that do least damage to the environment
3. The tone of the above passage can best be described as: (A) Objective (B) Conciliatory (C) Skeptical (D) Apologetic
4. (New question) According to the first paragraph, which of these is given as an example of infrastructure? (A) wetlands (B) roads and bridges (C) landfills (D) zoning codes
5. In the passage, the word "landfills" as numbered [2] means: (A) sites for new city (B) sites for solid waste disposal (C) low land (D) high land
6. In the passage, the word "proposed" as numbered [3] means: (A) implemented (B) suggested (C) developed (D) ask for marriage
7. In paragraph 2, the description about urban planners can be best described as: (A) Argumentative (B) Indifferent (C) Annoying (D) Prescriptive
8. The closest meaning of the line "They must keep abreast of" as numbered [4] in the passage is: (A) keep improving (B) keep close to chest (C) stay up-to-date (D) be outmoded
9. "...builders and developers observe these codes and regulations." This excerpt from paragraph 2 refers to: (A) zoning codes (B) building codes (C) environmental regulations (D) all of the above
10. The word "suburban" as numbered [5] in the passage means: (A) undeveloped area (B) underground portion (C) mountainous area (D) city outskirts
11. Planners need to develop "transportation models" as numbered [6] in the passage means: (A) forecast of supply and demand for travel (B) forecast of metro network (C) forecast of commuter bus network (D) forecast use of human models to advertise transportation system
12. With reference to paragraph 3 of the above passage, what is the consequence when the suburban areas become more developed? (A) the standard of living in the city goes down significantly (B) more jobs are created outside the city area (C) neighbourhoods within the city become more congested (D) the need for public transport decreases considerably
13. Recognizing the demand for urban planners, colleges and universities offered courses in: (A) Transportation models planning (B) Urban or regional planning (C) Zoning and building codes planning (D) Public housing planning
14. In the above passage, the author portrays urban planners in society as: (A) handsome (B) useless (C) optional (D) important
15. (New question) According to the passage, why has the demand for urban planners grown? (A) Cities and industries keep growing while the environment must also be preserved. (B) Universities in the United States began offering more courses. (C) Builders and developers refuse to follow building codes. (D) Fewer people now live in suburban areas. (15 marks)', 'Answers: 1 B, 2 A, 3 A, 4 B, 5 B, 6 B, 7 D, 8 C, 9 D, 10 D, 11 A, 12 B, 13 B, 14 D, 15 A
1: the passage explains why urban planners are needed and in demand. 2: planners ''promote the best use of land and resources'' - (a) is the only option close to this. 4: ''other kinds of infrastructure like roads and bridges''. 7: the paragraph lists what planners ''need to'' and ''must'' do - it prescribes. 9: ''these codes and regulations'' = zoning codes, building codes and environmental regulations. 11: transportation models forecast how many people will travel and what transport is needed. 15: growth of urban and industrial centres plus the need to preserve the environment ''has given rise to growing demand for urban planners''.', null, '[{"point": "1 B", "marks": 1}, {"point": "2 A", "marks": 1}, {"point": "3 A", "marks": 1}, {"point": "4 B", "marks": 1}, {"point": "5 B", "marks": 1}, {"point": "6 B", "marks": 1}, {"point": "7 D", "marks": 1}, {"point": "8 C", "marks": 1}, {"point": "9 D", "marks": 1}, {"point": "10 D", "marks": 1}, {"point": "11 A", "marks": 1}, {"point": "12 B", "marks": 1}, {"point": "13 B", "marks": 1}, {"point": "14 D", "marks": 1}, {"point": "15 A", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Q I 2: key (a) ''maximizing use of every available space'' is the closest option to ''promote the best use of land and resources'' - editor please confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2012-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 8.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 5.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 2.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1) By portraying the growing demand for urban planners in society, what does the author say about their role in urban and suburban areas? (re-marked from 8 to 5 marks) (5 marks)', 'The author shows urban planners as essential. In cities they plan the best use of land and resources for homes, business, institutions and recreation; they tackle traffic congestion, air pollution and the effects of growth; they plan schools, public housing, roads and bridges, and they help with environmental issues such as pollution control, wetlands, forests and the location of landfills. They advise on laws, make sure community facilities can meet changing needs, and see that builders follow zoning, building and environmental codes. In suburban areas, where growth creates new jobs outside the city, they plan public transport through transportation models and justify them to planning boards and the public.', null, '[{"point": "Plan the best use of land and resources for residential, commercial, institutional and recreational purposes", "marks": 1.5}, {"point": "Deal with traffic congestion, air pollution and the impact of growth; plan schools, housing, roads and bridges; environmental issues (pollution, wetlands, forests, landfills)", "marks": 1.5}, {"point": "Advise on laws; make sure facilities meet changing needs and that builders follow zoning, building and environmental codes", "marks": 1}, {"point": "In suburban areas: growth creates jobs outside cities, so planners develop transport models and justify them to boards and the public", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2012-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2) The word "proposed" [3] in the excerpt can have more than one meaning. State two meanings of the word in two sentences of your own, and say which meaning it has in the passage. (re-marked from 2 to 5 marks; the last part is added) (5 marks)', '1. Proposed = suggested or put forward for consideration: The principal proposed a new timetable at the staff meeting.
2. Proposed = asked someone to marry: Dorji proposed to Pema on her birthday.
(Another accepted meaning: intended or planned - We proposed to leave early.)
In the passage ''proposed community facilities such as schools'' means facilities that have been suggested or planned but not yet built.', null, '[{"point": "Meaning 1: suggested/ put forward (a plan or idea) - with a correct sentence of the candidate''s own", "marks": 2}, {"point": "Meaning 2: asked someone to marry (or: intended/ planned) - with a correct sentence of the candidate''s own", "marks": 2}, {"point": "In the passage: suggested or planned (community facilities that are planned but not yet built)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2012-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3) If you were the urban planner for Thimphu city, what would you do? Describe the main plans you would make for the city. (first half of the printed 10-mark question, now 5 marks) (5 marks)', 'As Thimphu''s urban planner I would prepare a land-use plan with clear zones for housing, business, institutions and green spaces, and stop building on river banks and unsafe slopes. To ease traffic I would improve the city bus service, build parking, safe footpaths and cycle lanes, and plan bypass roads. I would plan proper waste collection and a safe landfill, reliable water and sewerage, and protect the Wang Chhu and the forests around the city with parks and open spaces. Because people keep moving into Thimphu, I would plan new schools, affordable housing and playgrounds for the growing population.', null, '[{"point": "Land-use plan/ zoning: residential, commercial, institutional and green areas; control of building on unsafe land", "marks": 1.5}, {"point": "Traffic and transport: better public buses, parking, footpaths, cycling, bypass roads", "marks": 1.5}, {"point": "Environment and services: waste management and landfill, water and sewerage, protecting rivers and forests, parks", "marks": 1}, {"point": "Social facilities: schools, affordable housing, recreation; planning for population growth from migration", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2012-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4) As the urban planner for Thimphu city, how would you justify your role and your plans to the public? (second half of the printed 10-mark question, now 5 marks) (5 marks)', 'I would justify my role by showing people clearly what problems planning solves: traffic jams, air and river pollution, unsafe buildings and housing shortages, using data, maps and examples. I would hold public meetings, run surveys and use the media and social media to explain the plans, listen to residents'' concerns and change plans where they are right. I would show the benefits - safer roads, cleaner air, better services, more green space and a city that supports Gross National Happiness - and point to results already achieved. By being open, following the law and working with the Thromde and planning board, I would earn public trust.', null, '[{"point": "Explain the problems the plans solve (traffic, pollution, unplanned growth, housing shortage) with facts and data", "marks": 1.5}, {"point": "Consult the public: meetings, surveys, media; listen to residents and change plans where needed", "marks": 1.5}, {"point": "Show benefits: safety, health, convenience, environment, economy, GNH; show results of earlier plans", "marks": 1}, {"point": "Transparency and following the law/ codes; working with the Thromde and planning board", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2012-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"I really have to go now. I have _________ the doctor."', null, '''Appointment'' begins with a vowel sound, so ''an''; we have an appointment ''with'' a person.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'an appointment with', true, 1), ('B', 'a appointment with', false, 2), ('C', 'an appointment to', false, 3), ('D', 'a appointment to', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pema''s mother gave me ______ advice.', null, '''Advice'' is uncountable: it takes ''some'', not ''a/an'' or ''many''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'some', true, 1), ('B', 'a', false, 2), ('C', 'an', false, 3), ('D', 'many', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Will you have some tea and biscuits?" From the following phrases, choose what the speaker is doing.', null, '''Will you have ...?'' is a polite way of offering something to eat or drink.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'asking permission', false, 1), ('B', 'making a suggestion', false, 2), ('C', 'offering food', true, 3), ('D', 'offering to help', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dorji: It is cold here. Sonam: I know. ______ place is very cold.', null, '''Place'' is singular and near the speakers (''here''), so ''this''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'That', false, 1), ('B', 'This', true, 2), ('C', 'Those', false, 3), ('D', 'These', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"I think that is _______ thing to say about your friend."', null, 'A singular countable noun (''thing'') needs an article; ''awful'' begins with a vowel sound, so ''an awful''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'awfull', false, 1), ('B', 'a awful', false, 2), ('C', 'awful', false, 3), ('D', 'an awful', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the suitable preposition to fill in the blank: The bicycles at the shop are available ________ hire at Nu.50 an hour.', null, 'The fixed phrase is ''for hire''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at', false, 1), ('B', 'on', false, 2), ('C', 'for', true, 3), ('D', 'by', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the suitable preposition to fill in the blank: I have heard ________ that temple before.', null, '''Hear of'' something = know that it exists.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'of', true, 1), ('B', 'at', false, 2), ('C', 'with', false, 3), ('D', 'on', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the suitable preposition to fill in the blank: Winter reading programme is available _______ those above 8 years of age.', null, 'Something is ''available to'' people who may use it.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'by', false, 1), ('B', 'at', false, 2), ('C', 'on', false, 3), ('D', 'to', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the suitable preposition to fill in the blank: The girl ________ jeans and brown jacket seems happy.', null, '''In'' + clothes describes what someone is wearing.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on', false, 1), ('B', 'in', true, 2), ('C', 'by', false, 3), ('D', 'at', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''naive'' correctly (in a way that shows its meaning)?', null, '''Naive'' means too ready to believe others; lacking experience of life.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The mountain was so naive that nobody could climb it.', false, 1), ('B', 'The naive boy believed every story the stranger told him.', true, 2), ('C', 'We need a naive knife to cut the meat.', false, 3), ('D', 'She naive the letter before posting it.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''misconstrue'' correctly (in a way that shows its meaning)?', null, '''Misconstrue'' (verb) means to understand someone''s words or actions wrongly.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Please do not misconstrue my silence as agreement.', true, 1), ('B', 'They misconstrue happily all evening in the garden.', false, 2), ('C', 'The misconstrue of the bridge took two years.', false, 3), ('D', 'He was very misconstrue at the party.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''evolution'' correctly (in a way that shows its meaning)?', null, '''Evolution'' (noun) means gradual development over time.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'She evolution her homework before dinner.', false, 1), ('B', 'The evolution teacher evolutioned the class.', false, 2), ('C', 'He felt very evolution after the long walk.', false, 3), ('D', 'The evolution of the mobile phone over twenty years has been remarkable.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''amorous'' correctly (in a way that shows its meaning)?', null, '''Amorous'' means showing or feeling romantic love.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'She was amorous at the loss of her money and wept.', false, 1), ('B', 'The amorous rain flooded the fields.', false, 2), ('C', 'The amorous young man wrote love poems to his girlfriend every day.', true, 3), ('D', 'The amorous rock rolled down the hill.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the extract given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

Globalization (By Colin Stief)

If you look at the tag on your shirt, chances are you would see that it was made in a country other than the one in which you sit right now. What''s more, before it reached your wardrobe, this shirt could have very well been made with Chinese cotton sewed by Thai hands, shipped across the Pacific on a French freighter crewed by Spaniards to a Los Angeles harbor. This international exchange is just one example of globalization, a process that has everything to do with geography.

Globalization and Its Characteristics

Globalization is the process of increased interconnectedness among countries most notably in the areas of economics, politics, and culture. McDonalds in Japan, French films being played in Minneapolis, and the United Nations, are all representations of globalization.

The idea of globalization may be simplified by identifying several key characteristics:

Improved Technology in Transportation and Telecommunications

What makes the rest of this list possible is the ever-increasing capacity for and efficiency of how people and things move and communicate. In years past, people across the globe did not have the ability to communicate and could not interact without difficulty. Nowadays, a phone, instant message, fax, or video conference call can easily be used to connect people. Additionally, anyone with the funds can book a plane flight and show up half way across the world in a matter of hours. In short, the "friction of distance" is lessened, and the world begins to metaphorically shrink.

Movement of People and Capital

A general increase in awareness, opportunity, and transportation technology has allowed for people to move about the world in search of a new home, a new job, or to flee a place of danger. Most migration takes place within or between developing countries, possibly because lower standards of living and lower wages push individuals to places with a greater chance for economic success. Additionally, capital (money) is being moved globally with the ease of electronic transference and a rise in perceived investment opportunities. Developing countries are a popular place for investors to place their capital because of the enormous room for growth.', 'Title: A Shrinking World
Globalization is the growing interconnection of countries in economics, politics and culture; a single shirt may combine cotton, labour, ships and crews from several nations. Its key feature is better transport and telecommunication: phones, the internet and video calls link people instantly, and air travel crosses the world in hours, so distance matters less and the world seems to shrink. It also brings movement of people and money. Better awareness and transport let people migrate for homes, jobs or safety, mostly within or between developing countries, while capital moves electronically, often to developing countries that offer great room for growth.', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Globalization: growing interconnection of countries in economics, politics and culture (e.g. a shirt made of materials and labour from many countries)", "marks": 5}, {"point": "Better transport and telecommunication make it possible: people communicate and travel easily, the ''friction of distance'' falls and the world shrinks", "marks": 5}, {"point": "People move for homes, jobs or safety (mostly within/ between developing countries); capital moves electronically, especially to developing countries with room for growth", "marks": 4}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Modern education in Bhutan has completed more than a hundred years. In your opinion, what have been its greatest achievements, and what should be its priorities in the years ahead?', 'Outline (800-word essay):
Introduction - Modern education in Bhutan began with a small school at Haa in 1914 and grew quickly after the 1960s under His Majesty the Third Druk Gyalpo, the Father of Modern Education. More than a century later its achievements are great, but new challenges call for new priorities.
Achievements - Schools now reach almost every gewog; basic education is free; enrolment and literacy have risen from very low levels; boys and girls attend school in nearly equal numbers. Education has produced the Bhutanese teachers, doctors, engineers, civil servants and leaders who run the country. Dzongkha, history and values are part of the curriculum, and the country has its own colleges and university.
Priorities - The focus must move from numbers to quality: strong reading, mathematics and thinking skills. Education must prepare young people for real jobs through vocational and technical skills and entrepreneurship, reducing youth unemployment. Teachers need continuous training and support. Technology should be used well in every school, and the gap between urban and remote schools, and for children with disabilities, must be closed. Our language, culture and GNH values must stay at the heart of schooling.
Personal view - As a Dzongkha teacher I see my role in making students proud of our language while helping them think critically and creatively.
Conclusion - The first century of modern education built the nation; the next must build quality, skills and values together.', null, '[{"point": "Introduction: beginnings of modern education (first modern school at Haa in 1914; growth under the Third King, the Father of Modern Education) and a clear stand", "marks": 4}, {"point": "Achievements: schools across the country, free basic education, high enrolment and literacy, Bhutanese teachers, doctors, engineers and civil servants, Dzongkha and values in the curriculum, colleges and a university", "marks": 10}, {"point": "Priorities: quality over quantity, relevant skills and jobs, technology, teacher development, values and culture, inclusive and equitable education (remote areas, special needs)", "marks": 10}, {"point": "Personal view/ role of teachers", "marks": 3}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'NE3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'NE3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'NE3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'NE3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the suitable preposition to fill in the blank: The students were waiting ______ the bus stop when it began to rain.', null, '''At'' is used for a point or place such as a bus stop.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'in', false, 1), ('B', 'into', false, 2), ('C', 'at', true, 3), ('D', 'on', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''meticulous'' correctly (in a way that shows its meaning)?', null, '''Meticulous'' means very careful and paying attention to every detail.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The meticulous storm destroyed many houses.', false, 1), ('B', 'She keeps meticulous records of every student''s attendance and marks.', true, 2), ('C', 'The river was too meticulous to cross.', false, 3), ('D', 'He meticulous the floor every morning.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN2';
commit;
