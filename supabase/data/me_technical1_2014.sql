-- ME Paper I (Technical): BCSE 2014, round 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'case-study', 'Case study' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-biodiversity-conservation', 'Topical issues: biodiversity conservation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-foreign-aid', 'Topical issues: foreign aid' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-poverty', 'Topical issues: poverty' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-tobacco-control', 'Topical issues: tobacco control' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'translation-english-to-dzongkha', 'Translation: English to Dzongkha' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL THREE questions.

Keeping Suzanne Chalmers, A Human Resource Case

Thomas Chan hung up the telephone and sighed. The vice-president of software engineering at Advanced Photonics Inc. (API) had just spoken to Suzanne Chalmers, who called to arrange a meeting with Chan later that day. She didn''t say what the meeting was about, but Chan almost instinctively knew that Suzanne was going to quit after working at API for the past four years. Chalmers is a software engineer in Internet Protocol (IP), the software that directs fiber-optic light through API''s routers. It was very specialized work, and Suzanne was one of API''s top talents in that area.

Thomas Chan had been through this before. A valued employee would arrange a private meeting. The meeting would begin with a few pleasantries, then the employee announces that he or she wants to quit. Some employees say they are leaving because of the long hours and stressful deadlines. They say they need to decompress, get to know the kids again, or whatever. But that''s not usually the real reason. Almost every organization in this industry is scrambling to keep up with technological advances and the competition. Employees would just leave one stressful job for another one.

Also, many of the people who leave API join a start-up company a few months later. These start-up firms can be pressure cookers where everyone works 16 hours each day and has to perform a variety of tasks. For example, engineers in these small firms might have to meet customers or work on venture capital proposals rather than focus on specialized tasks related to their knowledge. API now has over 6,000 employees, so it is easier to assign people to work that matches their technical competencies.

No, the problem isn''t the stress or long hours, Chan thought. The problem is money - too much money. Most of the people who leave are millionaires. Suzanne Chalmers is one of them. Thanks to generous stock options that have skyrocketed on the stock markets, many employees at API have more money than they can use. Most are under 40 years old, so they are too young to retire. But their financial independence gives them less reason to remain with API.

The meeting with Suzanne Chalmers took place a few hours after the telephone call. It began like the others, with the initial pleasantries and brief discussion about progress on the latest fiber-optic router project. Then, Suzanne made her well-rehearsed statement: "Thomas, I''ve really enjoyed working here, but I''m going to leave Advanced Photonics." Suzanne took a breath, then looked at Chan. When he didn''t reply after a few seconds, she continued: "I need to take time off. You know, get away to recharge my batteries. The project''s nearly done and the team can complete it without me. Well, anyway, I''m thinking of leaving." Chan spoke in a calm voice. He suggested that Suzanne should take an unpaid leave for two or maybe three months, complete with paid benefits, then return refreshed. Suzanne politely rejected that offer, saying that she needs to get away from work for a while.

Thomas then asked Suzanne whether she was unhappy with her work environment - whether she was getting the latest computer technology to do her work and whether there were problems with coworkers. The workplace was fine, Susanne replied. The job was getting a bit routine, but she had a comfortable workplace with excellent coworkers. Chan then apologized for the cramped workspace, due mainly to the rapid increase in the number of people hired over the past year. He suggested that if Suzanne took a couple of months off, API would give her special treatment with a larger work space with a better view of the park behind the campus like building when she returned. She politely thanked Chan for that offer, but it wasn''t what she needed. Besides, it wouldn''t be fair to have a large workspace when other team members work in small quarters.

Chan was running out of tactics, so he tried his last hope: money. He asked whether Suzanne had higher offers. Suzanne replied that she regularly received calls from other companies, and some of them offered more money. Most were start-up firms that offered a lower salary but higher potential gains in stock options. Chan knew from market surveys that Suzanne was already paid well in the industry. He also knew that API couldn''t compete on share option potential. Employees working in start-up firms sometimes saw their shares increase by 5 or 10 times their initial value, whereas shares at API and other large firms increased more slowly. However, Chan promised Suzanne that he would recommend that she receive a significant raise - maybe 25 percent more - and more stock options. Chan added that Chalmers was one of API''s most valuable employees and that the company would suffer if she left the firm.

The meeting ended with Chalmers promising to consider Chan''s offer of higher pay and stock options. Two days later, Chan received her resignation in writing. Five months later, Chan learned that after a few months traveling with her husband, Chalmers joined a start-up software firm in the area.

Question 1 (5+5=10 marks)
Why didn''t money motivate Suzanne Chalmers to stay with API?', 'Money did not motivate Suzanne because it no longer met any real need of hers.

1. Financial independence: thanks to API''s stock options she was already a millionaire and was paid well by industry standards. Once a person has more money than she can use, an extra 25 percent raise or more options adds very little satisfaction - the value of each additional rupee or dollar falls.

2. Her real needs were higher-order needs. She said the job was "getting a bit routine" and that she needed to "recharge her batteries". In Maslow''s terms her physiological and security needs were fully met; she was seeking self-actualisation - new challenges, growth and meaning. In Herzberg''s terms pay is a hygiene factor: enough of it prevents dissatisfaction but does not motivate; motivators are challenging work, achievement, responsibility and growth.

3. What start-ups offer: start-ups give engineers variety, responsibility, a sense of ownership and the excitement of building something new, plus share options that may rise five to ten times. API, a large firm, could not match that kind of challenge or upside.

4. Chan''s offers missed the point: unpaid leave, a bigger office and a raise addressed comfort and money, not her need for a fresh challenge. She also valued fairness: she refused a bigger workspace than her teammates.

So she left, travelled, and joined a start-up - a choice driven by intrinsic needs, not by money.', null, '[{"point": "Financial independence: already a millionaire through stock options and well paid; more money adds little (diminishing value of money once needs are met)", "marks": 3}, {"point": "Her unmet needs were not financial: job had become routine; she wanted rest, a break, new challenge and growth (higher-order needs, Maslow; pay as a hygiene factor, Herzberg)", "marks": 4}, {"point": "Start-ups offered what API could not: variety, challenge, ownership and a chance of large share gains; Chan''s offers (leave, office, raise) missed her real needs; equity - she refused special treatment", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2014r1-cs', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 2 (5+5=10 marks)
Do financial rewards have any value in situations such as this, where employees are relatively wealthy?', 'Financial rewards still have some value, but they cannot be the main motivator for wealthy employees like Suzanne.

Why their value is limited: when people have more money than they need, extra money brings little extra satisfaction. Their behaviour is driven more by intrinsic rewards - interesting work, challenge, autonomy, learning and a sense of achievement. The case shows this: a 25 percent raise and more options did not keep Suzanne.

Where financial rewards still help:
1. Recognition and status: pay and bonuses tell employees how much the organisation values them. A raise can be a symbol of respect even for a millionaire.
2. Fairness: people compare their rewards with colleagues and the market. Pay that is clearly below others'' causes dissatisfaction and departures, even among the rich (pay as a hygiene factor).
3. Retention design: stock options or bonuses that vest over several years ("golden handcuffs") make leaving costly; profit sharing and team bonuses link rewards to the company''s success and build commitment.
4. Rewarding results: performance-based pay can reward innovation, for example a share of the profits from a new product the employee leads.

Conclusion: for relatively wealthy employees, money works best as part of a package - fair pay plus recognition, challenging projects, autonomy and opportunities to grow. On its own, it has little power to motivate or retain them.', null, '[{"point": "Yes, but limited: they no longer motivate on their own once people are financially independent; intrinsic rewards matter more", "marks": 3}, {"point": "Remaining value: recognition and status (a raise signals worth), fairness/ equity with peers and the market, retention tools (vesting stock options, deferred bonuses), rewarding team/ company performance", "marks": 5}, {"point": "Conclusion: combine financial rewards with challenging work, autonomy, growth and recognition", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2014r1-cs', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 3 (5+5=10 marks)
If you were Thomas Chan, what strategy, if any, would you use to motivate Susan Chalmers to stay at Advanced Photonics Inc?', 'As Thomas Chan, I would focus on Suzanne''s real needs rather than on money and comfort.

1. Listen first: instead of rushing to make offers, I would ask open questions - What would make work exciting for you again? What attracts you to start-ups? - and use regular "stay interviews" with key staff so that problems are spotted before people resign.

2. Redesign her job: since the work had become routine, I would offer her a new challenge - for example leading the next-generation router project, moving to a new technology area, or heading a small innovation team that works like an internal start-up, with its own budget, freedom to decide and a share of the rewards if the product succeeds. This gives her the variety, ownership and excitement she seeks without leaving API.

3. A real break: she said she needs to recharge. I would offer a paid sabbatical of a few months, with a guaranteed role on an exciting project when she returns.

4. Growth and recognition: offer advanced training, conferences, mentoring young engineers, a technical career path (e.g. chief engineer) and public recognition of her contribution.

5. Long-term incentives: if money is used, tie it to the new venture (shares in its success) rather than a plain raise.

If she still decided to go, I would part on good terms and keep in touch, since talented people often return or become partners. I would also apply these lessons to keep other top engineers.', null, '[{"point": "Find the real reason first: listen, ask open questions (stay/ exit interview) rather than offering money and perks", "marks": 2}, {"point": "Job redesign/ challenge: new and challenging project, lead role, job rotation, internal ''start-up'' or innovation team with autonomy, chance to build a product", "marks": 4}, {"point": "Other supports: sabbatical/ paid break with a guaranteed return, career and learning opportunities, recognition, flexible work, long-term incentives tied to a new venture; keep the door open if she still leaves", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2014r1-cs', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The World Health Organization has noted that policy measures such as complete bans on tobacco advertising, promotion and its sponsorship do decrease tobacco use. However, the tobacco industry uses its enormous resources to derail or weaken laws and agreements in various countries and regions. How true is this with reference to the laws on tobacco use in Bhutan? (10 marks)', 'Bhutan is known for having some of the world''s strictest tobacco laws, but its experience shows how hard it is to keep such laws strong.

Strong measures: Bhutan ratified the WHO Framework Convention on Tobacco Control in August 2004, among the first countries to do so, and banned the sale of tobacco nationwide around the same time. The Tobacco Control Act 2010 banned the cultivation, harvesting, manufacture and sale of tobacco, banned advertising and smoking in public places, and allowed only limited imports for personal use with payment of duty.

How the laws were weakened:
1. The Act''s harsh penalties - including prison terms for possessing undeclared tobacco - led to public outcry after early convictions. Parliament amended the law in 2012 and again in 2014, reducing penalties and raising the amount people could hold, though the sales ban remained.
2. A black market grew along the southern border, with tobacco smuggled in and sold at high prices.
3. In 2021, during the COVID-19 pandemic, cross-border smuggling threatened to bring the virus in, so Parliament amended the law to allow the import and sale of tobacco through authorised outlets. Manufacture is still banned and smoking is allowed only in designated areas.

How true is the statement for Bhutan? Bhutan has no tobacco industry of its own, and its laws were not weakened mainly by open industry lobbying as in some countries. The pressure came from enforcement problems, public opinion and smuggling - although the smuggling trade itself serves the interests of the industry across the border.

Way forward: keep the ban on advertising and sponsorship, tax tobacco heavily, enforce smoke-free areas, control new products such as e-cigarettes, and invest in awareness and cessation services.', null, '[{"point": "Bhutan''s strong laws: early ratification of the WHO FCTC (2004), nationwide sales ban (2004/05), Tobacco Control Act 2010 (ban on cultivation, manufacture and sale; advertising and smoking in public places banned)", "marks": 3}, {"point": "How the laws were weakened: harsh penalties and public outcry led to the 2012 and 2014 amendments (lighter penalties, more allowed for personal use); smuggling and a black market; 2021 amendment legalised import and sale (COVID-19 border smuggling)", "marks": 4}, {"point": "Judgement: in Bhutan pressure came mostly from smuggling, enforcement problems and public opinion rather than open industry lobbying (no domestic industry), though the cross-border trade served industry interests; suggestions", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-tobacco-control'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The climate is changing. The earth is warming up, and there is now overwhelming scientific consensus that it is happening, and human-induced. With global warming on the increase and species and their habitats on the decrease, chances for ecosystems to adapt naturally are diminishing. Narrate the Bhutanese story with regard to our efforts in saving our biodiversity. (10 marks)', 'Bhutan''s conservation story is one of the most successful in the world.

1. Values and leadership: Buddhist respect for all life and the vision of the Monarchs placed the environment at the heart of development. Environmental conservation is one of the pillars of Gross National Happiness.

2. Law and policy: Article 5 of the Constitution requires that at least 60 percent of the country remain under forest for all time. The Forest and Nature Conservation Act, environmental clearance for projects and bans on export of raw timber protect forests. In 2009 Bhutan pledged to remain carbon-neutral, and today it absorbs more carbon than it emits.

3. Protected areas: national parks, wildlife sanctuaries, a strict nature reserve and biological corridors linking them cover over half of the country. The Bhutan for Life fund (2017) secures long-term financing for these areas. Community forestry lets villagers manage and benefit from forests.

4. Results: forest cover stays around 70 percent. Bhutan is home to tigers, snow leopards, red pandas, golden langurs, takins and black-necked cranes. The National Tiger Survey of 2021-22 counted 131 tigers, up from 103 in 2015. Phobjikha valley protects the wintering cranes with community support.

5. Challenges: human-wildlife conflict on farms, road and hydropower construction, forest fires, invasive species and climate change, which is melting glaciers and shifting species to higher altitudes.

Conclusion: Bhutan shows that a small country can protect its biodiversity through strong values, law and community participation; it must now balance development carefully and adapt to climate change.', null, '[{"point": "Policy and law: Constitution (at least 60% forest cover for all time; Article 5), Forest and Nature Conservation Act, environmental assessment, GNH and conservation as a pillar; carbon-negative pledge", "marks": 3}, {"point": "Protected areas: national parks, wildlife sanctuaries and biological corridors covering over half the country; Bhutan for Life; community forests", "marks": 3}, {"point": "Results and examples: about 70% forest cover; tiger numbers up (103 in 2015 to 131 in 2021-22); black-necked crane, takin, snow leopard; challenges (human-wildlife conflict, roads, hydropower, climate change) and what more is needed", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-biodiversity-conservation'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In 1970, the world''s rich countries agreed to give 0.7% of their GNI (Gross National Income) as official international development aid, annually. Since that time, despite billions given each year, rich nations have rarely met their actual promised targets. For example, the US is often the largest donor in dollar terms, but ranks amongst the lowest in terms of meeting the stated 0.7% target. Furthermore, aid has often come with a price of its own for the developing nations. What are some of the issues related to aid in Bhutan? (10 marks)', 'Development aid has been vital to Bhutan, but it also brings challenges.

Role of aid: since the First Five-Year Plan (1961), funded almost entirely by India, aid has built Bhutan''s roads, schools, hospitals and hydropower plants. India remains the largest development partner; others include Japan, the European Union, Switzerland, Austria, the ADB, the World Bank and UN agencies.

Issues related to aid in Bhutan:
1. Dependence: a large share of capital spending has relied on grants, which can weaken self-reliance and make plans vulnerable when donors change priorities.
2. Debt: hydropower projects are financed partly by loans; hydropower debt forms a large part of Bhutan''s external debt, and delays and cost overruns increase the burden.
3. Donor priorities and conditions: aid may reflect donors'' interests or come with conditions on policy, procurement or reporting.
4. Tied aid and foreign labour: some aid requires using the donor country''s contractors, goods or workers, so less money and fewer jobs stay in Bhutan.
5. Capacity and sustainability: many projects with different rules strain the small civil service; buildings and equipment built with aid need maintenance that Bhutan must later pay for.
6. Accountability: aid funds must be well managed to avoid waste and corruption.

Way forward: Bhutan graduated from the Least Developed Country category in December 2023, so concessional aid and trade benefits will shrink. Bhutan must raise its own revenue, attract investment, align any aid with national priorities and GNH, and use aid to build lasting capacity rather than dependence.', null, '[{"point": "Role of aid in Bhutan: India as the largest partner (Five-Year Plans, hydropower), other partners (Japan, EU, ADB, World Bank, UN); built roads, schools, hospitals", "marks": 2}, {"point": "Issues: dependence; loans and debt (hydropower debt); donor priorities and conditions; tied aid and foreign contractors/ workers; administrative burden and absorptive capacity; sustainability and maintenance; corruption/ accountability", "marks": 6}, {"point": "Way forward: self-reliance, own revenue, aligning aid with national priorities, LDC graduation (December 2023) and loss of concessional aid", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-foreign-aid'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Frederick Sanger is a twice recipient of the Nobel Prize for', null, 'Frederick Sanger won the Nobel Prize in Chemistry in 1958 (structure of insulin) and in 1980 (DNA sequencing). The other options describe Bardeen, Pauling and Marie Curie.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Physics in 1956 and 1972', false, 1), ('B', 'Physics in 1903 and Chemistry in 1911', false, 2), ('C', 'Chemistry in 1954 and Peace in 1962', false, 3), ('D', 'Chemistry in 1958 and 1980', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'G-15 is an economic grouping of', null, 'The Group of 15 (formed in 1989) is a group of developing (''Third World'') countries for South-South cooperation.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'First World Nations', false, 1), ('B', 'Second World Nations', false, 2), ('C', 'Third World Nations', true, 3), ('D', 'Fourth World Nations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chairmanship/presidency of the UN Security Council rotates among the Council Members', null, 'The presidency of the Security Council rotates monthly among its 15 members in English alphabetical order.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'every month', true, 1), ('B', 'every year', false, 2), ('C', 'every 6 months', false, 3), ('D', 'every 3 months', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The year 1995 is the Golden Jubilee year of which of the following international organisations?', null, 'The United Nations was founded in 1945, so 1995 was its 50th (golden) anniversary.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NAM', false, 1), ('B', 'GATT (now WTO)', false, 2), ('C', 'ASEAN', false, 3), ('D', 'UNO', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who invented the BALLPOINT PEN?', null, 'The Hungarian brothers Laszlo and Gyorgy Biro patented the modern ballpoint pen (1938).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bicc Brothers', false, 1), ('B', 'Biro Brothers', true, 2), ('C', 'Waterman Brothers', false, 3), ('D', 'Write Brothers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the first Asian Winner of the Nobel Prize?', null, 'Rabindranath Tagore won the Nobel Prize in Literature in 1913, the first Asian laureate.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mother Teresa', false, 1), ('B', 'Rajiv Gandhi', false, 2), ('C', 'Rabindranath Tagore', true, 3), ('D', 'C. V. Raman', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who wrote the line: ''A thing of beauty is a joy forever''?', null, 'It is the opening line of John Keats''s poem Endymion (1818).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'William Wordsworth', false, 1), ('B', 'John Keats', true, 2), ('C', 'P.B.Shelley', false, 3), ('D', 'Robert Browing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The intersecting lines drawn on maps and globes are', null, 'Lines of latitude and longitude together form the geographic grid; it is the intersection of the two sets.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'geographic grids', true, 1), ('B', 'None of the above', false, 2), ('C', 'longitudes', false, 3), ('D', 'latitudes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A hole is made in a brass plate and it is heated. The size of the hole will', null, 'On heating the whole plate expands uniformly, so the hole enlarges as if it were made of the same metal.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'remain unchanged', false, 1), ('B', 'first increase and then decrease', false, 2), ('C', 'increase', true, 3), ('D', 'decrease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The moon is a:', null, 'The Moon is Earth''s natural satellite.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Star', false, 1), ('B', 'Satellite', true, 2), ('C', 'Planet', false, 3), ('D', 'Comet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a ship enters a sea from a river, its portion under water will', null, 'Sea water is denser than river water, so the ship needs to displace less volume to float and rises slightly.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decrease', true, 1), ('B', 'Increase and decrease alternately', false, 2), ('C', 'Increase', false, 3), ('D', 'Show no change', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where did Gautama Buddha deliver his first sermon?', null, 'The Buddha gave his first sermon in the Deer Park at Sarnath, near Varanasi (born at Lumbini, enlightened at Bodh Gaya).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bodh Gaya', false, 1), ('B', 'Lumbini', false, 2), ('C', 'Sarnath', true, 3), ('D', 'Vaishali', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of mirror is used by motorists to see the road behind them?', null, 'A convex mirror gives an upright, smaller image with a wide field of view.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Convex', true, 1), ('B', 'Concave', false, 2), ('C', 'Plane', false, 3), ('D', 'Concavo-convex', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2014, "Gaofen-2", an advanced high-definition Earth observation satellite, was launched by which country?', null, 'China launched Gaofen-2 in August 2014 as part of its high-resolution Earth observation system. (Stem tense updated from ''Recently''.)', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Japan', false, 1), ('B', 'Pakistan', false, 2), ('C', 'Russia', false, 3), ('D', 'China', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which city hosted the 2015 European Games, the inaugural edition of the European Games?', null, 'The first European Games were held in Baku, Azerbaijan, in June 2015. (Stem tense updated from ''will host''.)', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zurich', false, 1), ('B', 'Baku', true, 2), ('C', 'Paris', false, 3), ('D', 'Danube', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If you had pogonophobia what would you be afraid of?', null, 'Pogonophobia is an irrational fear of beards (Greek pogon, beard).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bones', false, 1), ('B', 'Nails', false, 2), ('C', 'Hair', false, 3), ('D', 'Beards', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ ཧེ་མ་འཛམ་བུ་གླིང་འདི་ནང་ མི་ཚུ་རང་སོའི་ བསོད་ནམས་ཀྱི་མཐུ་ལས་བརྟེན་ཏེ་ རྒྱལ་ཕྲན་ཡོད་ཚད་ཅིགཔོ་གིས་ གོང་ལུ་བཀུར་བའི་རྒྱལཔོ་ འགྲན་ཟླ་མེདཔ་ བྱང་ཆུབ་སེམས་དཔའི་ སྤྱོད་ཚུལ་དང་ལྡནམ་ཅིག་བྱུང་ནུག། དེ་གིས་ རྒྱལ་སྲིད་ཆོས་བཞིན་དུ་བསྐྱངས་ཏེ་འབད་རུང་། སེམས་ཅན་རང་སོའི་ ལས་ཀྱི་དབང་གིས་ ལོ་ངོ་གཉིས་དེ་ཅིག་གི་རིང་ལུ་ ཆརཔ་རྩ་ལས་ར་ རྐྱབ་མ་བཏུབ་པར་ མི་སེར་ཚུ་ དཀའཝ་སྦོམ་ར་སྤྱད་དགོཔ་བྱུང་ནུག།

དེ་བསྒང་རྒྱལཔོ་གིས་ བྲམ་ཟེ་རྒན་ཤོས་ཚུ་དང་ བློན་པོ་ཚུ་ལུ་ ད་ ཐབས་ལམ་ག་དེ་འབདན་ དྲག་གམ་ཟེར་ གསུངསམ་ད་ དེ་ཚུ་གིས་ སེམས་ཅན་བསད་དེ་ དམར་མཆོད་འབད་བ་ཅིན་ ཡུལ་ལྷ་གཞི་བདག་ཚུ་ ཐུགས་མཉེས་ཏེ་ ཆརཔ་རྐྱབ་འོང་ཟེར་ཞུ་ནུག། རྒྱལ་པོ་གིས་ དམར་མཆོད་འབད་ནི་དེ་ སྲོག་གཅོད་ལེ་ཤ་འབད་དེ་ གཏང་དགོཔ་ཨིནམ་མཁྱེན་ཏེ་ ཐུགས་ལུ་མ་འབབ་རུང་ ནང་ན་ལས་ཐབས་གཞན་ཅིག་བསྒྲིགས། ཕྱི་ཁ་ལས་ དེ་ཚུ་གིས་ ཞུ་མི་དེ་ལུ་ གསན་དོ་བཟུམ་སྦེ་ ཐབས་ཤེས་ཀྱིས་ འབངས་མི་སེར་ཚུ་ དགེ་བ་ལུ་བསྐུལ་ནིའི་དོན་ལས་ ངནི་མི་སྟོང་གི་ དམར་མཆོད་འབད་ནི་སྦེ་ཡོད། ཁྱེད་ཀྱིས་ དེའི་གྲ་སྒྲིག་རྐྱབ་ཤིག་ ཟེར་གསུངསམ་ད། བྲམ་ཟེ་དང་བློན་པོ་ཚུ་འདྲོགས་ཏེ་ ཚར་གཅིག་ལུ་ར་ མི་སྟོང་སྦེ་ དམར་མཆོད་འབད་བ་ཅིན་ འབངས་མི་སེར་ཚུ་ རྣམ་རྟོག་ལང་འོང་ ཟེར་ཞུ་ནུག།

རྒྱལ་པོ་གིས་ དེའི་ཐད་ཁར་ ཁྱེད་ར་རྣམ་རྟོག་ལང་མི་དགོ། དེ་སྦེ་ མ་འགྱོ་བའི་ཉེན་ཁ་ ང་ར་གིས་ཐེག་ཟེར། མི་སེར་ག་ར་བཀུག་བཅུག་ཞིནམ་ལས་ དེ་ཚུ་ལུ། ངནི་མི་སྟོང་གི་མཆོད་སྦྱིན་གཏང་ནི་འབད་སྡོད་ཡོད། དེ་འབདཝ་ད་ ཉེས་པ་ག་ནི་ཡང་མེད་མི་ཚུ་ དེ་སྦེ་འབད་བར་མི་བཏུབ། ད་ འདི་བ་འདི་ ཁྱེད་ར་ཚུ་ལས་ ཁྲིམས་དང་འགལ་མི་ གཡུས་ལུ་གནོདཔ་བཀལ་མི། བཀྲ་མ་ཤིསཔ་ཚུ་ང་གིས་ བྱ་ལྟ་མི་བཏང་སྟེ་ སྤྱོད་ངན་འབད་སར་ མཐོང་པ་ཅིན་ བཟུང་སྟེ་ དམར་མཆོད་འབད་ནི་ཨིན། ཁྱེད་ར་ཚུ་ དྲནཔ་ན་འཐན་བཏོན་ཟེར་བཀའ་གནང་ནུག།

དེ་བསྒང་ འབངས་འཁོར་ཚུ་ ཨིནམ་འདྲས་མནོ་སྟེ་ གནམ་མེད་ས་མེད་འདྲོགས་ནུག། དེ་ལས་ བློན་པོ་ཆ་ཁྱབ་ འཇིགས་སྐྲག་དང་བཅསཔ་སྦེ་ གཟུང་མར་གཏངམ་ད་ ནམ་ར་བལྟ་རུང་ ཁྲིམས་འགལ་འབད་མི་ ག་ཡང་མ་བྱུང་པར་ འབངས་འཁོར་ག་ར་ དགེ་བ་བཅུའི་ ཁྲིམས་ལུ་གནས་ཏེ་ སྡོད་སར་མཐོང་ནུག། འདི་ལུ་ རྒྱལཔོ་ གནམ་མེད་ས་མེད་ ཐུགས་མཉེས་ཏེ་ བང་མཛོད་ཚུ་ཁ་ཕྱེ་ཞིནམ་ལས་ མངའ་འབངས་ག་ར་ལུ་ ཟང་ཟིང་ནོར་གྱི་སྦྱིན་པ་ ཚིམས་སྦེ་བཏང་ནུག། དེ་བཟུམ་ རྒྱལ་སྲིད་ཆོས་བཞིན་བསྐྱངམ་ལས་ ཆར་ཆུ་དུས་སུ་བབས། ལོ་ཕྱུགས་རྟག་ཏུ་ལེགས། ནད་མཚོན་མུ་གེ་ཚུ་ཞི་སྟེ་ བདེ་སྐྱིད་རྫོགས་ལྡན་གྱི་དཔལ་ལུ་ ལོངས་སྤྱོད་དེ་ སྡོད་ནུག། རྒྱལཔོ་ བྱང་ཆུབ་སེམས་དཔའ་དེ་གིས་ ཐབས་ཤེས་ཀྱི་ མཆོད་སྦྱིན་མཛད་གནང་མི་ལུ་ འབངས་འཁོར་ཚུ་ ཡིད་ཆེས་ཀྱི་དད་པ་ཐོབ་སྟེ་ བློན་འབངས་ཚུ་གིས་ བཀྲ་ཤིས་བདེ་ལེགས་དང་བཅསཔ་སྦེ་ ཆེད་བསྟོད་རྐྱབ་ནུག་གོ།

དྲི་བ་དང་པ། གོ་བ་ལེན་ནི། འོག་གི་སྲུང་ལུ་གཞི་བཞག་སྟེ་ དྲི་བ་བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༡༥)
འོག་གི་དྲི་བ་ལྔའི་ལན་བྲིས། (སྐུགས་ ༣x༥=༡༥)

༡- རྒྱལཔོ་གིས་ མི་སྟོང་གི་མཆོད་སྦྱིན་གནང་ནིའི་ ཐུགས་ཐག་བཅད་གནང་མི་དེ་ ག་ཅིའི་དོན་ལུ་ཨིན་ན? (༣)
༢- རྒྱལཔོ་གིས་ དེའི་ཐད་ཁར་ ཁྱེད་རྣམ་རྟོག་ལང་མི་དགོ། དེ་སྦེ་ མ་འགྱོ་བའི་ཉེན་ཁ་ ང་ར་གིས་ཐེག། ཟེར་གསུངས་མི་འདི་ གནད་དོན་ ག་ཅི་ལུ་བརྟེན་ཏེ་ཨིན་ན? (༣)
༣- ཆརཔ་རྐྱབ་མ་བཏུབ་པར་ མི་སེར་ཚུ་ དཀའཝ་སྦོམ་ར་སྤྱད་ནུག། ཟེར་བའི་སྐབས་ དཀའཝ་ག་ཅི་བཟུམ་ར་ སྤྱད་སྤྱདཔ་འོང་ག་ དེ་བསྒང་གི་གནས་སྟངས་ཅིག་ ཁྱོད་ར་གིས་བཟོ་སྟེ་བྲིས། (༣)

(Marks: 12 - set to the latest RCSC layout; the 2014 paper gave 9.)', '༡ རྒྱལཔོ་གིས་ སེམས་ཅན་ བསད་དེ་ དམར་མཆོད་ འབད་ནི་ ཐུགས་ལུ་ མ་འབབ་པར་ ཐབས་ཤེས་ཀྱི་ཐོག་ལས་ འབངས་མི་སེར་ཚུ་ མི་དགེ་བ་ སྤངས་ཏེ་ དགེ་བ་བཅུ་ལུ་ བསྐུལ་ནིའི་དོན་ལུ་ མི་སྟོང་གི་ མཆོད་སྦྱིན་ གནང་ནི་ཨིན་ཟེར་ ཐུགས་ཐག་བཅད་ཅི། དེ་ལས་ རྒྱལ་སྲིད་ ཆོས་བཞིན་དུ་ བསྐྱངས་ཏེ་ ཆརཔ་ དུས་སུ་ རྐྱབ་ནི་ཨིན།
༢ རྒྱལཔོ་གིས་ ཉེས་པ་ ག་ནི་ཡང་ མེད་མི་ཚུ་ མཆོད་སྦྱིན་ལུ་ མི་གཏང་ ཁྲིམས་དང་འགལ་མི་ བཀྲ་མ་ཤིསཔ་ཚུ་ རྐྱངམ་ཅིག་ བྱ་ལྟ་མི་གིས་ བཟུང་ནི་ཨིན་ཟེར་ གསུངས་ཡི། དེ་འབདཝ་ལས་ མི་སེར་ཚུ་ ཁྲིམས་ལུ་ གནས་པ་ཅིན་ ག་ཡང་ བསད་མི་དགོཔ་ ཨིནམ་ མཁྱེན་ཏེ་ ཉེན་ཁ་ རང་གིས་ ཐེག་ཚུགས་ཟེར་ གསུངས་ཅི།
༣ (དཔེ) ཆརཔ་ མ་རྐྱབ་པར་ ཆུ་ཤུལ་ ཚུ་ སྐམ་ཏེ་ ཞིང་ཁ་ཚུ་ནང་ སོན་ མ་སྐྱེས། ལོ་ཐོག་ མ་སྨིན་པར་ ཟས་ ཆ་མ་ལངམ་ལས་ མུ་གེ་ བྱུང་སྟེ་ མི་ལེ་ཤ་ཅིག་ བཀྲེས་ལྟོགས་ལུ་ ཐེབས་ཡི། ཕྱུགས་ཚུ་ཡང་ རྩྭ་ཆུ་ མེདཔ་ལས་ ཤི་སྟེ་ ན་ཚ་ ཡང་ ཁྱབ་ཡི། མི་སེར་ཚུ་ ཡུལ་གཞན་ལུ་ ཆུ་དང་ ཟས་ འཚོལ་བར་ འགྱོ་དགོཔ་ བྱུང་ནུག།', null, '[{"point": "༡ ཐབས་ཤེས་ཀྱིས་ འབངས་མི་སེར་ཚུ་ དགེ་བ་ལུ་ བསྐུལ་ནིའི་དོན་ལུ་ (སེམས་ཅན་ བསད་དེ་ དམར་མཆོད་ མ་འབད་བར་ ཆརཔ་ རྐྱབ་ཐབས)", "marks": 4.0}, {"point": "༢ ཉེས་པ་མེད་མི་ མཆོད་སྦྱིན་ལུ་ མི་གཏང་ ཁྲིམས་འགལ་མི་ (བཀྲ་མ་ཤིསཔ་) རྐྱངམ་ཅིག་ བྱ་ལྟ་མི་གིས་ བཟུང་ནི་ཨིནམ་ལས་ མི་སེར་ཚུ་ ཁྲིམས་ལུ་ གནས་པ་ཅིན་ ག་ཡང་ མི་སྐྱོན་པའི་ ཐབས་ཤེས་ཨིནམ་ རྒྱལཔོ་གིས་ མཁྱེན་ཡོདཔ།", "marks": 4.0}, {"point": "༣ ཁྱོད་རའི་ གནས་སྟངས་ (ཆུ་མེད་ ལོ་ཐོག་ མ་སྨིན་ མུ་གེ་ ཕྱུགས་ཤི་ ན་ཚ་ ཟས་ཆུ་ མ་ལངམ་ སྡུག་བསྔལ) ཡིག་རྒྱུགས་དང་ འཁྲིལ་ཏེ་ ཚིག་ ཀྲིག་ཀྲི།", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text from the PDF text layer (re-spaced only): compare with the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2014r1-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 3.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.5, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤- འོག་གི་མིང་ཚིག་ཚུ་གི་ བརྗོད་ཚིག་བཟོ། (སྐུགས་ ༦x༠.༥=༣)
༡- སྤྱོད་ཚུལ། ༢- བྱ་ལྟ་མི། ༣- ཉེས་པ། ༤- གོང་ལུ་བཀུར། ༥- མུ་གེ། ༦- སྲོག་གཅོད།

(Marks: 4 - set to the latest RCSC layout; the 2014 paper gave 3.)', '༡ སློབ་ཕྲུག་དེ་གི་ སྤྱོད་ཚུལ་ ལེགས་ཤོམ་ ཡོདཔ་ལས་ སློབ་དཔོན་ག་ར་ དགའ་ཏོག་ཏོ་ཨིན།
༢ ཉེས་ཅན་དེ་ ག་ཕར་ འགྱོ་ཨིན་ན་ བལྟ་ནིའི་དོན་ལུ་ བྱ་ལྟ་མི་ཅིག་ བཏང་ཡི།
༣ ཉེས་པ་ འབད་མི་ཚུ་ ཁྲིམས་ཀྱི་ ཐོག་ལས་ ཉེས་ཁྲལ་ ཕོག་འོང་།
༤ མི་སེར་ཚུ་གིས་ ཁོ་ གོང་ལུ་བཀུར་ཏེ་ གཡུས་ཀྱི་ འགོ་དཔོན་ སྦེ་ བསྐོ་བཞག་ འབད་ཡི།
༥ ཆརཔ་ མ་རྐྱབ་པའི་ ལོ་ཅིག་ ས་གནས་དེ་ནང་ མུ་གེ་ བྱུང་ཡི།
༦ དུས་ཆེན་ ཚུ་ནང་ སྲོག་གཅོད་ འབད་ནི་ བཀག་ཆ་ ཡོད།', null, '[{"point": "ཚིག་ ༦ ལུ་ བརྗོད་ཚིག་ ཀྲིག་ཀྲི་ (ཚིག་རེ་ལུ་ ༠.༥) - ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་མེན་པ།", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text from the PDF text layer (re-spaced only): compare with the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2014r1-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥- འོག་གི་མིང་ཚིག་ཚུ་དང་ གོ་དོན་ཆ་འདྲ་བའི་མིང་ཚིག་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༦x༠.༥=༣)
༡- ཁ་རྗེ། ༢- བྱ་སྤྱོད་དང་ལྡནམ། ༣- ནུས་པ། ༤- ག་གིས་ཡང་འབད་མ་ཚུགསཔ། ༥- སྤྱོད་ངན། ༦- གནས་སྐབས།

(Marks: 4 - set to the latest RCSC layout; the 2014 paper gave 3.)', 'ཁ་རྗེ = བསོད་ནམས (DDC Dictionary p.57: ཁ་རྗེ་ཅན fortunate)། བྱ་སྤྱོད་དང་ལྡནམ = སྤྱོད་ཚུལ་དང་ལྡནམ (p.608)། ནུས་པ = མཐུ། ག་གིས་ཡང་འབད་མ་ཚུགསཔ = འགྲན་ཟླ་མེདཔ། སྤྱོད་ངན = བཀྲ་མ་ཤིསཔ (p.547, SYN)། གནས་སྐབས = དེ་བསྒང་།', null, '[{"point": "ཁ་རྗེ → བསོད་ནམས། བྱ་སྤྱོད་དང་ལྡནམ → སྤྱོད་ཚུལ་དང་ལྡནམ། ནུས་པ → མཐུ། ག་གིས་ཡང་འབད་མ་ཚུགསཔ → འགྲན་ཟླ་མེདཔ། སྤྱོད་ངན → བཀྲ་མ་ཤིསཔ། གནས་སྐབས → དེ་བསྒང (ཚིག་རེ་ལུ་ ༠.༥)", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text from the PDF text layer (re-spaced only): compare with the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2014r1-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'དྲི་བ་གཉིས་པ། འོག་ལུ་ དབྱིན་སྐད་ནང་ སློབ་སྟོན་དང་འབྲེལ་བའི་ ཞིབ་འཚོལ་གྱི་དྲི་བ་ བདུན་བཀོད་ཡོད་མི་ཚུ་ གོ་དོན་ཚངམ་འབད་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

The Practice of Continuous Assessment

1. Teacher has the full understanding of the syllabus of his/her teaching subject.
2. Class-works are assigned, monitored and checked using appropriate criteria and constructive feedback provided.
3. Home tasks are assigned as per the schedule with the specific directions and criteria for assessment of the students'' work.
4. Teacher uses a range of strategies for assessing students'' work (self, peer, group assessment and by teacher).
5. Teachers maintain assessment records of students and make it available to the people who need them.
6. The school has relevant remedial programmes especially for the students lagging behind.
7. The classroom is clean, safe and conducive for interactive teaching/learning activities.', 'རྒྱུན་ཆགས་བརྟག་ཞིབ་ཀྱི་ ལག་ལེན།
༡ སློབ་དཔོན་ལུ་ རང་གིས་ སློབ་སྟོན་འབད་མི་ ཆོས་ཚན་གྱི་ ཆོས་ཚན་རྩ་གཞུང་ ཆ་ཚང་ གོ་བ་ཡོདཔ།
༢ སློབ་ཁང་ནང་གི་ ལཱ་ཚུ་ བཀོད་དེ་ ཚད་གཞི་ འོས་འབབ་ ལག་ལེན་འཐབ་སྟེ་ ལྟ་རྟོག་དང་ བརྟག་ཞིབ་འབད་ཞིནམ་ལས་ ཕན་ཐོགས་ཅན་གྱི་ བསམ་ལན་ བྱིནམ།
༣ ཁྱིམ་ལཱ་ཚུ་ དུས་ཚོད་ རེའུ་མིག་ལྟར་དུ་ བཀོད་དེ་ ལམ་སྟོན་ ངེས་ཅན་དང་ སློབ་ཕྲུག་གི་ ལཱ་ བརྟག་ཞིབ་འབད་ནིའི་ ཚད་གཞི་ཚུ་ བྱིནམ།
༤ སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་གི་ ལཱ་ བརྟག་ཞིབ་འབད་ནིའི་ ཐབས་ལམ་ སྣ་ཚོགས་ (རང་གིས་ ཆ་རོགས་ཀྱིས་ སྡེ་ཚན་གྱིས་ དེ་ལས་ སློབ་དཔོན་གྱིས་) ལག་ལེན་འཐབ་ཨིན།
༥ སློབ་དཔོན་ཚུ་གིས་ སློབ་ཕྲུག་ཚུ་གི་ བརྟག་ཞིབ་ཀྱི་ འཛིན་ཐོ་ བཞག་སྟེ་ དགོས་མཁོ་ཡོད་མི་ཚུ་ལུ་ ཐོབ་ཚུགས་པར་ བཟོཝ་ཨིན།
༦ སློབ་གྲྭ་ནང་ ལྷག་པར་དུ་ ཤུལ་ལུ་ལུས་མི་ སློབ་ཕྲུག་ཚུ་གི་དོན་ལུ་ འབྲེལ་ཡོད་ ཁ་སྐོང་སློབ་སྟོན་གྱི་ ལས་རིམ་ཚུ་ ཡོདཔ།
༧ སློབ་ཁང་འདི་ གཙང་སྦྲ་དང་ ཉེན་སྲུང་ཅན་ ཕན་ཚུན་འབྲེལ་བའི་ སློབ་སྟོན་དང་ སློབ་སྦྱོང་གི་ ལཱ་ཚུ་ལུ་ ཕན་རླབས་ཆེ་བ་ཨིན།', null, '[{"point": "གནད་དོན་ཕོག་མ་ཕོག་ - ཚིག་ཚན་ ༧ ཆ་ཚང་ གོ་དོན་ མ་འགྱུར་བར་ སྐད་སྒྱུར།", "marks": 8}, {"point": "ཤེས་རིག་གི་ཚིག་ (ཆོས་ཚན་རྩ་གཞུང་ ཚད་གཞི་ བསམ་ལན་ འཛིན་ཐོ་ ཁ་སྐོང་སློབ་སྟོན) ཀྲིག་ཀྲི།", "marks": 3}, {"point": "གོ་རིམ་དང་ སྡེབ་སྦྱོར་ བརྡ་སྤྲོད།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'translation-english-to-dzongkha'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Key terms checked in the DDC Dzongkha-English Dictionary (2013): syllabus ཆོས་ཚན་རྩ་གཞུང p.261, criteria ཚད་གཞི p.755, feedback བསམ་ལན p.1056, record འཛིན་ཐོ p.793, conducive ཕན་རླབས་ཆེ་བ p.562, interactive ཕན་ཚུན་འབྲེལ་བ p.562."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "source": {"title": "BCSE 2014 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2014, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 3.0, 3 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'According to the National Statistics Bureau''s Poverty Analysis Report 2022, about 12.4 percent of Bhutan''s population lived below the national poverty line in 2022, and poverty is much higher in rural areas and in some dzongkhags than in towns. Is poverty still a concern for Bhutan? Why or why not? Suggest measures to reduce it. (10 marks)', 'Yes, poverty remains a real concern for Bhutan, even though the country has made great progress.

The situation: Bhutan provides free education and health care and has reduced extreme poverty sharply over the last two decades. Yet the NSB''s Poverty Analysis Report 2022, using an updated poverty line, found about 12.4 percent of the population - roughly one in eight people - below the national poverty line. Poverty is far higher in rural areas than in towns and is concentrated in certain dzongkhags.

Why it is a concern:
1. Rural livelihoods: many farmers have small, steep landholdings, crops damaged by wildlife, and poor access to markets.
2. Jobs: youth unemployment and the lack of private-sector jobs leave many young people without income.
3. Cost of living: rising prices and rents hit low-income families, especially in towns where rural migrants settle.
4. Vulnerability: shocks such as COVID-19, floods and landslides push households near the line into poverty.
5. Inequality and GNH: poverty undermines wellbeing, social harmony and the goal of balanced development.

Measures:
1. Target the poorest households with cash transfers, housing and land Kidu, and school support.
2. Create jobs through skills training, support for small businesses and cottage industries.
3. Improve farm incomes with irrigation, electric fencing, cooperatives, farm roads and market links.
4. Strengthen social protection - pensions and insurance for informal workers.

Conclusion: poverty is no longer as widespread as before, but as long as many Bhutanese live below the poverty line it must remain a national priority.', null, '[{"point": "Stand: yes, still a concern - roughly one in eight people poor in 2022; rural and regional gaps", "marks": 3}, {"point": "Reasons: rural livelihoods and small landholdings, wildlife damage and poor market access, youth unemployment, rising living costs, migration and urban poverty, vulnerability to shocks (COVID-19, disasters)", "marks": 4}, {"point": "Measures: targeted support for the poorest households, jobs and skills, agriculture and market access, rural infrastructure, social protection, Kidu; conclusion linking to GNH", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-poverty'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW: replaces 2014 Section II Q3 (''Is poverty a concern for the present PDP government?''). Source: NSB, Poverty Analysis Report 2022, https://www.nsb.gov.bt/2022-poverty-analysis-report-bhutan (World Bank 2025 trend work gives 11.6% for 2022 on a reanchored series - either is acceptable)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which gas makes up about 78 percent of the Earth''s atmosphere by volume?', null, 'Dry air is about 78% nitrogen, 21% oxygen and nearly 1% argon; carbon dioxide is about 0.04%.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbon dioxide', false, 1), ('B', 'Nitrogen', true, 2), ('C', 'Argon', false, 3), ('D', 'Oxygen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which instrument is used to measure atmospheric pressure?', null, 'A barometer measures air pressure; a hygrometer measures humidity and an anemometer wind speed.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anemometer', false, 1), ('B', 'Hygrometer', false, 2), ('C', 'Barometer', true, 3), ('D', 'Thermometer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which non-metal is a liquid at ordinary room temperature?', null, 'Bromine is the only non-metallic element that is liquid at room temperature (mercury is the liquid metal).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phosphorus', false, 1), ('B', 'Sulphur', false, 2), ('C', 'Iodine', false, 3), ('D', 'Bromine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who formulated the three laws of motion?', null, 'Isaac Newton set out the three laws of motion in his Principia (1687).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2014, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Isaac Newton', true, 1), ('B', 'Albert Einstein', false, 2), ('C', 'Johannes Kepler', false, 3), ('D', 'Galileo Galilei', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;
