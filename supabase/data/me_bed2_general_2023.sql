-- ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

Parents choose to enroll their kids in day schools because the use of cell phones is restricted in boarding schools. Discuss how parents and teachers in Bhutan can collaborate to significantly impact students'' wholesome development.', 'Outline (1000-word essay):
Introduction - Many Bhutanese parents now prefer day schools, partly because boarding schools restrict mobile phones. Whatever the school, a child''s wholesome development - academic, physical, social, emotional and moral - depends on home and school working together, as GNH-inspired education intends.
Why collaboration matters - Children spend most of their waking hours split between home and school. If the two give different messages (for example about phone use, study time or values), children become confused and exploit the gaps. Phones can support learning but also bring distraction, gaming, cyberbullying and harmful content.
How parents and teachers can collaborate - Communicate regularly through parent-teacher meetings, class groups and calls, not only when problems occur; agree on shared rules for phones and screen time (no phones at meals or bedtime, use for study); set routines for homework and reading and check them together; watch jointly for changes in behaviour, wellbeing, substance use or online risks and act early, with counsellors where needed.
Beyond academics - Involve parents in school events, sports, cultural programmes and community service; hold sessions on parenting and digital citizenship; teach values such as respect, responsibility and compassion consistently at home and school; parents and teachers model the behaviour they expect, including their own phone habits.
Conclusion - Choosing a day or boarding school matters less than the partnership around the child. When parents and teachers share goals, rules and information, students grow into balanced, responsible and happy individuals.', null, '[{"point": "Introduction: the trend (preference for day schools, phone access) and what wholesome development means (academic, physical, social, emotional, moral/ spiritual - GNH education)", "marks": 4}, {"point": "Why collaboration matters: children''s time is split between home and school; consistent values and rules; phones as both tool and distraction", "marks": 5}, {"point": "Ways to collaborate: regular communication (PTMs, apps/ groups), shared rules on phones and screen time, homework and study routines, joint monitoring of behaviour, wellbeing and substance/ online risks", "marks": 9}, {"point": "Further ways: involving parents in school events, values education, sports, culture and community service; parenting/ digital-citizenship sessions; counselling referrals; teachers as role models", "marks": 6}, {"point": "Conclusion", "marks": 3}, {"point": "Coherent essay of about 1000 words", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Promoting diversity and inclusivity in STEM education empowers our younger generation with a promising tomorrow. How can such an approach benefit young students and society as a whole?', 'Outline (1000-word essay):
Introduction - STEM (science, technology, engineering and mathematics) drives the modern economy. Diversity and inclusivity mean that every learner - girls and boys, rural and urban, rich and poor, with or without disabilities - has a real chance to learn and succeed in STEM.
Benefits to students - Fair access to good teaching, laboratories and technology; confidence and higher aspirations, especially for girls and rural students who rarely see themselves as scientists or engineers; diverse classrooms where different perspectives improve creativity and problem-solving; skills for future careers in a digital economy.
Benefits to society - A larger pool of talent instead of a narrow few; innovations designed for all users; economic growth and self-reliance as Bhutan builds its digital economy and Gelephu Mindfulness City; reduced inequality and stronger social cohesion; more people able to tackle national challenges such as climate change, health and disaster risk.
How to promote it - Female and local role models and mentors; scholarships for disadvantaged learners; laboratories, ICT and connectivity for rural schools; inclusive teaching and assistive technology; challenging stereotypes about who is ''good at maths''; STEM clubs, fairs and competitions open to all.
Conclusion - Inclusive STEM education unlocks every young person''s potential and builds a fairer, more innovative and prosperous Bhutan - truly a promising tomorrow.', null, '[{"point": "Introduction: STEM and what diversity and inclusivity mean (gender, rural/ urban, economic background, disability, learning styles)", "marks": 4}, {"point": "Benefits to students: equal opportunity and access, confidence and aspiration (especially girls and rural learners), diverse perspectives improve creativity and problem-solving, skills for future jobs", "marks": 9}, {"point": "Benefits to society: larger talent pool, innovation that serves everyone, economic growth/ self-reliance (digital economy, GMC), reduced inequality, solving national problems (climate, health)", "marks": 9}, {"point": "How to promote it: role models and mentoring, scholarships, labs and ICT in rural schools, inclusive teaching and assistive technology, challenging stereotypes, STEM clubs", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow.

The Rise of Artificial Intelligence in Social Media

Artificial Intelligence (AI) has become an indispensable component of the modern world, permeating various industries, including the realm of social media. With its ability to analyze vast amounts of data and understand human behavior, AI has revolutionized the way we interact, share information, and engage with social media platforms.

One of the significant contributions of AI in social media is personalized content curation. AI algorithms analyze user preferences, browsing habits, and social interactions to deliver tailored content to each individual. Social media platforms employ AI to suggest relevant posts, articles, videos, and advertisements that align with the user''s interests, enhancing user experience and maximizing engagement.

Furthermore, AI plays a vital role in content moderation. Social media platforms are faced with the immense challenge of handling massive volumes of user-generated content. AI-powered systems employ natural language processing algorithms to detect and filter out harmful or inappropriate content, such as hate speech, harassment, and graphic imagery. By automating content moderation, AI helps maintain a safer and more inclusive social media environment.

Chatbots and virtual assistants are also becoming increasingly prevalent in social media. AI-powered chatbots can engage in real-time conversations with users, addressing their queries, providing customer support, and even offering personalized recommendations. This automation not only improves response times but also allows businesses to scale their customer service operations effectively.

AI algorithms are also employed in sentiment analysis, enabling social media platforms to gauge public opinion and trends. By analyzing text, emojis, and other indicators, AI can accurately determine the sentiment associated with specific topics, products, or brands. This information is valuable for businesses to understand customer preferences and adapt their strategies accordingly.

Moreover, AI has enhanced targeted advertising on social media. By leveraging user data and AI algorithms, social media platforms can deliver highly personalized advertisements to specific demographic groups or individuals. This level of precision targeting ensures that users are exposed to relevant ads, maximizing the effectiveness of marketing campaigns while providing businesses with a higher return on investment.

However, the rise of AI in social media also raises concerns and challenges. One significant concern is the potential for AI to perpetuate echo chambers and filter bubbles. AI-driven algorithms tend to prioritize content that aligns with a user''s existing beliefs and preferences, creating a personalized bubble that limits exposure to diverse perspectives. This can reinforce biases and hinder critical thinking.

Another challenge is the ethical use of AI in social media. Issues such as data privacy, algorithmic bias, and the impact of AI on job displacement need to be carefully addressed. Striking a balance between personalization and privacy is essential to ensure that AI-powered social media platforms respect user privacy while delivering personalized experiences.

In conclusion, the rise of AI in social media has transformed the way we consume and interact with content. From personalized content curation to content moderation, chatbots, sentiment analysis, and targeted advertising, AI has revolutionized social media platforms, enhancing user experience and providing businesses with valuable insights. However, it is crucial to address concerns surrounding biases, filter bubbles, and ethical considerations to harness the full potential of AI while fostering a safe and inclusive social media environment.

Question I (5 x 1 = 5 marks). Write the letter of the correct answer, e.g. 6 (A).
1. What is one way in which AI has revolutionized social media?
(A) By increasing the number of social media platforms available to general users. (B) By enhancing user experience through personalized content curation. (C) By decreasing the amount of user-generated content. (D) By eliminating the need for human moderators.
2. AI contributes to content moderation on social media platforms by
(A) detecting and filtering out harmful or inappropriate content. (B) prioritizing content that aligns with a user''s beliefs. (C) limiting exposure to diverse perspectives. (D) deleting all user-generated content.
3. What role do chatbots and virtual assistants play in social media?
(A) They create social media platforms with a real-time experience and offer personalized recommendations. (B) They analyze user preferences and user behaviors to recommend timely wide-ranging responses. (C) They engage in real-time conversations, provide support, and make recommendations. (D) They offer personalized advertisements to users.
4. How does AI contribute to targeted advertising on social media?
(A) By delivering highly personalized advertisements based on user data. (B) By deleting all advertisements from social media platforms. (C) By reducing the effectiveness of marketing campaigns. (D) By randomly displaying ads to users.
5. Which one of the following is one concern associated with the rise of AI in social media?
(A) The elimination of all human involvement in social media platforms. (B) The increase in social media platforms without proper regulation. (C) The decrease in user engagement on social media platforms. (D) The perpetuation of echo chambers and filter bubbles. (5 marks)', '1 (B)  2 (A)  3 (C)  4 (A)  5 (D)', null, '[{"point": "1 (B)", "marks": 1}, {"point": "2 (A)", "marks": 1}, {"point": "3 (C)", "marks": 1}, {"point": "4 (A)", "marks": 1}, {"point": "5 (D)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2023-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1. Comment on how the social media landscape would be significantly different in the absence of artificial intelligence. (5 marks)', 'Without AI, feeds would be chronological or generic, so users would have to search for what interests them and platforms would be less engaging. Moderation would depend entirely on human staff and user reports, so hate speech and graphic content would spread more widely and slowly be removed. There would be no chatbots for instant support, advertising would be broad rather than targeted, and businesses would lose insights from sentiment analysis. On the other hand, users would face fewer filter bubbles and less collection of their personal data, so social media might be less addictive and more varied, though less convenient.', null, '[{"point": "No personalisation: chronological/ generic feeds, harder to find relevant content, less engagement", "marks": 2}, {"point": "Moderation, support and advertising would be manual, slower and less precise; harmful content spreads more; businesses lose insights", "marks": 2}, {"point": "But fewer filter bubbles/ less data collection - a balanced comment", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2023-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2. What role can users play in shaping the future of artificial intelligence integration in social media? (5 marks)', 'Users shape AI because algorithms learn from what they click, like and share. By engaging with reliable and varied content, following different viewpoints and reporting hate speech or false information, users push AI towards healthier feeds and break their own filter bubbles. They can protect their privacy by managing settings and limiting the data they share, give feedback to platforms, and demand transparency, fairness and ethical use of AI, including through support for sensible laws. Informed, responsible users make AI serve people rather than exploit them.', null, '[{"point": "Responsible use: report harmful content, think critically, seek diverse views (break filter bubbles)", "marks": 2}, {"point": "Protect privacy: manage settings and data sharing; give feedback, demand transparency and ethical AI, support regulation", "marks": 2}, {"point": "Their choices/ behaviour train the algorithms", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2023-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3. How does the rise of artificial intelligence impact user experience in social media? (5 marks)', 'AI improves user experience by showing posts, videos and ads that match each user''s interests, by filtering out harmful content so platforms feel safer, and by offering instant answers and support through chatbots. However, it can also trap users in filter bubbles that show only views they already hold, reinforce bias, collect large amounts of personal data and keep users scrolling for longer than is good for them. So AI makes social media more convenient and engaging, but users must be aware of its limits.', null, '[{"point": "Positive: personalised content, relevant ads, safer spaces through moderation, instant help from chatbots", "marks": 3}, {"point": "Negative: filter bubbles/ echo chambers, privacy concerns, addiction, bias", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2023-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4. Discuss the potential ethical challenges associated with artificial intelligence in social media. (5 marks)', 'AI on social media relies on huge amounts of personal data, often collected without users fully understanding or consenting, which raises privacy concerns and risks of misuse. Algorithms can be biased, treating some groups unfairly in moderation or advertising, and they can trap users in echo chambers or spread misinformation that manipulates opinion. Automation may replace jobs such as moderators and customer-service staff. Because AI decisions are often a ''black box'', it is hard to hold anyone accountable. Platforms must balance personalisation with privacy, fairness and transparency.', null, '[{"point": "Data privacy and consent; misuse of personal data", "marks": 1.5}, {"point": "Algorithmic bias and unfair treatment; filter bubbles, misinformation and manipulation of opinion", "marks": 2}, {"point": "Job displacement; lack of transparency and accountability; need to balance personalisation and privacy", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2023-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 5. How does artificial intelligence contribute to sentiment analysis in social media, and what are its implications? (5 marks)', 'AI reads large volumes of posts, comments and emojis and classifies the feelings expressed - positive, negative or neutral - about particular topics, products or brands, so platforms can gauge public opinion and spot trends. This helps businesses understand customer preferences and adjust products and marketing, and can help organisations respond to public concerns. However, AI can misread sarcasm, slang or local languages, monitoring people''s opinions raises privacy concerns, and such insights could be used to manipulate opinion, so it must be used carefully.', null, '[{"point": "How: analyses text, emojis and other indicators to judge feelings about topics, products or brands; tracks public opinion and trends", "marks": 2.5}, {"point": "Implications: businesses understand customers and adapt strategies; governments/ organisations read public mood - but privacy, misreading sarcasm/ context, manipulation risks", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2023-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 6. In what ways can artificial intelligence in social media contribute to a more inclusive and diverse online environment? (5 marks)', 'AI can filter out hate speech, harassment and graphic content, making social media safer for women, minorities and other vulnerable groups. It can make platforms accessible through automatic translation, captions for the deaf, image descriptions for the blind and voice tools. If designed well, recommendation algorithms can deliberately show users a range of perspectives and creators from different backgrounds instead of only similar views, breaking filter bubbles. Checking algorithms for bias ensures that all communities are treated fairly.', null, '[{"point": "Moderation removes hate speech and harassment, protecting minorities and vulnerable users", "marks": 2}, {"point": "Accessibility tools: translation, captions, image descriptions, voice; recommending diverse perspectives to counter filter bubbles", "marks": 2}, {"point": "Design to reduce bias/ fair algorithms", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2023-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "They must understand that we can only ______ by taking the offensive."', null, '''Lose'' is the verb (fail to win); ''loose'' means not tight.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lost', false, 1), ('B', 'lose', true, 2), ('C', 'loss', false, 3), ('D', 'loose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "We went to the store, and ______ to a movie."', null, '''Then'' shows order in time; ''than'' is used in comparisons.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'than', false, 1), ('B', 'them', false, 2), ('C', 'thence', false, 3), ('D', 'then', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "My father gave me one piece of ______ - ''Always be on time.''"', null, '''Advice'' is the (uncountable) noun; ''advise'' is the verb.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'advices', false, 1), ('B', 'advice', true, 2), ('C', 'advise', false, 3), ('D', 'adviser', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The doctor listened to the patient''s ______ using a stethoscope to check for any abnormal sounds."', null, '''Breath'' is the noun; ''breathe'' is the verb.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'breathing in', false, 1), ('B', 'breathes', false, 2), ('C', 'breathe', false, 3), ('D', 'breath', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "My favourite ______ item is a colourful notepad for jotting down ideas."', null, '''Stationery'' means writing materials; ''stationary'' means not moving.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'station', false, 1), ('B', 'stationed', false, 2), ('C', 'stationery', true, 3), ('D', 'stationary', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The farmer set up scarecrows in the field to deter the group of crows from damaging the crops." Choose the most suitable meaning of ''group (of crows)''.', null, '''group (of crows)'' means ''murder''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'parliament', false, 1), ('B', 'murder', true, 2), ('C', 'colony', false, 3), ('D', 'convocation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Although Zheden is much too inexperienced for the managerial position, he is a wilful young man and obdurately refuses to withdraw his application." Choose the most suitable meaning of ''obdurately''.', null, '''obdurately'' means ''stubbornly''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'foolishly', false, 1), ('B', 'constantly', false, 2), ('C', 'stubbornly', true, 3), ('D', 'reluctantly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"You cannot become a certified teacher without completing the prerequisite student-teaching assignment." Choose the most suitable meaning of ''prerequisite''.', null, '''prerequisite'' means ''required''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'preferred', false, 1), ('B', 'optional', false, 2), ('C', 'advisable', false, 3), ('D', 'required', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Even though he''d read his manager''s memo several times, he still found his rambling message ambiguous." Choose the most suitable meaning of ''ambiguous''.', null, '''ambiguous'' means ''unclear''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'unclear', true, 1), ('B', 'ridiculous', false, 2), ('C', 'profound', false, 3), ('D', 'inspiring', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The Chief Inspector got to the crux of the issue." Choose the most suitable meaning of ''crux''.', null, '''crux'' means ''crucial point''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'outline', false, 1), ('B', 'unhealthy', false, 2), ('C', 'crucial point', true, 3), ('D', 'opposite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "This evidence proved that her brothers-in-law (was/ were/ are) studying well."', null, '''Brothers-in-law'' is plural and the sentence is in the past: ''were''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'were', true, 1), ('B', 'is', false, 2), ('C', 'was', false, 3), ('D', 'are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "She dropped the package and eagerly (tear/ tore/ torn) back the brown paper wrapping."', null, 'Past simple, parallel with ''dropped'': ''tore''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tear', false, 1), ('B', 'torn', false, 2), ('C', 'tore', true, 3), ('D', 'tearing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "The teacher, as well as the students, (are/ were/ is) responsible for mass plantation in the school."', null, 'The subject is ''the teacher'' (singular); ''as well as the students'' does not change it: ''is''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'were', false, 1), ('B', 'is', true, 2), ('C', 'be', false, 3), ('D', 'are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "The university professor, who has published several research papers, (teaches/ taught/ teach) advanced physics to graduate students every day."', null, 'Singular subject and a habitual present action (''every day''): ''teaches''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'teaches', true, 1), ('B', 'teach', false, 2), ('C', 'teaching', false, 3), ('D', 'taught', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 150 words: in one paragraph, including the main points, with a short title. (20 marks)

Many people think that traditional cultures will vanish due to the rapid development of new technology. Therefore, it is useless to spend some time for preserving the traditional ways of life. To a certain point, I would agree that modern technology has brought some benefits to our life. But I disagree if we should abandon all the old-fashioned cultures, as I believe that some traditional ways are still beneficial for us.

It is a fact that many traditional ways have disappeared due to the existence of new technology. Many people have abandoned their traditional ways and equipment, as they become more productive with modern tools. For example, instead of using carts and manpower, many farmers in developed countries are using tractors and bulldozers to cultivate their plants these days. By using these machines, it saves a lot of time, money, and energy. Therefore, many people prefer to use modern technology than to maintain the traditional ways.

Despite the benefits of modern technology, some traditional ways of life are still important and valid for our lives nowadays. One of the examples is that people in the past were not concerned about honesty and integrity. In the olden days, people did business based on trust and respect, as they had no contracts signed as they lacked of paper resources and material. In this modern world, legalized agreements became an essential part of a business deal as some parties might do an illegal and inappropriate acts. These kinds of traditional cultures should be preserved and carried forward to the future generation.

In conclusion, to a certain extent, I would agree that some traditional cultures should be abandoned and replaced with technology and modern ways. But, some of the traditional ways are still valid and applicable to the modern world, and it is necessary to maintain and preserve them.', 'Title: Keeping the Best of Tradition
Some people believe that, because technology is developing rapidly and traditional cultures will disappear anyway, there is no point in preserving them. The writer accepts that modern technology has brought benefits but argues that not all traditions should be abandoned. Many old ways have indeed vanished because modern tools are more productive; farmers in developed countries, for example, now use tractors instead of carts and manual labour, saving time, money and energy. However, some traditional values remain important. In the past, business was conducted on trust, honesty and respect without written contracts, whereas today legal agreements are needed because some people act dishonestly. Such values should be preserved and passed on. The writer concludes that while some traditional practices may give way to technology, those that remain useful in the modern world must be maintained. (139 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Some argue traditional cultures will vanish with technology so preserving them is useless; the writer partly agrees technology brings benefits but disagrees with abandoning all tradition", "marks": 5}, {"point": "Technology has replaced many traditional ways because it is more productive (e.g. tractors instead of carts), saving time, money and energy", "marks": 4}, {"point": "Some traditions remain valuable (e.g. business based on trust, honesty and integrity, now replaced by legal contracts) and should be preserved for future generations; conclusion: replace some, keep the useful ones", "marks": 5}, {"point": "One paragraph, own words, within 150 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "Neither the principal nor the teachers ______ aware of the change in the timetable yesterday."', null, 'With ''neither ... nor'' the verb agrees with the nearer subject (''teachers'' - plural), and ''yesterday'' needs the past: ''were''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'were', true, 1), ('B', 'was', false, 2), ('C', 'be', false, 3), ('D', 'is', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
