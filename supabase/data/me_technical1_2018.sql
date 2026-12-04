-- ME Paper I (Technical): BCSE 2018, older years round 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'case-study', 'Case study' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-education-and-farming', 'Topical issues: education and farming' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-education-policy', 'Topical issues: education policy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-governance-and-corruption', 'Topical issues: governance and corruption' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-media-and-democracy', 'Topical issues: media and democracy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'translation-english-to-dzongkha', 'Translation: English to Dzongkha' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage (an excerpt from the book ''Why Nations Fail'') and answer ALL THREE questions.

Engines of Prosperity
By Daron Acemoglu and James A. Robinson

Inclusive economic institutions create inclusive markets, which not only give people freedom to pursue the vocations in life that best suit their talents but also provide a level playing field that gives them the opportunity to do so. Those who have good ideas will be able to start businesses, workers will tend to go to activities where their productivity is greater, and less efficient firms can be replaced by more efficient ones. Contrast how people choose their occupations under inclusive markets to colonial Peru and Bolivia, where under the mita, many were forced to work in silver and mercury mines, regardless of their skills or whether they wanted to. Inclusive markets are not just free markets. Barbados in the seventeenth century also had markets. But in the same way that it lacked property rights for all but the narrow planter elite, its markets were far from inclusive; markets in slaves were in fact one part of the economic institutions systematically coercing the majority of the population and robbing them of the ability to choose their occupations and how they should utilize their talents.

Inclusive economic institutions also pave the way for two other engines of prosperity: technology and education. Sustained economic growth is almost always accompanied by technological improvements that enable people (labour), land, and existing capital (buildings, existing machines, and so on) to become more productive. Think of our great great-grandparents, just over a century ago, who did not have access to planes or automobiles or most of the drugs and health care we now take for granted, not to mention indoor plumbing, air-conditioning, shopping malls, radio, or motion pictures; let alone information technology, robotics, or computer-controlled machinery. And going back a few more generations, the technological know-how and living standards were even more backward, so much so that we would find it hard to imagine how most people struggled through life. These improvements follow from science and from entrepreneurs such as Thomas Edison, who applied science to create profitable businesses. This process of innovation is made possible by economic institutions that encourage private property, uphold contracts, create a level playing field, and encourage and allow the entry of new businesses that can bring new technologies to life. It should therefore be no surprise that it was U.S. society, not Mexico or Peru, that produced Thomas Edison, and that it was South Korea, not North Korea, that today produces technologically innovative companies such as Samsung and Hyundai.

Intimately linked to technology are the education, skills, competencies, and know-how of the workforce, acquired in schools, at home, and on the job. We are so much more productive than a century ago not just because of better technology embodied in machines but also because of the greater know-how that workers possess. All the technology in the world would be of little use without workers who knew how to operate it. But there is more to skills and competencies than just the ability to run machines. It is the education and skills of the workforce that generate the scientific knowledge upon which our progress is built and that enable the adaptation and adoption of these technologies in diverse lines of business. Though many of the innovators of the Industrial Revolution and afterward, like Thomas Edison, were not highly educated, these innovations were much simpler than modern technology. Today technological change requires education both for the innovator and the worker. And here we see the importance of economic institutions that create a level playing field. The United States could produce, or attract from foreign lands, the likes of Bill Gates, Steve Jobs, Sergey Brin, Larry Page, and Jeff Bezos, and the hundreds of scientists who made fundamental discoveries in information technology, nuclear power, biotech, and other fields upon which these entrepreneurs built their businesses. The supply of talent was there to be harnessed because most teenagers in the United States have access to as much schooling as they wish or are capable of attaining. Now imagine a different society, for example the Congo or Haiti, where a large fraction of the population has no means of attending school, or where, if they manage to go to school, the quality of teaching is lamentable, where teachers do not show up for work, and even if they do, there may not be any books.

The low education level of poor countries is caused by economic institutions that fail to create incentives for parents to educate their children and by political institutions that fail to induce the government to build, finance, and support schools and the wishes of parents and children. The price these nations pay for low education of their population and lack of inclusive markets is high. They fail to mobilize their nascent talent. They have many potential Bill Gateses and perhaps one or two Albert Einsteins who are now working as poor, uneducated farmers, being coerced to do what they don''t want to do or being drafted into the army, because they never had the opportunity to realize their vocation in life.

The ability of economic institutions to harness the potential of inclusive markets, encourage technological innovation, invest in people, and mobilize the talents and skills of a large number of individuals is critical for economic growth. Explaining why so many economic institutions fail to meet these simple objectives is the central theme of this book.

Question 1 (10 marks)
In your own words, explain the meaning of ''Inclusive Economic Institutions'' in the essay.', 'In the essay, inclusive economic institutions are the rules and arrangements of an economy that allow the great majority of people - not just a small privileged group - to take part in economic activity and benefit from it.

1. They protect private property for everyone, enforce contracts fairly and allow anyone with a good idea to start a business. Because of this, the market is open: workers can move to the jobs where they are most productive and inefficient firms can be replaced by better ones.

2. They give people the freedom to choose their occupation according to their talents. The authors contrast this with colonial Peru and Bolivia, where the mita forced people to work in silver and mercury mines whatever their skills, and with seventeenth-century Barbados, which had markets but where property rights belonged only to a small planter elite and slaves were bought and sold. So having markets is not enough; the markets must be open to all.

3. Such institutions also support the two other engines of prosperity, technology and education: they reward inventors and entrepreneurs like Thomas Edison and encourage families and governments to invest in schooling.

In simple words, inclusive economic institutions are fair, open rules of the game that give everyone the security, freedom and opportunity to use their abilities, and this is what produces lasting economic growth.', null, '[{"point": "Meaning: rules and arrangements (secure property rights, contracts upheld, open entry) that let the great majority - not a narrow elite - take part in economic life", "marks": 4}, {"point": "Freedom and fair chance: people choose the work that suits their talents, new firms can enter, efficient firms replace inefficient ones; contrast with the mita in Peru/Bolivia and slave markets in Barbados (markets alone are not inclusive)", "marks": 3}, {"point": "They also drive technology and education - the other engines of prosperity - by rewarding innovation and investment in people; answer in own words", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2018r1-cs', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 2 (10 marks)
The authors claim that the poor countries too have the potential for producing Bill Gateses and Albert Einsteins. According to the authors, what prevents the poor countries from producing people like them?', 'The authors argue that talent exists everywhere; what poor countries lack are the institutions that allow talent to develop and be used.

1. Poor education: in countries such as the Congo or Haiti a large part of the population cannot attend school at all. Where children do go to school, the teaching is of poor quality, teachers often do not turn up, and there may be no books. Today''s technology needs educated innovators and workers, so without schooling talent cannot grow.

2. Extractive economic institutions: these economies do not give parents incentives to educate their children, because education does not lead to secure rewards when property and opportunities are not protected.

3. Weak political institutions: the political system does not push the government to build, finance and support schools or respond to the wishes of parents and children.

4. No inclusive markets or level playing field: people cannot freely choose their work or start businesses. As a result, the "potential Bill Gateses and Albert Einsteins" end up as poor, uneducated farmers, are forced to do work they do not want, or are drafted into the army.

So poor countries fail to mobilise their nascent talent not because their people lack ability, but because their economic and political institutions deny them education and opportunity.', null, '[{"point": "Low education: many cannot attend school; poor teaching, absent teachers, no books (Congo, Haiti example)", "marks": 3}, {"point": "Economic institutions give parents no incentive to educate children; political institutions do not make governments build, finance and support schools", "marks": 4}, {"point": "Lack of inclusive markets/ level playing field: talent is wasted - potential innovators work as poor farmers, are coerced or drafted into the army, never realise their vocation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2018r1-cs', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 3 (10 marks)
Explain the phrase ''Level Playing Field'' in the context of the essay.', 'A ''level playing field'' is a sports image: a field that does not slope in favour of one team, so that both sides play under the same conditions and the result depends on skill and effort. In the essay it means an economy where everyone has the same rules and the same chance to succeed.

In the authors'' argument, a level playing field exists when:
1. People are free to choose the occupation that best suits their talents, rather than being forced into work, as under the mita in colonial Peru and Bolivia.
2. Anyone with a good idea can start a business and compete; new firms and new technologies are allowed to enter, and less efficient firms can be replaced.
3. Property rights and contracts are protected for everyone, not only for a narrow elite, as in seventeenth-century Barbados where planters held all the rights.
4. Opportunities such as education are open to all. The authors explain that the United States could produce or attract people like Bill Gates, Steve Jobs and Jeff Bezos because most young Americans can get as much schooling as they want, while in the Congo or Haiti many children have no real chance.

Thus a level playing field means fair and equal opportunity created by inclusive institutions, which allows a society to make full use of the talent of all its people.', null, '[{"point": "Meaning: equal rules and equal opportunity for everyone, no group (elite) given special advantage - like a sports field that does not slope towards one team", "marks": 4}, {"point": "In the essay: anyone with talent or a good idea can choose an occupation, start a business and compete; new firms and new technologies can enter; property and contracts protected for all", "marks": 3}, {"point": "Examples/ contrast: US access to schooling produced or attracted Gates, Jobs, Bezos; Barbados planter elite, mita, Congo/Haiti show its absence", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2018r1-cs', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Some political parties have proposed a plan for making free education till class 12 instead of till class 10 in Bhutan. In other words, if a party with this agenda comes in power, Bhutan''s basic free education might be raised to class 12.
How will this change benefit the Bhutanese society? Will there be any drawback to this change? (10 marks)', 'Benefits: in the past, students who did not reach the government cut-off after class X had to pay for private higher secondary schools or leave school. Free education up to class 12 would:
1. Give every child, especially from poor and rural families, an equal chance to complete higher secondary school.
2. Reduce drop-outs and the number of 15 to 16 year olds who enter the job market without skills, lowering the risk of idleness, substance abuse and crime.
3. Ease the financial burden on parents who were paying private school fees.
4. Produce a better educated workforce and more students eligible for tertiary and technical training, which supports a knowledge-based economy and GNH.

Drawbacks:
1. It is costly: more teachers, classrooms, hostels, laboratories and stipends would be needed, putting pressure on a small budget.
2. If expansion is rushed, class sizes may grow and quality may fall.
3. It may encourage everyone to follow the academic track and look down on vocational training, and simply delay youth unemployment by two years if jobs are not created.
4. Private schools may lose students and close, affecting teachers they employ.

Conclusion: the change benefits society by widening opportunity, but it must be matched with funding, quality teaching and pathways into TVET and jobs. (In fact Bhutan later extended free government education to class XII.)', null, '[{"point": "Benefits: equal access for poor and rural students (no cut-off after class X), more educated and skilled youth, fewer drop-outs at 15-16, less burden on parents, private school fees reduced, human capital for GNH", "marks": 4}, {"point": "Drawbacks: high cost to the government, pressure on teachers, classrooms and hostels; risk to quality; may push all to academic track instead of TVET; more graduates competing for few jobs", "marks": 4}, {"point": "Balanced conclusion/ suggestions (quality, TVET pathways, funding)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-education-policy'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Ever since Donald Trump became the president of America, he has been both critiqued and criticized by the western media such as the BBC and the CNN for his unconventional approaches and activities.
Discuss the role of media in building a successful democratic state. (10 marks)', 'The media is often called the fourth estate because a democracy cannot work well without it.

1. Informing citizens: democracy depends on people making informed choices. The media reports on government decisions, explains policies and gives voters information about candidates and parties, as Bhutanese media do during elections with debates and voter education.

2. Watchdog: the media scrutinises those in power, exposes corruption, misuse of public funds and abuse of power, and so holds leaders accountable between elections. The BBC and CNN criticising an American president shows that no leader is above questioning. In Bhutan, reporting on audit findings and Anti-Corruption Commission cases helps keep institutions honest.

3. Voice of the people: the media gives citizens, especially those far from power, a platform to raise their problems and opinions, and carries public feedback to policymakers.

4. Forum for debate: by presenting different views, it encourages tolerance and reasoned discussion.

5. Responsibility: to play this role the media must be free, but also accurate, fair and balanced. Biased reporting, sensationalism and fake news, especially on social media, can mislead people and divide society.

Bhutan''s Constitution guarantees freedom of speech, opinion and the press (Article 7). A free, independent and responsible media is therefore essential for building a successful democratic state.', null, '[{"point": "Informing citizens: accurate news, voter education, platform for parties and debate - informed choices in elections", "marks": 3}, {"point": "Watchdog/ fourth estate: holding leaders and institutions accountable, exposing corruption, voicing public concerns; example (critique of leaders, Bhutanese media reporting audit/ ACC cases)", "marks": 4}, {"point": "Responsibility: fairness, accuracy, avoiding bias, sensationalism and fake news on social media; free but responsible media (Constitution Art. 7 guarantees press freedom); conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-media-and-democracy'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', '"Bhutan climbed one step higher in last year''s Corruption Perception Index (CPI) as per the global civil society organisation, Transparency International. It ranked 26th least corrupted countries from 180 countries. In 2016, it was placed at 27th position among the 176 countries. This is the twelfth successive year that Bhutan had featured in the index and saw considerable progress over the years" (BBS, Feb 24, 2018: http://www.bbs.bt/news/?p=90600).
Discuss three strong factors that contribute to corruption in Bhutan. (10 marks)', 'Although Bhutan ranks well on the Corruption Perceptions Index, corruption remains a concern. Three strong factors contribute to it.

1. Close-knit society and nepotism: Bhutan is small and most people are connected through family, village or school. This makes favouritism common - in recruitment, promotions, contracts and services, people expect help from relatives and friends. The traditional custom of offering gifts to officials can also blur into bribery.

2. Weak systems and too much discretion: public procurement, construction works, land transactions, licences and approvals involve large sums and decisions by a few officials. Where rules are unclear, records are not open and monitoring is weak, there is room for kickbacks, collusion between contractors and officials, and misuse of funds. Many cases reported by the Anti-Corruption Commission and the Royal Audit Authority relate to procurement and land.

3. Greed, materialism and weak enforcement: with rising cost of living and growing desire for wealth and status, some people use public office for private gain. When offenders escape with light penalties, or when people fear reporting wrongdoing because they know those involved, corruption is encouraged.

To reduce corruption, Bhutan should simplify and digitise services, make procurement transparent, protect whistle-blowers, enforce penalties strictly and strengthen values of integrity in schools and the civil service.', null, '[{"point": "Factor 1 explained: close-knit society, nepotism and favouritism (relatives, ''who you know''); gift-giving culture (chhoe-sum) blurring into bribery", "marks": 3}, {"point": "Factor 2 explained: weak systems and discretion in public procurement, construction, land and licences; lack of transparency and monitoring", "marks": 3}, {"point": "Factor 3 explained: greed/ materialism and rising cost of living, low pay, weak enforcement or fear of reporting; examples (procurement, land cases)", "marks": 3}, {"point": "Brief suggestion or conclusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-governance-and-corruption'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'We observe a trend amongst youth to drop school and do farming. For instance, the BBS on July 25, 2017 reported that an increasing number of out-of-school youth in Pema Gatshel is forming farming groups to earn a livelihood. When a girl drop-out was interviewed, she said: "It''s so difficult to get job even if you have a university degree certificate, so I thought, if we can explore all the best parts of farming, the end result would be fulfilling."
http://www.bbs.bt/news/?p=76771
Is the ultimate purpose of education to get job? How important is college degree in doing farming? (10 marks)', 'The ultimate purpose of education is not only to get a job. Education aims to develop the whole person: knowledge and skills, the ability to think critically and solve problems, good values and character, and the ability to be a responsible citizen. In Bhutan, education is meant to produce "nationally rooted and globally competent" citizens who contribute to Gross National Happiness. A job is an important result of education, but an educated person can also create work, run a farm or business, and live a meaningful life.

How important is a college degree in farming? A degree is not necessary to farm - our parents and grandparents farmed successfully without one. However, education makes a farmer more successful:
1. Educated farmers can use modern methods - improved seeds, greenhouses, irrigation, organic practices and machinery - and learn from research and extension services.
2. Farming today is also a business: record keeping, accessing loans, marketing, packaging and using mobile phones and social media to sell produce need literacy and numeracy.
3. A degree in agriculture or business gives deeper knowledge for commercial farming, agro-processing and forming cooperatives, like the youth groups in Pema Gatshel.

Therefore education should not be measured only by jobs. Young people who choose farming, with or without a degree, contribute to food self-sufficiency and should be respected and supported.', null, '[{"point": "Purpose of education is wider than a job: knowledge, values, character, critical thinking, citizenship, self-reliance, wholesome GNH education - a job is one outcome", "marks": 4}, {"point": "College degree and farming: not essential to farm, but education helps - modern techniques, agribusiness, marketing, finance, technology, research; degree in agriculture is valuable; examples (commercial farming, agri-graduates)", "marks": 4}, {"point": "Clear stance and conclusion; dignity of farming and self-employment", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-education-and-farming'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For which film did Steven Spielberg win an Oscar for Best Director at the 1999 Academy Awards?', null, 'Spielberg won Best Director at the 71st Academy Awards (March 1999) for ''Saving Private Ryan'' (his first was for ''Schindler''s List'').', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jaws', false, 1), ('B', 'Jurassic Park', false, 2), ('C', 'Always', false, 3), ('D', 'Saving Private Ryan', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the British English word for the eggplant?', null, 'In British English the eggplant is called aubergine; ''brinjal'' is the South Asian word.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Brinjal', false, 1), ('B', 'Eggplant', false, 2), ('C', 'Aubergine', true, 3), ('D', 'Brown Jolly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which two primary colours are mixed to make purple?', null, 'Mixing red and blue gives purple (violet); yellow and blue give green.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Yellow and pink', false, 1), ('B', 'Red and blue', true, 2), ('C', 'Pink and blue', false, 3), ('D', 'Yellow and blue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of creature is a fulmar?', null, 'The fulmar is a seabird of the petrel family.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Snake', false, 1), ('B', 'Bird', true, 2), ('C', 'Reptile', false, 3), ('D', 'Mammal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does a hippologist study?', null, 'Hippology (from Greek hippos, horse) is the study of horses.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Horse', true, 1), ('B', 'Hedgehog', false, 2), ('C', 'Heron', false, 3), ('D', 'Hippopotamus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the capital of Kenya?', null, 'Nairobi is the capital of Kenya (Serowe and Francistown are in Botswana; Cape Town is in South Africa).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Francistown', false, 1), ('B', 'Nairobi', true, 2), ('C', 'Cape Town', false, 3), ('D', 'Serowe', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sport is the term ''hook check'' used?', null, 'A hook check is an ice hockey move: the defender sweeps the stick along the ice to take the puck from the puck carrier.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Field hockey', false, 2), ('C', 'Ice hockey', true, 3), ('D', 'Chess', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the official language of Mexico?', null, 'Spanish is the main (de facto national) language of Mexico; Maya and Mixtec are indigenous languages also recognised by law.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mixtec', false, 1), ('B', 'Maya', false, 2), ('C', 'Latin', false, 3), ('D', 'Spanish', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In order to conserve the country''s natural resources and to prevent degradation of the ecosystem, a minimum of ______ of Bhutan''s total land shall be maintained under forest cover for all time.', null, 'Article 5(3) of the Constitution requires a minimum of 60 percent of Bhutan''s land to be kept under forest cover for all time.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '70%', false, 1), ('B', '60%', true, 2), ('C', '65%', false, 3), ('D', '62%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bhutan, the maximum number of employed people are in the', null, 'Agriculture (with livestock and forestry) employs the largest share of Bhutan''s workers, according to the census and Labour Force Surveys.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Agriculture sector', true, 1), ('B', 'Construction sector', false, 2), ('C', 'Public administration', false, 3), ('D', 'Wholesale and retail trade', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The period of an Interim Government in Bhutan shall not exceed', null, 'Article 19 of the Constitution: the Interim Government''s term shall not exceed ninety days; it holds elections within that period.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90 days', true, 1), ('B', '120 days', false, 2), ('C', '60 days', false, 3), ('D', '30 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Any other legislative Bill may originate in either House. The only bill that originates in the National Assembly is the', null, 'Article 13 of the Constitution: Money Bills and financial Bills shall originate only in the National Assembly; any other Bill may originate in either House.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Civil Aviation Bill', false, 1), ('B', 'Trade, Commerce and Transit Agreement Bill', false, 2), ('C', 'Income Tax Bill', false, 3), ('D', 'Money Bills and Financial Bills', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The date which qualifies a person as domiciled in Bhutan whose name is registered in the official record of the government of Bhutan for his or her Bhutanese citizenship is the', null, 'Article 6 of the Constitution: a person domiciled in Bhutan on or before 31 December 1958 and registered in the official record of the Government is a citizen by birth/ registration.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '31st December, 1958', true, 1), ('B', '31st December, 1959', false, 2), ('C', '31st December, 1961', false, 3), ('D', '31st December, 1960', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the other name of vitamin C', null, 'Vitamin C is ascorbic acid.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Citric acid', false, 1), ('B', 'Sulfuric Acid', false, 2), ('C', 'Ascorbic acid', true, 3), ('D', 'Tartaric acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Name the scientist pair who gave the structure of DNA.', null, 'James Watson and Francis Crick proposed the double-helix structure of DNA in 1953 (using Rosalind Franklin''s X-ray data).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Khorana and Nirenberg', false, 1), ('B', 'Hiesenberg and Roentgen', false, 2), ('C', 'Oppenheimer and Otto Hahn', false, 3), ('D', 'Watson and Crick', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does acronym ''cc'' in an email mean?', null, '''cc'' stands for carbon copy: a copy of the email sent to other people.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Computer Control', false, 1), ('B', 'Character Conversion', false, 2), ('C', 'Carbon Copy', true, 3), ('D', 'Column Code', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the head of the state of Bhutan?', null, 'Article 2 of the Constitution: the Druk Gyalpo is the Head of State; the Prime Minister heads the government.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dzongdag', false, 1), ('B', 'His Majesty the Druk Gyalpo', true, 2), ('C', 'The Chief Justice', false, 3), ('D', 'The Prime Minister', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ འབྲུག་རྒྱལ་ཁབ་འདི་ ལོ་གཅིག་བ་ལོ་གཅིག་ གོང་འཕེལ་འགྱོཝ་དང་འབྲེལ་ མི་རློབས་ཡང་ ཡར་འཕར་འགྱོཝ་བཞིན་དུ་ འདི་དང་བསྟུན་པའི་དཀའ་ངལ་དང་ གདོང་ལེན་ཚུ་ཡང་བྱུངམ་ཨིན། དེ་ཡང་གདོང་ལེན་ཚུ་གི་གྲས་ལས་ ཟད་འགྲོ་ལྕི་དྲགས་དང་ སྦུངས་སྒུལ་གྱི་ལཱ་འབད་དགོ་མི་ ཕྱགས་སྙིགས་འཛིན་སྐྱོང་འཐབ་མ་ཚུགས་མི་དེ་ཨིནམ་ད་ རྒྱལ་ས་ལྟེ་བ་བཟུམ་ཅིག་ལུ་ཆ་བཞག་པ་ཅིན་ ཐིམ་ཕུ་ཁྲོམ་སྡེ་གིས་ ཕྱགས་སྙིགས་བསྡུ་བསྒྱོམ་དང་ བཀོ་ནིའི་དོན་ལུ་ ཟླ་རིམ་བཞིན་དུ་ དངུལ་ཀྲམ་ས་ཡ་༢.༡༣༥ ལྷགཔ་རེ་ ཟད་འགྲོ་བཏངམ་ཨིནམ་མས།

ཟད་འགྲོ་ལྕི་དྲགས་གནས་མི་དེ་ཡང་ ཁྲོམ་སྡེ་གིས་ ཕྱགས་སྙིགས་བསྡུ་བསྒྱོམ་འབད་མི་ སྒེར་གྱི་ལས་སྡེ་ གི་རི་ནར་ཝེ་དང་ ཀི་ལིན་སི་ཊི་༢ ལུ་ ཟླ་རིམ་བཞིན་དུ་ འཐུས་དངུལ་ཀྲམ་ ས་ཡ་༡.༤༣ རེ་སྤྲོད་དོ་ཡོདཔ་མ་ཚད་ ཁྲོམ་སྡེའི་འོག་ལུ་ ལཱ་འབད་མི་ཚུ་གིས་ ཁྲོམ་ཁར་ཕྱགས་སྙིགས་དང་ རག་རོ་ཚུ་ བསྡུ་བསྒྱོམ་འབད་བའི་ཟད་འགྲོ་ དངུལ་ཀྲམ་ས་ཡ་༠.༧ དེ་རེ་བཏང་དོ་ཡོདཔ་ཨིན་མས།

ཐིམ་ཁྲོམ་ནང་འཁོད་ལས་ ཉིན་བསྟར་བཞིན་དུ་ ཕྱགས་སྙིགས་མེ་ཊིག་ཊཱན་༤༨.༢༢ བསྡུ་བསྒྱོམས་འབད་མི་ལས་ མེ་ཊིག་ཊཱན་༣༧.༠༢ དེ་ཅིག་ རུལ་མ་བཏུབ་པའི་རག་རོ་ཚུ་ཨིན་མས། མ་གཞི་ན་ཧིང་ སྤྱི་ཟླ་༡༢ པའི་ཚེས་༩ ལུ་ རྒྱལ་ཁབ་ནང་འཁོད་ལུ་ ཕྱགས་སྙིགས་བསྡུ་བསྒྱོམ་གྱི་ལས་རིམ་ཅིག་ འགོ་འདྲེན་འཐབ་པའི་ཤུལ་ལས་ ཐིམ་ཕུ་ཁྲོམ་སྡེ་གིས་ མཐའ་འཁོར་དང་མི་མང་གི་ས་ཁོངས་ཚུ་ནང་ ཕྱགས་སྙིགས་དང་ རག་རོ་ཚུ་ག་ལྷོད་སར་ བཀོ་བཏང་པའི་ཉེས་བྱ་ བཀལ་ནིའི་ལམ་ལུགས་འགོ་བཙུགས་ཡོད་རུང་ ཕྱགས་སྙིགས་འཛིན་སྐྱོང་འཐབ་ནི་དེ་ གདོང་ལེན་ཅན་འབད་ར་གནས་ཏེ་ ཡོད་པའི་མངོན་གསལ་བྱུངམ་མས།

དེ་མ་ཚད་ འབྲེལ་ཡོད་དབང་འཛིན་ཚུ་གིས་ འཛམ་གླིང་མཐའ་འཁོར་གྱི་ཉིནམ་བརྩི་སྲུང་དང་ གལ་གནད་ཅན་གྱི་ཉིནམ་ཚུ་ནང་ ཕྱགས་སྙིགས་བསྡུ་བསྒྱོམ་འབད་ནི་དང་ གོ་བ་བརྡ་སྤྲོད་འབད་ནིའི་ལས་རིམ་ཚུ་ ཁྲོམ་སྡེ་དང་ སློབ་གྲྭ་ མི་མང་གི་ས་ཁོངས་ དེ་ལས་ གཙང་ཆུ་དང་རོང་ཆུ་བདའ་སྟེ་ འཕྲལ་འཕྲལ་འབད་ར་འགོ་འདྲེན་འཐབ་ཨིན་མས།

འདི་འབདཝ་ད་ ང་བཅས་ཀྱིས་ཕྱགས་སྙིགས་དང་ རག་རོ་ཚུ་བསྡུ་བསྒྱོམ་འབད་མི་དེ་ གནས་སྐབས་ཅིག་མ་གཏོགས་ རྒྱལ་ཁབ་འདི་ ཡུན་བརྟན་ཐོག་ གཙང་སྦྲ་དང་ལྡནམ་འབད་ བཞག་མི་ཚུགས་ནི་ཨིནམ་ལས་ ཕྱགས་བདར་ལས་རིམ་ འགོ་འདྲེན་འཐབ་ནི་དེ་ ཐབས་ལམ་ལེགས་ཤོམ་ཅིག་མེན་པས།

འདི་བཟུམ་མའི་ལས་རིམ་ འགོ་འདྲེན་འཐབ་མི་ཚུ་གིས་འབད་རུང་ འཕྲལ་གྱི་དོན་ལུ་མེན་པར་ མ་འོངས་ཡུན་རིང་གི་ མནོ་བསམ་གཏང་ནི་དེ་ ཁག་ཆེ་མི་དེ་ཡང་ ཕྱགས་སྙིགས་བསྡུ་བསྒྱོམ་ལས་རིམ་ འགོ་འདྲེན་འཐབ་མི་དེ་གིས་ ང་བཅས་ཀྱི་མཐའ་འཁོར་ལུ་སྡོད་མི་ཚུ་ བག་ལྷོད་ཅན་ཐལ་ཏེ་ རང་སྡོད་སའི་སྒོ་ལོགས་ཁར་ བཙོག་པ་བཟོ་རུང་ ཕྱགས་བདར་རྐྱབ་མི་དང་རག་རོ་བསྡུ་བསྒྱོམ་འབད་མི་ཡོད་ཟེར་ ཆུ་ཤོག་དང་གྱིབ་དམ་ གོ་ལ་ར་རྡུགས་ ཕྱགས་སྙིགས་ལ་སོགས་པ་ ག་ལྷོད་སར་བཀོ་ནི་གི་ཉེན་ཁ་སྦོམ་ཡོད།

ཕྱགས་སྙིགས་འཛིན་སྐྱོང་དེ་ ཡུན་བརྟན་གནས་ཚུགསཔ་བཟོ་དགོ་པ་ཅིན་ ཁས་བླངས་པ་ཚུ་ མགྲོན་བརྡ་འབད་དེ་ རག་རོ་ཚུ་བསྡུ་བསྒྱོམ་འབད་བཅུག་ནི་མེན་པར་ གཙུག་སྡེ་དང་ སློབ་གྲྭ་ བཤད་གྲྭ་ གྲྭ་ཚང་ལ་སོགས་པའི་ ས་གོ་ཚུ་ཨིན་པ་ཅིན་ དེ་ནང་སྡོད་མི་ཚུ་ལུ་ འགན་འཁྲི་བཀལ་དགོཔ་མ་ཚད་ མི་སྡོད་སའི་ས་ཁོངས་དང་ཁྲོམ་ཚུ་ནང་འབད་བ་ཅིན་དེ་ནང་སྡོད་མི་ཚུ་གིས་ར་ བསྡུ་བསྒྱོམ་འབད་བཅུག་དགོ།

ཕྱགས་སྙིགས་འཛིན་སྐྱོང་འཐབ་ནི་དེ་ སྤྱི་རུབ་ཀྱི་འགན་ཁུར་ཨིནམ་བཞིན་དུ་ འབྲུག་རྒྱལ་ཁབ་འདི་ དུས་དང་རྣམ་པ་ཀུན་ཏུ་ ཧིང་སངས་ས་དང་ གཙང་སྦྲ་དང་ལྡནམ་འབད་ བཞག་དགོ་པའི་འགན་འཁྲི་འབག་དགོཔ་དང་ ཡང་ན་ ཕྱགས་སྙིགས་འཛིན་སྐྱོང་མ་འཐབ་མི་ཚུ་ལུ་ ཉེས་ཁྲིམས་དང་ཉེས་བྱ་ཚུ་ ཡངས་ཆག་མེད་པར་བཀལ་དགོ་ཟེར་ཞུ་ནི་ཨིན།
(ཀུན་གསལ། ༢༠༡༧ ལས)

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིན་ན་ དྲི་བ་ ཀ་ ཁ་ ག་ གསུམ་གྱི་ལན་བྲིས།

ཀ༽ འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༩)
༡) ཕྱགས་སྙིགས་ འཛིན་སྐྱོང་འབད་མ་ཚུགས་པ་ཅིན་ གནོད་པ་ག་ཅི་འོང་ནི་མས? གནད་དོན་༢ བཀོད། (༡)
༢) ཕྱགས་སྙིགས་ འཛིན་སྐྱོང་འབད་ནི་ལུ་ གདོང་ལེན་ག་དེ་སྦེ་ར་བྱུངམ་སྨོ? (༢)
༣) ཕྱགས་སྙིགས་ བསྡུ་བསྒྱོམ་གྱི་ ལས་རིམ་འགོ་འདྲེན་འཐབ་མི་དེ་ལུ་ ཁྱོད་ཀྱི་ཁ་ཐུག་ལས་ རྒྱབ་སྣོན་དང་ ཡང་ན་རྒྱབ་འགལ་གྱི་བསམ་འཆར་ཅིག་བཀོད། (༢)
༤) ལྟག་གི་ཡིག་རྒྱུགས་ཀྱི་བཅུད་དོན་ དོན་མཚམས་གཅིག་ ཡང་ན་ གྱལ་ཐེངས་༥ ནང་བྲིས། (༢)
༥) ཕྱགས་སྙིགས་ འཛིན་སྐྱོང་འཐབ་ནིའི་འགན་འཁྲི་འདི་ ག་ལུ་ར་བཀལ་དགོཔ་འདུག་གོ? (༢)

(Marks: 12 - set to the latest RCSC layout; the 2018 paper gave 9.)', '༡ ཕྱགས་སྙིགས་ འཛིན་སྐྱོང་ མ་འབད་བ་ཅིན་ མཐའ་འཁོར་དང་ ཆུ་ཚུ་ བཙོག་པ་ འགྱོཝ་ཨིན། དེ་ལས་ ནད་ཡམ་ ཁྱབ་སྟེ་ མི་ཚུ་གི་ འཕྲོད་བསྟེན་ལུ་ གནོད་པ་ འོངམ་ཨིན།
༢ ཕྱགས་སྙིགས་ བསྡུ་བསྒྱོམ་དང་ བཀོ་ནིའི་ ཟད་འགྲོ་ ལྕི་དྲགས་ཏེ་ ཐིམ་ཕུ་ཁྲོམ་སྡེ་གིས་ ཟླ་རིམ་བཞིན་དུ་ དངུལ་ཀྲམ་ ས་ཡ་ ༢.༡༣༥ ལྷགཔ་ བཏངམ་ཨིན། སྦུངས་སྒུལ་གྱི་ ལཱ་ མང་དྲགས་པའི་ཁར་ ཉིན་བསྟར་ ཊཱན་ ༤༨.༢༢ ལས་ ༣༧.༠༢ དེ་ཅིག་ རུལ་མ་བཏུབ་པའི་ རག་རོ་ཨིན། ཉེས་བྱ་ བཀལ་ནིའི་ ལམ་ལུགས་ འགོ་བཙུགས་རུང་ གདོང་ལེན་ ད་ལྟོ་ཡང་ ཡོད།
༣ ང་ རྒྱབ་སྣོན་ ཡོད། ལས་རིམ་དེ་གིས་ མི་ཚུ་ལུ་ གོ་བ་ བྱིན་ཏེ་ གནས་སྐབས་ཅིག་ལུ་ རྒྱལ་ཁབ་ གཙང་སྦྲ་ བཟོཝ་ཨིན། ཨིན་རུང་ ལས་རིམ་ རྐྱངམ་ཅིག་ལུ་ བརྟེན་པ་ཅིན་ མི་ཚུ་ བག་ལྷོད་ཅན་ ཐལ་འོང་ནི་ལས་ མི་རེ་རེ་གིས་ རང་གི་ ཕྱགས་སྙིགས་ རང་གིས་ འཛིན་སྐྱོང་ འབད་དགོ། (རྒྱབ་འགལ་གྱི་ བསམ་འཆར་ ཁུངས་དང་བཅས་ བྲིས་རུང་ བཏུབ།)
༤ མི་རློབས་ ཡར་འཕར་ འགྱོཝ་དང་བཅས་ ཕྱགས་སྙིགས་ འཛིན་སྐྱོང་འདི་ གདོང་ལེན་ ཆེ་ཤོས་ཅིག་ ཨིན། ཐིམ་ཕུ་ཁྲོམ་སྡེ་གིས་ ཟད་འགྲོ་ ལྕི་དྲགས་ བཏང་རུང་ རག་རོ་ མང་དྲགས་ ཡོདཔ་ཨིན། ཕྱགས་སྙིགས་ བསྡུ་བསྒྱོམ་གྱི་ ལས་རིམ་ཚུ་གིས་ གནས་སྐབས་ཅིག་ལུ་ ཕན་རུང་ ཡུན་བརྟན་གྱི་ ཐབས་ལམ་ མེན། ཡུན་བརྟན་ བཟོ་ནི་ལུ་ ས་གོ་ཚུ་ནང་ སྡོད་མི་ཚུ་ལུ་ འགན་འཁྲི་ བཀལ་དགོ། འཛིན་སྐྱོང་ མ་འཐབ་མི་ཚུ་ལུ་ ཉེས་བྱ་ ཡངས་ཆག་ མེད་པར་ བཀལ་དགོ།
༥ ཕྱགས་སྙིགས་ འཛིན་སྐྱོང་འདི་ སྤྱི་རུབ་ཀྱི་ འགན་ཁུར་ ཨིནམ་ལས་ མི་ག་ར་ལུ་ བཀལ་དགོ། གཙུག་སྡེ་ སློབ་གྲྭ་ བཤད་གྲྭ་ གྲྭ་ཚང་ཚུ་ནང་ སྡོད་མི་ཚུ་ལུ་ དང་ ས་ཁོངས་དང་ ཁྲོམ་ཚུ་ནང་ སྡོད་མི་ཚུ་ལུ་ འགན་འཁྲི་ བཀལ་དགོ།', null, '[{"point": "༡ གནོད་པ་ ༢ (མཐའ་འཁོར་ བཙོག་པ་དང་ ཆུ་ཚུ་ བཙོག་འགྱོ་ནི། ནད་ཡམ་ ཁྱབ་ནི། རྒྱལ་ཁབ་ཀྱི་ མཛེས་ཆ་ ཉམས་ནི།)", "marks": 2.0}, {"point": "༢ ཟད་འགྲོ་ ལྕི་དྲགས་ (ཟླ་རིམ་བཞིན་ ས་ཡ་ ༢.༡༣༥ ལྷག) དང་ སྦུངས་སྒུལ་གྱི་ ལཱ་ མང་དྲགས། རུལ་མ་བཏུབ་པའི་ རག་རོ་ མང་ (ཊཱན་ ༤༨.༢༢ ལས་ ༣༧.༠༢)། ཉེས་བྱ་ བཀལ་རུང་ གདོང་ལེན་ ད་ལྟོ་ཡང་ ཡོད།", "marks": 2.5}, {"point": "༣ རྒྱབ་སྣོན་ ཡང་ན་ རྒྱབ་འགལ་གྱི་ བསམ་འཆར་ ཁུངས་དང་བཅས་ (དཔེར་ན་ གནས་སྐབས་ཅིག་ལུ་ ཕན་རུང་ མི་ཚུ་ བག་ལྷོད་ཅན་ ཐལ་ནིའི་ ཉེན་ཁ)", "marks": 2.5}, {"point": "༤ བཅུད་དོན་ གྱལ་ཐེངས་ ༥ ནང་ (གདོང་ལེན། ཟད་འགྲོ། ལས་རིམ་ཚུ། ཡུན་བརྟན་གྱི་ ཐབས་ལམ། འགན་འཁྲི་དང་ ཉེས་བྱ)", "marks": 2.5}, {"point": "༥ མི་ག་ར་ (སྤྱི་རུབ་ཀྱི་ འགན་ཁུར) - གཙུག་སྡེ་ སློབ་གྲྭ་ བཤད་གྲྭ་ གྲྭ་ཚང་ནང་ སྡོད་མི་དང་ ས་ཁོངས་དང་ ཁྲོམ་ནང་ སྡོད་མི་ཚུ་ལུ་ བཀལ་དགོ།", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text from a PDF whose font drops subjoined letters; typed from the page images and checked: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2018r1-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 3.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.5, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཁ༽ འོག་གི་མིང་ཚིག་ཚུ་གི་རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་ ༦x༠.༥=༣)
༡) བསྡུ་སྒྱོམ།  ༢) སྦུངས་སྒུལ།  ༣) འགན་འཁྲི།  ༤) རྣམ་པ་ཀུན།  ༥) མངོན་གསལ།  ༦) ཡུན་བརྟན།

(Marks: 4 - set to the latest RCSC layout; the 2018 paper gave 3.)', '༡ སློབ་ཕྲུག་ཚུ་གིས་ སློབ་གྲྭའི་ མཐའ་འཁོར་ལས་ ཕྱགས་སྙིགས་ བསྡུ་སྒྱོམ་ འབད་ཡི།
༢ ཞིང་ལཱ་ཟེར་མི་ སྦུངས་སྒུལ་གྱི་ ལཱ་ ཧ་ཅང་ ལྕི་བ་ཅིག་ཨིན།
༣ ཁྱིམ་གྱི་ འགན་འཁྲི་ ཨམ་ ཨ་པ་ གཉིས་ཆ་ར་གིས་ འབག་དགོ།
༤ ཞི་གཡོགཔ་ཚུ་གིས་ དུས་དང་ རྣམ་པ་ཀུན་ཏུ་ ཁྲིམས་ལུགས་ བརྩི་དགོ།
༥ ཁོ་ སྨན་ཁང་ལུ་ འགྱོཝ་ད་ ནད་ཀྱི་ རྟགས་མཚན་ མངོན་གསལ་ ཐོན་ཡི།
༦ ཞི་བདེ་ ཡུན་བརྟན་ གནས་ནིའི་དོན་ལུ་ ང་བཅས་ མཐུན་ཏོག་ཏོ་ སྡོད་དགོ།', null, '[{"point": "ཚིག་ ༦ ལུ་ རྗོད་ཚིག་ ཀྲིག་ཀྲི་ (ཚིག་རེ་ལུ་ ༠.༥) - ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་མེན་པ།", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text from a PDF whose font drops subjoined letters; typed from the page images and checked: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2018r1-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ག༽ འོག་གི་མིང་ཚིག་ཚུ་གི་རྣམ་གྲངས་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༦x༠.༥=༣)
༡) ལཱ་འགན།  ༢) ཁག་ཆེ་ཤོས།  ༣) བདག་འཛིན།  ༤) ཨ་རྟག་ར།  ༥) དགོངས་ཡངས།  ༦) ཐབས་ཤེས།

(Marks: 4 - set to the latest RCSC layout; the 2018 paper gave 3.)', 'ལཱ་འགན = འགན་འཁྲི (ཡང་ན་ འགན་ཁུར)། ཁག་ཆེ་ཤོས = གལ་གནད་ཅན། བདག་འཛིན = འཛིན་སྐྱོང། ཨ་རྟག་ར = དུས་དང་རྣམ་པ་ཀུན་ཏུ། དགོངས་ཡངས = ཡངས་ཆག། ཐབས་ཤེས = ཐབས་ལམ། (DDC Dictionary 2013: དགོངས་ཡངས ''exemption, lenience'' p. 144; བདག་འཛིན ''look after, maintain'' p. 436; ཐབས་ཤེས p. 356.)', null, '[{"point": "ལཱ་འགན → འགན་འཁྲི / འགན་ཁུར། ཁག་ཆེ་ཤོས → གལ་གནད་ཅན། བདག་འཛིན → འཛིན་སྐྱོང། ཨ་རྟག་ར → དུས་དང་རྣམ་པ་ཀུན་ཏུ། དགོངས་ཡངས → ཡངས་ཆག། ཐབས་ཤེས → ཐབས་ལམ (ཚིག་རེ་ལུ་ ༠.༥)", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Synonyms: a Dzongkha teacher should confirm the expected words from the passage."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2018r1-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ཨིང་སྐད་ནང་ཡོད་པའི་ ཡིག་རྒྱུགས་འདི་ རྫོང་ཁ་ནང་ལུ་སྐད་སྒྱུར་འབད། (གནད་དོན་ཕོག་མ་ཕོག་དང་ གོ་རིམ་ སྡེབ་སྦྱོར་ཚུ་ལུ་བལྟ་སྟེ་སྐུགས་བྱིན་ནི) (སྐུགས་ ༡༥)

Bhutan basketball federation (BBF) general secretary Tshokey Dorji said, following this weekend''s final of the first basketball club championship, they would organize Thimphu thromde schools basketball tournament from May 6 to 10 at swimming poll complex indoor court.

From May 11 onwards, the popular and much awaited tournament conducted every year, Coronation Cup, will start, and the federation expects a minimum of about 15 teams, including all basketball clubs in Thimphu.

"We want this year''s Coronation Cup to be a big event and apart from looking for grand sponsors, we''ve invited a Sikkim''s woman team to play friendly matches with local women," Tshokey said. "The women''s participation in the Coronation Cup is usually high and, through the games with the Sikkim team, we expect our women player to gain confidence to improve their skills, and also encourage others, boosting participation."

Each team participating in the Coronation Cup will pay an entry fee of Nu. 9000. Part of the fund, Tshokey Dorji said, will be utilized to conduct a "B" division men basketball championship and the first women club championship that will follow the Coronation Cup.
(Kuensel May 3, 2013)', 'འབྲུག་གི་ དྲྭ་རིལ་རྩེདམོ་ མཐུན་ཚོགས་ཀྱི་ དྲུང་ཆེན་ ཚོ་སྐྱེས་རྡོ་རྗེ་གིས་ བདུན་ཕྲག་འདིའི་ མཇུག་ལུ་ དྲྭ་རིལ་རྩེདམོ་ ཚོགས་པའི་ འགྲན་བསྡུར་ དང་པ་གི་ མཐའ་མཇུག་གི་ རྩེད་འགྲན་ ཚར་ཞིནམ་ལས་ ཟླ་ ༥ པའི་ ཚེས་ ༦ ལས་ ༡༠ ཚུན་ ཆུ་རྩལ་ཁང་གི་ ནང་རྩེད་ཐང་ནང་ ཐིམ་ཕུ་ཁྲོམ་སྡེའི་ སློབ་གྲྭ་ཚུ་གི་ དྲྭ་རིལ་རྩེདམོ་ འགྲན་བསྡུར་ འགོ་འདྲེན་འཐབ་ནི་ཨིན་ཟེར་ སླབ་ཨིན།

ཟླ་ ༥ པའི་ ཚེས་ ༡༡ ལས་ཚུར་ ལོ་བསར་ འགོ་འདྲེན་འཐབ་མི་ མི་ཚུ་གིས་ ཧ་ཅང་ དགའ་ཞིནམ་ལས་ རེ་བ་བསྐྱེད་དེ་ སྡོད་པའི་ ཀོ་རོ་ནེ་ཤཱན་ཀཔ་་ འགྲན་བསྡུར་ འགོ་བཙུགས་ནི་ཨིནམ་དང་ མཐུན་ཚོགས་ཀྱིས་ ཐིམ་ཕུ་ནང་གི་ དྲྭ་རིལ་རྩེདམོ་ ཚོགས་པ་ག་ར་ བཅུད་བསྡུས་ཏེ་ ཉུང་མཐའ་ སྡེ་ཚན་ ༡༥ དེ་ཅིག་ ཞུགས་འོང་ནི་ཨིན་ཟེར་ རེ་བ་བསྐྱེད་དེ་ཡོད།

ཚོ་སྐྱེས་ཀྱིས་ "ང་བཅས་ཀྱིས་ ལོ་འདིའི་ ཀོ་རོ་ནེ་ཤཱན་ཀཔ་་འདི་ ལས་རིམ་ སྦོམ་ཅིག་ བཟོ་ནི་ཨིན། ཟད་འགྲོ་གནང་མི་ སྦོམ་ཚུ་ འཚོལ་ནི་ཁར་ ས་གནས་ཀྱི་ བུམོ་ཚུ་དང་ མཐུན་ལམ་ རྩེད་འགྲན་ རྩེ་ནིའི་དོན་ལུ་ སི་ཀིམ་གྱི་ བུམོ་ སྡེ་ཚན་ཅིག་ མགྲོན་བརྡ་ འབད་ཡོད།" ཟེར་ སླབ་ཨིན། "ཀོ་རོ་ནེ་ཤཱན་ཀཔ་་ནང་ བུམོ་ཚུ་གི་ མཉམ་ཞུགས་ སྤྱིར་བཏང་ མཐོ་བའི་ཁར་ སི་ཀིམ་གྱི་ སྡེ་ཚན་དང་ རྩེད་འགྲན་ རྩེ་བའི་ཐོག་ལས་ ང་བཅས་རའི་ བུམོ་ རྩེད་མི་ཚུ་གིས་ ལག་ལེན་ ཡར་དྲག་གཏང་ནིའི་ ཡིད་ཆེས་ ཐོབ་སྟེ་ གཞན་ཚུ་ལུ་ཡང་ སྤྲོ་བ་ བསྐྱེད་དེ་ མཉམ་ཞུགས་ ཡར་སེང་ འགྱོ་འོང་ནི་ཨིན་ཟེར་ རེ་བ་ ཡོད།"

ཀོ་རོ་ནེ་ཤཱན་ཀཔ་་ནང་ ཞུགས་མི་ སྡེ་ཚན་ རེ་རེ་གིས་ ཞུགས་འཐུས་ དངུལ་ཀྲམ་ ༩༠༠༠ རེ་ སྤྲོད་དགོཔ་ཨིན། དངུལ་འབབ་ཀྱི་ ཆ་ཤས་ཅིག་ ཀོ་རོ་ནེ་ཤཱན་ཀཔ་་ཀྱི་ ཤུལ་ལས་ འགོ་འདྲེན་འཐབ་ནི་ཡོད་པའི་ ཕོ་སྐྱེས་ཚུ་གི་ "B" རིམ་པའི་ དྲྭ་རིལ་རྩེདམོ་ འགྲན་བསྡུར་དང་ བུམོ་ ཚོགས་པའི་ འགྲན་བསྡུར་ དང་པ་ འགོ་འདྲེན་འཐབ་ནི་ལུ་ ལག་ལེན་འཐབ་ནི་ཨིན་ཟེར་ ཚོ་སྐྱེས་རྡོ་རྗེ་གིས་ སླབ་ཨིན།
(ཀུན་གསལ། ༢༠༡༣ ཟླ་ ༥ ཚེས་ ༣)', null, '[{"point": "གནད་དོན་ཕོག་མ་ཕོག་ - དོན་ཚན་ཆ་ཚང་ མ་ལུས་པར་ (སློབ་གྲྭའི་ འགྲན་བསྡུར། ཀོ་རོ་ནེ་ཤཱན་ཀཔ་ འགྲན་བསྡུར། སི་ཀིམ་གྱི་ བུམོ་སྡེ་ཚན། ཞུགས་འཐུས་དང་ དེའི་ ལག་ལེན།)", "marks": 7}, {"point": "མིང་དང་ ཚེས་གྲངས་ ཨང་གྲངས་ (ཟླ་ ༥ པའི་ ཚེས་ ༦-༡༠། ཚེས་ ༡༡། སྡེ་ཚན་ ༡༥། དངུལ་ཀྲམ་ ༩༠༠༠) ཚུ་ ངོ་མ་བཟུམ།", "marks": 3}, {"point": "གོ་རིམ་དང་ སྡེབ་སྦྱོར་ བརྡ་སྤྲོད།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'translation-english-to-dzongkha'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Model terms: དྲྭ་རིལ་རྩེདམོ basketball (DDC Dictionary 2013 p. 425), ཆུ་རྩལ་ཁང swimming pool (p. 253), ཟད་འགྲོ་གནང་མི sponsor (p. 835); Coronation Cup kept as a name.", "A stray ''(2)'' printed inside the RCSC passage was removed; ''swimming poll'' is printed so (= swimming pool)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "source": {"title": "BCSE 2018 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 3.0, 3 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which agency is responsible for conducting the Population and Housing Census of Bhutan and the Labour Force Survey?', null, 'The National Statistics Bureau (NSB) is the central statistical agency; it conducted the Population and Housing Census 2017 and the annual Labour Force Survey.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Election Commission of Bhutan', false, 1), ('B', 'Royal Audit Authority', false, 2), ('C', 'National Statistics Bureau', true, 3), ('D', 'Royal Civil Service Commission', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the highest court of appeal in Bhutan?', null, 'Article 21 of the Constitution: the Supreme Court is the highest appellate authority and the guardian of the Constitution.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Dungkhag Court', false, 1), ('B', 'The High Court', false, 2), ('C', 'The Dzongkhag Court', false, 3), ('D', 'The Supreme Court', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the Population and Housing Census of Bhutan 2017, the total population of Bhutan was about', null, 'The PHCB 2017 counted 727,145 people (the 2005 census counted 634,982).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2018, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '727,145', true, 1), ('B', '850,000', false, 2), ('C', '781,000', false, 3), ('D', '634,982', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;
