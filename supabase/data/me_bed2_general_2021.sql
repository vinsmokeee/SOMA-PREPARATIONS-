-- ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'essay-writing', 'Essay writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'grammar-and-language', 'Grammar and language' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'precis-writing', 'Precis writing' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Elaborate on some effects of fake news and describe some ways to deal with them.', 'Outline (1000-word essay):
Introduction - Fake news is false or misleading information presented as news. Social media lets anyone publish instantly, and sensational stories spread faster than the truth, so fake news has become a serious problem in Bhutan and the world.
Effects - During the COVID-19 pandemic, rumours about lockdowns, cures and vaccines caused panic buying, fear and vaccine hesitancy. False stories damage the reputation of individuals and institutions, create mistrust and divide communities. In elections, fake news can mislead voters and weaken democracy. Fraudsters use fake news and messages to cheat people of money. Constant false information also makes people doubt even true news.
Ways to deal with it - Teach media and information literacy in schools so that students question sources; verify information with official and reliable sources before believing or sharing; think before forwarding messages; platforms should label and remove false content; authorities should give quick, clear official information and act against deliberate spreaders under the law; support professional journalism.
Conclusion - Fake news cannot be eliminated, but an informed, responsible public, supported by reliable media and clear official communication, can greatly reduce its harm.', null, '[{"point": "Introduction: what fake news is and why it spreads (social media, speed, sensationalism)", "marks": 4}, {"point": "Effects: confusion and panic (e.g. COVID-19 rumours), harm to health, damage to reputations, social division and mistrust, threat to elections and democracy, financial scams", "marks": 10}, {"point": "Ways to deal with it: media and information literacy in schools, fact-checking and verifying sources, responsible sharing, platforms'' moderation, laws and official clarification (e.g. BICMA, government pages), trusted journalism", "marks": 10}, {"point": "Conclusion", "marks": 3}, {"point": "Coherent essay of about 1000 words", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Discuss how the trending perceptions of beauty and body standards could be detrimental to the youth especially in terms of health, psychological wellbeing and social behaviour.', 'Outline (1000-word essay):
Introduction - Social media, advertising and celebrities promote narrow ideals of beauty: very slim or muscular bodies, fair and flawless skin, and edited ''perfect'' faces. Young people, who are still forming their identities, are most affected.
Health - Trying to meet these standards leads to crash dieting, skipping meals and eating disorders; some take harmful supplements or steroids; others use skin-whitening creams with harmful chemicals or seek risky cosmetic procedures.
Psychological wellbeing - Constant comparison with filtered images lowers self-esteem and causes body dissatisfaction, anxiety and depression; some young people feel worthless if they do not look a certain way.
Social behaviour - Body shaming and cyberbullying become common; some youth withdraw from sports and social life because they are ashamed of their bodies; others spend excessively on cosmetics and clothes and judge others by appearance rather than character.
Ways forward - Teach media literacy so youth recognise edited images; promote healthy, diverse role models; parents and teachers should praise effort and character, not looks; schools can provide counselling and promote sports and healthy eating.
Conclusion - Beauty standards that ignore health and individuality harm young people; true wellbeing comes from health, confidence and good values.', null, '[{"point": "Introduction: trending beauty and body standards (thinness, fair skin, filters, influencers) and how youth meet them", "marks": 4}, {"point": "Health: unhealthy dieting, eating disorders, steroid and supplement misuse, skin-whitening products, cosmetic procedures", "marks": 7}, {"point": "Psychological wellbeing: low self-esteem, body image dissatisfaction, anxiety, depression, comparison culture", "marks": 7}, {"point": "Social behaviour: bullying and body shaming, withdrawal, materialism and spending, judging others by looks", "marks": 6}, {"point": "Ways forward (media literacy, positive role models, family and school support) and conclusion", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

As per a WHO document (2015) on Bhutan, the prevalence of non-communicable diseases (NCDs) has risen considerably, and now account for about 70% of the reported burden of disease and account for 68% of total deaths. Discuss how this is going to be a huge problem for the country in terms of financial cost and overall health of the nation.', 'Outline (1000-word essay):
Introduction - Non-communicable diseases such as diabetes, hypertension, heart disease, cancers, chronic lung disease and alcohol-related liver disease now cause about 70% of Bhutan''s disease burden and 68% of deaths (WHO, 2015). They are driven by unhealthy diets high in salt, oil and sugar, alcohol and tobacco use, physical inactivity and urban lifestyles.
Financial cost - Because the Constitution guarantees free basic healthcare, the government bears the cost of lifelong treatment, medicines, dialysis, surgery and expensive referrals abroad; these costs keep rising. Families lose income when members fall ill or care for patients, and the economy loses productive workers in their prime.
Overall health - NCDs cause premature deaths, disability and poor quality of life; they strain limited hospitals and health workers; with an ageing population the burden will grow further.
Ways forward - Prevention is cheaper than cure: promote healthy diets and physical activity, reduce alcohol and tobacco use through taxes and awareness, regular screening for blood pressure and sugar, early treatment, and community and school health programmes.
Conclusion - Unless checked, NCDs threaten both the finances of free healthcare and the health of the nation; prevention must be a national priority.', null, '[{"point": "Introduction: NCDs (diabetes, hypertension, heart disease, cancer, chronic lung and liver disease) and the WHO figures; causes (diet, alcohol, tobacco, inactivity, urban lifestyle)", "marks": 5}, {"point": "Financial cost: free healthcare means the state bears rising costs of long-term treatment, dialysis, referrals abroad, medicines; lost productivity and income; burden on families", "marks": 10}, {"point": "Overall health: premature deaths and disability, reduced quality of life, pressure on health workers and facilities, ageing population", "marks": 8}, {"point": "Ways to address it (prevention, screening, healthy lifestyles, taxes on harmful products) and conclusion", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow.

Disability and Health

Key facts

- Over 1 billion people live with some form of disability

- The number of people with disability are dramatically increasing. This is due to demographic trends and increases in chronic health conditions, among other causes.

- Almost everyone is likely to experience some form of disability - temporary or permanent - at some point in life.

- People with disability are disproportionately affected during the Covid-19 pandemic

- If health services for people with disability exist, they are invariably of poor quality or under resourced.

- There is an urgent need to scale up disability services in primary healthcare, particularly in rehabilitation interventions.

Disability refers to the interaction between individuals with a health condition (e.g. cerebral palsy, Down syndrome and depression) and personal and environmental factors (e.g. negative attitudes, inaccessible transportation and public buildings, and limited social supports).

Disability - a public health issue

Over 1 billion people are estimated to live with some form of disability. This corresponds to about 15% of the world''s population, with up to 190 million (3.8%) people aged 15 years and older having significant difficulties in functioning, often requiring healthcare services. The number of people living with disability is increasing, in part due to ageing populations and an increase in chronic health conditions.

Disability is extremely diverse. While some health conditions associated with disability result in poor health and extensive healthcare needs, others do not. However, all people with disability have the same general healthcare needs as everyone else, and therefore need access to mainstream healthcare services. Article 25 of the UN Convention on the Rights of Persons with Disabilities

(CRPD) reinforces the right of persons with disability to attain the highest standard of healthcare, without discrimination. However, the reality is that few countries provide adequate quality services for people with disability.

Also, very few countries collect data to enable disaggregation by disability in the health sector. This became very apparent during the Covid-19 pandemic where countries failed to include disability consistently in their response to control the pandemic. This left people with disability exposed to three increased risks with devastating consequences: the risks of contracting Covid-19, developing severe symptoms from Covid-19 or dying from the disease, as well as having poorer health during and after the pandemic, whether or not they are infected with Covid-19.

Barriers to healthcare

People with disability encounter a range of barriers when they attempt to access healthcare including the following:

- Prohibitive costs

Affordability of health services and transportation are two main reasons why people with disability do not receive much needed healthcare in low-income countries. Just over half of people with disability are unable to afford healthcare compared to about a third of people without disability. - Limited availability of services

There is a lack of appropriate services for people with disability. Many studies reveal high unmet needs for healthcare among people with disability due to unavailability of services, especially in rural and remote areas.

- Physical barriers

Uneven access to buildings (hospitals, health centers), inaccessible medical equipment, poor signage, narrow doorways, internal steps, inadequate bathroom facilities, and inaccessible parking areas create barriers to healthcare facilities. For example, women with mobility difficulties are often unable to access breast and cervical cancer screening because examination tables are not height-adjustable and mammography equipment only accommodates women who are able to stand.

- Inadequate skills and knowledge of health workers

People with disability were more than twice as likely to report finding healthcare provider skills inadequate to meet their needs, four times more likely to report being treated badly, and nearly three times more likely to report being denied care.

Disability inclusion in the health sector

Very often, disability is not perceived as a public health issue. Therefore, action is not taken towards disability inclusion in the health sector, which is also often overlooked in national disability strategies and action plans to implement and monitor the CRPD. Thus, disability inclusion in the health sector remains a breach in countries'' health agendas.

Ministries of Health need to commit towards disability inclusion. This involves action to achieve equity for people with disability in three areas:

- access to effective health services,

- protection during health emergencies, and,

- access to cross-sectorial public health interventions, such as water, sanitation and hygiene services to achieve highest attainable standard of health.

Governments can improve health outcomes for people with disability by improving access to quality, affordable healthcare services, which make the best use of available resources. As several factors interact to inhibit access to healthcare, reforms in all the interacting components of the healthcare system are required.

Policy and legislation

Assess existing policies and services, identify priorities to reduce health inequalities and ensure disability inclusion in the health sector. Make changes to comply with the CRPD. Establish healthcare standards related to care of persons with disability with enforcement mechanisms.

Financing

Where private health insurance dominates healthcare financing, ensure that people with disability are covered and consider measures to make the premiums affordable. Ensure that people with disability benefit equally from public healthcare programmes. Use financial incentives to encourage healthcare providers to make services accessible and provide comprehensive assessments, treatment, and follow- ups. Consider options for reducing or removing out-of-pocket payments for people with disability who do not have other means of financing healthcare services.

Service delivery

Ensure access to effective promotion, prevention, treatment, rehabilitation and palliative health services. Provide a broad range of environmental modifications and adjustments (reasonable accommodation) to facilitate access to healthcare services. For example, changing the physical layout of clinics to provide access for people with mobility difficulties. Ensure accessibility of any public health information. Empower people with disability to maximize their health by providing information, training, and peer support. Promote community-based rehabilitation (CBR) to facilitate access for people with disability to existing services. Identify groups that require alternative service delivery models, for example, targeted services or care coordination to improve access to healthcare. Human resources

Ensure healthcare workers have the necessary competencies and skills to address the individual needs of people with disability. Integrate disability education into undergraduate and continuing education for all healthcare professionals. Train community workers so that they can play a role in preventive healthcare services. Provide evidence-based guidelines for assessment and treatment.

Data and research

Ensure data disaggregation by disability. Include people with disability in healthcare surveillance. Conduct more research on the needs, barriers, and health outcomes for people with disability. WHO response

In order to improve access to health services for people with disability, WHO:

- guides and supports Member States to increase awareness of disability issues, and promotes the inclusion of disability as a component in national health policies and programmes;

- facilitates data collection and dissemination of disability-related data and information; - develops normative tools, including guidelines to strengthen healthcare;

- builds capacity among health policymakers and service providers;

- promotes scaling up of CBR;

- promotes strategies to ensure that people with disability are knowledgeable about their own health conditions, and that health-care personnel support and protect the rights and dignity of persons with disability.

United Nations Disability Inclusive Strategy

In June 2019, the UN Disability Inclusion Strategy (UNDIS) was launched by the UN Secretary- General to promote ''sustainable and transformative progress on disability inclusion through all pillars of the work of the United Nations''. This strategy requires all UN agencies to ensure that disability inclusion is consistently and systematically mainstreamed into all aspects of work.

WHO welcomes UNDIS and is currently preparing a comprehensive WHO Policy on Disability and Action Plan, committing WHO to become an organization inclusive of people with disabilities in all their diversity and to systematically integrate disability in all programmatic areas, including at the country-level.

Question I (5 x 1 = 5 marks). Write the letter of the correct answer, e.g. 6 (A).
1. (New question) According to the passage, about what percentage of the world''s population lives with some form of disability?
(A) 3.8% (B) 15% (C) 33% (D) 50%
2. Which of the following statements correlates with the information given under ''Physical barriers''?
(A) The building has lifts that can be easily operated by people on wheelchairs. (B) The voice assisted laptops were given to the visually challenged learners. (C) The instructions were printed in large fonts for the elderly participants. (D) The government is training all the teachers to learn sign languages.
3. "Almost everyone is likely to experience some form of disability - temporary or permanent - at some point in life." The above line conveys the message that
(A) every person is certainly suffering from a form of disability. (B) all people likely undergo two forms of disability in their lives. (C) some form of disability could probably affect people every day. (D) most people become prone to disability at one stage of their lives.
4. Which information is NOT given under ''Disability - a public health issue''?
(A) Most people with disability do not get enough health care facilities. (B) Disability as a public health concern is often overlooked by societies. (C) About 15% of the world population is living with some type of disability. (D) During the Covid-19 pandemic, people with disability were at high risks.
5. (New question) Compared with people without disability, people with disability were reported to be about how many times more likely to be treated badly by health workers?
(A) Two times (B) Three times (C) Four times (D) Ten times (5 marks)', '1 (B)  2 (A)  3 (D)  4 (B)  5 (C)
4: that disability is often not perceived as a public health issue is stated under ''Disability inclusion in the health sector'', not under ''Disability - a public health issue''.', null, '[{"point": "1 (B)", "marks": 1}, {"point": "2 (A)", "marks": 1}, {"point": "3 (D)", "marks": 1}, {"point": "4 (B)", "marks": 1}, {"point": "5 (C)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2021-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1. According to the report, what are some causes for the rise in population of people with disability? What can be said about Article 25 of the UN CRPD and its present status? (Two questions of 2 marks each in 2021, joined here.) (5 marks)', 'The number of people with disability is rising mainly because populations are ageing and chronic health conditions are increasing. Article 25 of the UN Convention on the Rights of Persons with Disabilities reinforces their right to the highest attainable standard of healthcare without discrimination; however, at present few countries actually provide adequate, good-quality services for people with disability, so the right is not yet fully realised.', null, '[{"point": "Causes: ageing populations/ demographic trends and the increase in chronic health conditions", "marks": 2.5}, {"point": "Article 25 gives persons with disability the right to the highest standard of healthcare without discrimination; but in reality few countries provide adequate quality services", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2021-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2. As per the report, people with disability face hindrances even while availing healthcare services. Explain any three in your own words. (5 marks)', 'First, cost: many people with disability, especially in poor countries, cannot pay for treatment or for transport to reach a health centre. Second, services are often simply not available, particularly in rural and remote areas. Third, physical barriers block them - steps, narrow doors, unsuitable toilets and equipment such as examination tables that cannot be lowered. (Also: health workers often lack the skills to meet their needs, and they are more likely to be treated badly or refused care.)', null, '[{"point": "Barrier 1 explained (e.g. cost of care and transport)", "marks": 2}, {"point": "Barrier 2 explained (e.g. services unavailable, especially in rural areas)", "marks": 1.5}, {"point": "Barrier 3 explained (e.g. physical barriers in buildings and equipment, or poorly trained health workers who treat them badly or deny care)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2021-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3. How can nations commit towards disability inclusion? (5 marks)', 'Nations can commit by making their Ministries of Health work for equity for people with disability in three areas: access to effective health services, protection during health emergencies, and access to public health services such as water, sanitation and hygiene. They should reform the whole health system: review policies and laws to comply with the CRPD; make care affordable through insurance and by reducing out-of-pocket payments; make clinics and information accessible and promote community-based rehabilitation; train health workers in disability; and collect data and do research on people with disability.', null, '[{"point": "Health ministries act for equity in three areas: access to effective health services, protection during health emergencies, access to cross-sector public health interventions (water, sanitation, hygiene)", "marks": 2.5}, {"point": "Reforms: policy and legislation (CRPD), financing (insurance, remove out-of-pocket costs), service delivery (accessible clinics, CBR), human resources (training), data and research", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2021-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4. How will having data and research on disability help people living with disability? (5 marks)', 'When health data are broken down by disability and people with disability are included in surveillance, governments can see how many there are, where they live and what health problems and barriers they face, so they are not left out of plans - as happened during the Covid-19 response. Research on their needs, barriers and health outcomes shows which services and changes work, helps target funding and policies correctly, and allows progress to be measured, leading to better and fairer healthcare.', null, '[{"point": "Data disaggregated by disability shows who they are, where they are and what they need; includes them in surveillance and plans (e.g. COVID-19 response)", "marks": 2.5}, {"point": "Research on needs, barriers and outcomes guides policies, funding and services that actually fit them; tracks progress and accountability", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2021-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 5. Why did the people with disability get affected the worst during the pandemic of Covid-19? (5 marks)', 'Very few countries collect health data on disability, so they failed to include people with disability consistently in their Covid-19 response. As a result, people with disability faced three increased risks: a higher risk of catching Covid-19, a higher risk of developing severe symptoms or dying, and poorer health during and after the pandemic even if they were not infected, because regular services and support were disrupted and existing barriers to healthcare became worse.', null, '[{"point": "Countries did not collect disability data or include disability in their pandemic response", "marks": 2}, {"point": "Three increased risks: catching Covid-19, severe illness or death, poorer health during and after the pandemic even if not infected (disrupted services, barriers)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2021-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 6. Identify and explain any two areas that you can think of how the UN Disability Inclusion Strategy can be adopted in our schools. (5 marks)', 'First, physical access: schools can be made accessible with ramps, wide doors, accessible toilets and ground-floor classrooms, so that students with mobility difficulties can attend and move independently. Second, inclusive teaching: teachers can be trained in special educational needs, use differentiated teaching, assistive devices (Braille, hearing aids, large print) and flexible assessment, and schools can run awareness programmes so that students with disability are included in all activities, including sports and clubs, without discrimination.', null, '[{"point": "Area 1 explained (e.g. accessible infrastructure - ramps, toilets, classrooms)", "marks": 2.5}, {"point": "Area 2 explained (e.g. inclusive teaching and assessment, teacher training, assistive devices, SEN programmes, awareness and anti-discrimination, inclusion in sports/ activities)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2021-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The chief guest for the day''s event was the ______ young businessman."', null, '''Eminent'' means famous and respected; ''imminent'' means about to happen.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'eminent', true, 1), ('B', 'emanant', false, 2), ('C', 'immanent', false, 3), ('D', 'imminent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The bowl of chocolates and fruits was sent with ______ by the hotel manager."', null, '''With compliments'' = as a polite gift; ''complements'' = things that complete something.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'compliments', true, 1), ('B', 'complements', false, 2), ('C', 'complaints', false, 3), ('D', 'complement', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The project managers were worried as the ______ focus of their work was being compromised by the demand to complete it before its scheduled time."', null, '''Principal'' (adjective) means main; a ''principle'' is a rule or belief.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'principled', false, 1), ('B', 'principal', true, 2), ('C', 'principle', false, 3), ('D', 'principals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "Rinchen prepared tea for the visitor ______ didn''t want to drink coffee."', null, '''Who'' is the subject of ''didn''t want''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'who', true, 1), ('B', 'whose', false, 2), ('C', 'which', false, 3), ('D', 'whom', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The young monks arranged the butter lamps to be placed on the ______."', null, 'An ''altar'' is the place of offering; ''alter'' means change.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'alteration', false, 1), ('B', 'altered', false, 2), ('C', 'altar', true, 3), ('D', 'alter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable word to complete the sentence: The durian fruit was ______ so everyone complained that it should be removed from the room immediately. It was funny to see the people covering their noses.', null, '''Malodorous'' means bad-smelling.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'scented', false, 1), ('B', 'malodorous', true, 2), ('C', 'unripe', false, 3), ('D', 'overflowing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable word to complete the sentence: All the students were excited to see ______ of elephants during their trip to Manas.', null, 'A group of elephants is called a herd or a parade; a pack is for wolves, a pride for lions.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a pack', false, 1), ('B', 'an army', false, 2), ('C', 'a parade', true, 3), ('D', 'a pride', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable word to complete the sentence: Tshering felt ______ when she was told that her missing dog was found by the police. She could not control her tears of joy.', null, 'After worry ends, one feels relieved.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'relieved', true, 1), ('B', 'satisfied', false, 2), ('C', 'excited', false, 3), ('D', 'surprised', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable word to complete the sentence: Compared to the exciting lifestyles of celebrities, Nima found his life ______ as he concluded that he did the same thing every day of his life.', null, '''Mundane'' means dull and ordinary.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'methodical', false, 1), ('B', 'mundane', true, 2), ('C', 'restrictive', false, 3), ('D', 'continual', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable word to complete the sentence: The local companies knew that in order to ______ the multinational companies'' hold over the market, they needed to make their products superior in quality.', null, '''Enervate'' means to weaken.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vindicate', false, 1), ('B', 'amend', false, 2), ('C', 'outcast', false, 3), ('D', 'enervate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "Kinley along with friends (is/ are/ were) coming over for lunch tomorrow."', null, 'The subject is ''Kinley'' (singular); ''along with friends'' does not change it; ''tomorrow'' needs the present continuous for the future.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'are', false, 1), ('B', 'be', false, 2), ('C', 'were', false, 3), ('D', 'is', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "The office furniture which (is/ was/ were) ordered last week will have to be stored in the big hall till we dispose of the old ones."', null, '''Furniture'' is uncountable (singular) and ''last week'' needs the past: ''was''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'be', false, 1), ('B', 'is', false, 2), ('C', 'was', true, 3), ('D', 'were', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "A big mural depicting lives of the leaders (has/ have/ must) been exhibited in the gallery."', null, 'The subject is ''a big mural'' (singular): ''has been exhibited''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have', false, 1), ('B', 'must', false, 2), ('C', 'has', true, 3), ('D', 'having', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "Sanjay had (spread/ spreaded/ spreading) the rumour that the test was postponed."', null, '''Spread'' has the same past participle: ''had spread''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'spreading', false, 1), ('B', 'spreads', false, 2), ('C', 'spreaded', false, 3), ('D', 'spread', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "The noisy children were reprimanded by their teacher finally. It seemed like she had (has/ had/ have) enough of the chaos created by them!"', null, 'Past perfect of ''have enough'': ''had had enough''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have', false, 1), ('B', 'had', true, 2), ('C', 'having', false, 3), ('D', 'has', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 150 words: in one paragraph, including the main points, with a short title. (20 marks)

The International Olympic Committee (IOC) is a non-profit organisation, dedicated to using the revenue generated from the Olympic Games to assist athletes and develop sport worldwide. It is entirely privately funded and ever since the first modern Olympic Games in Athens in 1896 it has relied upon contributions from commercial partners in order to stage the Olympic Games and support the Olympic Movement. The broadcast coverage of the Games has been the most significant factor in the promotion of the Olympic ideals and the growth of the Olympic Games worldwide. The Games generate substantial revenues almost unparalleled across the sporting world. In total, through the sale of broadcasting and marketing rights, as well as other income streams, the revenue for the Olympiad that spans 2013 to 2016, covering the Olympic Winter Games Sochi 2014 and the Olympic Games Rio 2016, was USD 5.7 billion.

Because the IOC is a non-profit organisation, 90% of the revenues from the Games go straight back into sport and athlete development. In total, around USD 2.5 billion is put towards the staging of the Olympic Games, to ease the financial burden on the host cities. From Athens 2004 to Rio 2016 (Summer Games), and from Salt Lake City 2002 to PyeongChang 2018, the IOC has increased its contribution towards the success of the Games by 60 per cent, allocating a total of USD 1.53 billion for Rio 2016 and USD 887 million for PyeongChang 2018. A considerable sum is also put towards the cost of staging the Youth Olympic Games every two years.

As laid out in the IOC''s Olympic Agenda 2020, supporting athletes is at the heart of the Olympic Movement. This is done during the Olympic Games, through the whole Games-time experience for athletes, the Olympic Village, travel grants and all the support athletes receive throughout the 17 days of competition. But beyond the Games, the IOC''s funds are also used to finance the network of athletes'' commissions across the globe which promotes the empowerment of athletes and enables their voices to be heard. Protecting clean athletes is extremely important to the IOC, and therefore substantial investment is made in the anti-doping ecosystem, with 50 per cent of the World Anti- Doping Agency''s funding coming directly from the IOC, while the other 50 per cent comes from the governments of the world.

The IOC also aims to make success at the Games achievable by everyone, therefore, every Olympic cycle, a substantial portion of the profits from the Games is allocated through the National Olympic Committees (NOCs) directly to helping athletes and coaches from countries with the greatest financial need, as part of the Olympic Solidarity programme. This is particularly vital in the modern sporting world, in which talent and determination alone are not enough to reach the top. High-level coaching, preparation and the ability to travel to competitions are also required. Because of this, as part of the latest Olympic Solidarity Plan - which runs from 2017 to 2020 - more than half a billion dollars is being spent on various global and continental programmes going towards athlete development and coaches'' education to make the Olympic Games more accessible across the globe. Part of this money is used to fund the Olympic scholarship programmes, which provide athletes in need with a monthly training grant as well as travel subsidies to compete in Olympic qualification competitions. In addition, for athletes to progress they also need expert coaching. Between 2012 and 2016, coaches from 172 NOCs had the opportunity to take part in a total of 988 expert technical courses, with 641 coaches receiving scholarships to further their coaching skills and education.', 'Title: Where Olympic Money Goes
The International Olympic Committee is a privately funded, non-profit organisation that relies on commercial partners and, above all, broadcasting rights. The Games earn enormous revenue - USD 5.7 billion for 2013-2016 - and 90% of it returns to sport and athletes. About USD 2.5 billion helps host cities stage the Games, and the IOC''s contribution has risen by 60 per cent in recent Games; it also funds the Youth Olympic Games. Supporting athletes is central: the IOC provides services during the Games, funds athletes'' commissions that give them a voice, and pays half of the World Anti-Doping Agency''s budget to protect clean athletes. Through Olympic Solidarity and the National Olympic Committees, it directs money to athletes and coaches from poorer countries - over half a billion dollars in 2017-2020 - for scholarships, travel grants and coaching courses, making Olympic success achievable for everyone. (145 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "IOC: non-profit, privately funded through commercial partners and broadcasting; huge Games revenue (USD 5.7 billion for 2013-2016)", "marks": 4}, {"point": "90% returned to sport: about USD 2.5 billion to stage the Games and ease host cities'' costs; contributions increased by 60%; Youth Olympic Games", "marks": 4}, {"point": "Support for athletes: Games-time services, athletes'' commissions, 50% of WADA funding for clean sport; Olympic Solidarity through NOCs for countries in need - scholarships, travel grants, coach education", "marks": 6}, {"point": "One paragraph, own words, within 150 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
commit;
