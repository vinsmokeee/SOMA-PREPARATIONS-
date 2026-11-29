-- ME Paper I (Technical): BCSE 2019, batch 7: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'case-study', 'Case study' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-tvet-and-education-reform', 'Topical issues: TVET and education reform' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-civil-service-pay', 'Topical issues: civil service pay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-mindset-and-skills', 'Topical issues: mindset and skills' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-science-and-space', 'Topical issues: science and space' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'translation-english-to-dzongkha', 'Translation: English to Dzongkha' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage (an excerpt from the book ''Can Asians Think?'' by Kishore Mahbubani) and answer ALL THREE questions.

A Level Playing Field

It is never a pleasant experience to be lowered from a pedestal. I apologise for any psychological discomfort that my remarks may cause. Yet, to achieve this objective in one paper, I will have to be ruthless if I am to be brief. To remove the "sacred cow" dimension surrounding the subjects of human rights and freedom of the press, I propose to list 10 heresies that the West, including the United States, has either ignored, suppressed or pretended to be irrelevant or inconsequential in its discussions on these subjects. If these heresies have any validity at all, I hope that this will lead Western writers to accept that they do not have a monopoly of wisdom or virtue on these subjects and that they should try to exercise a little more humility when they discourse on these to a non-Western audience.

Heresy No. 1: American journalists do not believe in the Christian rule "Do unto others as you would have others do unto you".

From Gary Hart to Bill Clinton, there has developed an honourable journalistic tradition that the infidelities of a politician are public property, to be exposed in every detail. But those who participate in this tradition do not feel themselves bound by Jesus Christ''s statement, "Let he who has not sinned cast the first stone."

To the best of my limited knowledge, based on my short stay in Washington, DC, the level of infidelities seemed about the same in all sectors of society, whether in Congress or in the press corps. Power proves to be a great aphrodisiac. Both politicians and journalists have equal difficulty resisting the temptations that flow their way. Yet, the actions of one group are deemed immoral and subject to public scrutiny, while those of the other are deemed private matters. But in the informal pecking order worked out in Washington, DC, (as in any other tribal society), many a senior journalist enjoys far more effective power than a congressman. But they are subject to different levels of scrutiny.

The same disparity applies to personal finances. All aspiring politicians, even the few unfortunate ones who may have entered politics to do a service to the nation, have to declare every penny of their financial worth. Yet none of the Washington, DC, journalists, many of whom enjoy far greater incomes, feel any moral obligation to declare all their financial worth; nor do they feel any need to declare how their own financial worth would be enhanced by discussing the financial worth of an aspiring politician. A full disclosure of income and wealth on the part of those who make, and those who influence, public policy decisions (including lobbyists and journalists) will probably indicate the great mismatch in financial muscle between the actual policymakers and those who seek to influence them. It may also help to illuminate why, despite so many rational discussions, so many irrational public policy choices are made. PAPER I: LANGUAGES AND GENERAL KNOWLEDGE

Heresy No. 2: Power corrupts. The absolute power of the Western journalist in the Third World corrupts absolutely.

The greatest myth that a journalist cherishes is that he is an underdog: the lone ranger who works against monstrous bureaucracies to uncover the real truth, often at great personal risk. I never understood this myth when I was in Washington, DC. Cabinet secretaries, senators and congressmen, ambassadors and generals promptly returned the phone calls of, and assiduously cultivated, the journalists in Washington, DC. Not all these powerful officeholders were as good as Kissinger or Jim Baker in seducing American journalists, but none would dare tell an American journalist of a major paper to go to hell. It was as inconceivable as trying to exercise dissent in the court of Attila the Hun.

The cruelest results of this myth are experienced in the developing world. On arriving in a Third World capital, no American journalist would shake out from his unconsciousness the deeply embedded myth that he was once again arriving as a lone ranger battling an evil and corrupt Third World government. Never would he admit that he had arrived in a Third World capital with as much power as a colonial proconsul in the 19th century. In both cases the host government ignored these emissaries at its own peril. The average correspondent from an influential Western journal who arrived in a Third World capital would, of course, ask to see the president, prime minister and perhaps foreign minister. If, heaven forbid, any of these leaders should refuse, this would be a typical response: "Given that Kings and Presidents throughout the world regularly grant interviews to The Guardian (please note our recent exclusive interview with the King of Jordan) and, indeed, sometimes write in The Guardian (as with former President Gorbachev), I do wonder by what token The Guardian is not considered worthy of such a request. We are, after all, the second highest selling quality national daily in the UK." (Note: this is an extract from an actual letter.)

A Western journalist would be thoroughly puzzled by a request for reciprocity from, say, a journalist from The Times of India in Washington, DC. Pressed for a justification for this imbalance, he would dismiss the case for reciprocity on the grounds that The New York Times (NYT), for example, is a better paper than The Times of India. Never would he admit to himself that the prime minister, even of India, would hesitate to turn down an NYT request knowing that the NYT controlled the gateways to key minds in Washington, DC. What is sweet about this exercise of power by an NYT correspondent is that he would never have to admit that he was savouring the delicious fruits of power, since they come with no obvious trappings of office.

Question 1 (10 marks)
According to the author, how do American politicians and American journalists differ in terms of enjoying their freedom?', 'The author argues that American journalists enjoy far greater freedom from scrutiny than the politicians they report on, which he sees as a double standard.

1. Private life: since Gary Hart and Bill Clinton, there has been a tradition that a politician''s infidelities are public property, to be exposed in every detail. Yet, in the author''s experience of Washington, DC, infidelity is about as common among journalists as among members of Congress. The actions of politicians are judged immoral and subject to public scrutiny, while those of journalists are considered private matters. Journalists do not follow the rule "Let he who has not sinned cast the first stone".

2. Personal finances: every aspiring politician must declare every penny of his or her financial worth. Journalists - many of whom earn far more - feel no obligation to declare their wealth, nor how their own income may grow by exposing the finances of a politician.

3. Power: in Washington''s informal pecking order, many senior journalists enjoy more effective power than a congressman, but they are subject to different, much lower, levels of scrutiny.

In short, politicians enjoy little freedom from exposure, while journalists enjoy the freedom to scrutinise others without being scrutinised themselves.', null, '[{"point": "Private lives: politicians'' infidelities are treated as public property and exposed in detail; journalists'' similar conduct is treated as a private matter - though infidelity is about the same in both groups", "marks": 4}, {"point": "Finances: politicians must declare every penny of their wealth; journalists, many richer, declare nothing, not even how their reporting benefits them", "marks": 3}, {"point": "Power without scrutiny: senior journalists often enjoy more effective power than congressmen yet face far less scrutiny; double standard (''do unto others'')", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2019b7-cs', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 2 (10 marks)
How does the absolute power of the Western journalist in the Third World corrupts absolutely?', 'Adapting Lord Acton''s saying, the author argues that Western journalists arrive in developing countries with enormous power, and that this power corrupts their behaviour.

1. The myth of the underdog: journalists like to see themselves as lone rangers fighting monstrous bureaucracies and evil, corrupt Third World governments. In reality, even in Washington the most powerful officials court them and return their calls.

2. Power like a colonial proconsul: a correspondent of an influential Western paper arriving in a Third World capital has as much power as a 19th-century colonial proconsul; the host government ignores him "at its own peril". He expects to see the president, prime minister and foreign minister, and if refused, he responds with indignation - as in the actual letter from The Guardian reminding a government that kings and presidents grant it interviews.

3. No reciprocity: he would be puzzled if a journalist from The Times of India demanded similar access in Washington, and would justify the imbalance by claiming his paper is better, never admitting that leaders cannot refuse the NYT because it controls access to key minds in Washington.

4. Power without accountability: he enjoys "the delicious fruits of power" without the trappings of office, so he never has to admit, even to himself, that he holds and uses power.

This unchecked, unacknowledged power leads to arrogance and double standards - which is how absolute power corrupts absolutely.', null, '[{"point": "Myth of the underdog ''lone ranger'': journalists see themselves as battling evil, corrupt Third World governments, though in reality they are courted by the powerful", "marks": 3}, {"point": "Power like a colonial proconsul: governments ignore them at their peril; they demand interviews with presidents, prime ministers and ministers and react with indignation if refused (The Guardian letter)", "marks": 4}, {"point": "No reciprocity and power without accountability: dismiss requests from e.g. The Times of India journalists; control gateways to key minds in Washington; enjoy the ''delicious fruits of power'' without admitting it", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2019b7-cs', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 3 (10 marks)
What is the tone of the author in the essay? Justify your answer by substantiating with three quotations (or citations) from the essay.', 'The author''s tone is critical, provocative and ironic - at times openly sarcastic - towards Western, especially American, journalists. He challenges their claim to moral superiority on human rights and press freedom and wants them to show "a little more humility".

1. "It is never a pleasant experience to be lowered from a pedestal. I apologise for any psychological discomfort that my remarks may cause." - the mock apology is ironic and signals that he intends to knock the West off its pedestal. He even calls his points "heresies", provoking his readers.

2. "From Gary Hart to Bill Clinton, there has developed an honourable journalistic tradition that the infidelities of a politician are public property" - "honourable" is used sarcastically, and he adds that "Power proves to be a great aphrodisiac" for both groups.

3. "It was as inconceivable as trying to exercise dissent in the court of Attila the Hun." - an exaggerated, mocking comparison of the power of Washington journalists.

4. "Never would he admit that he had arrived in a Third World capital with as much power as a colonial proconsul in the 19th century" and "What is sweet about this exercise of power ... is that he would never have to admit that he was savouring the delicious fruits of power" - sarcasm exposing hypocrisy.

These quotations show a deliberately sharp, ironic and critical tone.', null, '[{"point": "Tone correctly identified: critical, provocative/ ironic and sarcastic (also defiant, mocking) towards Western journalists and their claim to moral superiority", "marks": 4}, {"point": "Three apt quotations or citations from the passage that show this tone", "marks": 4}, {"point": "Explanation linking each quotation to the tone", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2019b7-cs', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Among many others, one of the educational reforms of the current government is the introduction of Technical and Vocational Education and Training (TVET). Considering the Bhutanese outlook toward social status and prestige, how will the TVET reform work in Bhutan? Validate your argument with empirical evidences. (10 marks)', 'TVET can succeed in Bhutan only if it overcomes the social preference for white-collar jobs.

The challenge: many Bhutanese associate prestige with office work, especially in the civil service, and view technical and manual work as meant for those who fail exams. As evidence, technical training institutes have long had empty seats, while tens of thousands of foreign workers fill construction, electrical and mechanical jobs in Bhutan. At the same time, youth unemployment has stayed high, and many graduates wait years for office jobs - showing a mismatch between aspirations and the jobs the economy offers.

How the reform can work:
1. Introducing TVET subjects in schools gives students early exposure and respect for skills.
2. Better pay, recognised qualifications (national vocational qualifications), career progression and safe working conditions can raise the status of skilled work.
3. Modernising institutes and courses (ICT, automobile, electrical, hospitality) and linking them to industry and to overseas employment make TVET attractive.
4. Publicising successful skilled entrepreneurs and contractors changes attitudes; in many developed countries skilled tradespeople earn as much as graduates.
5. Initiatives such as De-suung skilling programmes have already attracted many young people to construction and technical trades.

Conclusion: the reform will work gradually if it is matched with better incomes, recognition and a change in mindset led by parents, schools and leaders. Without these, TVET risks remaining a second choice.', null, '[{"point": "Challenge: social status and prestige attached to white-collar/ civil service jobs; TVET seen as for ''failures''; evidence - low TVET enrolment, unfilled technical jobs held by foreign workers, youth unemployment", "marks": 4}, {"point": "How it can work: TVET in schools, better pay and certification (Bhutan Vocational Qualifications), modern institutes, links with industry and jobs abroad, success stories, De-suung skilling", "marks": 4}, {"point": "Balanced judgement/ conclusion with evidence", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-tvet-and-education-reform'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Over the past years, the research for ''The Mindset of Success'' has shown that how we think is the new frontier of performance. The difference between the ''good'' and the ''great'' is the difference between your mindset and your skill set. Skills may not be a good indicator of performance, as one American CEO put it: "I hire most people for their skills and fire most for their values."
In your opinion, what will contribute more to the performance and development of our country? The Mindset or the Skill Set? Justify your stance with illustrations and empirical examples. (10 marks)', 'In my view, the mindset contributes more to Bhutan''s performance and development, although skills remain essential.

Why mindset matters more:
1. Values decide how skills are used. A highly skilled engineer or accountant who lacks integrity can cause great harm - corruption and embezzlement cases in Bhutan have usually involved capable, educated people. As the CEO said, people are hired for skills but fired for values.
2. A growth mindset - willingness to learn, accept feedback and adapt - allows people to gain new skills as technology changes. Skills become outdated; attitude lasts.
3. His Majesty The King has often reminded civil servants and youth that integrity, dedication, hard work and a sense of service are what will make Bhutan succeed, not qualifications alone.
4. The success of De-suung volunteers during the COVID-19 pandemic came largely from their attitude of selfless service, discipline and teamwork; many were trained quickly in the skills needed.
5. Attitude to work - for example, the reluctance of some youth to take up technical and farm jobs - holds back development more than lack of skill.

Why skills still matter: a small country building hydropower, digital services, health care and industries needs doctors, engineers, ICT experts and skilled workers. Bhutan still employs many foreign workers because of skill shortages.

Conclusion: the ideal is the right mindset combined with the right skills, but the mindset is the foundation on which skills can be built and used well. Bhutan should therefore invest in values education and leadership as much as in technical training.', null, '[{"point": "Clear stance (either, or both with one weighted more)", "marks": 2}, {"point": "Justification for mindset: values (integrity, dedication, tha damtshig, ley jumdrey), growth mindset, attitude to work and service; examples (corruption cases, His Majesty''s emphasis on values, Desuups'' service)", "marks": 4}, {"point": "Role of skills and examples (hydropower, ICT, health need technical skills; skill shortages and foreign workers); conclusion that both are needed", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-mindset-and-skills'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'With teachers and medical practitioners as the highest paid civil servants in the country, the media (especially the social media) in the region applauded the move; however, within the country, people raised hue and cry about the disparity in the pay raise. In your opinion, do the teachers and medical practitioners in Bhutan deserve to be the highest paid civil servants? (10 marks)', 'In 2019 the government raised the pay and allowances of teachers and health professionals, making them among the highest paid civil servants. The move was praised abroad but criticised at home for the gap it created.

Why they deserve it:
1. Education and health are the foundations of GNH and of a knowledge-based society; teachers shape every future citizen and doctors and nurses save lives.
2. Both professions carry heavy workloads, long hours and great responsibility, often in remote schools and health centres with difficult living conditions.
3. Bhutan has faced shortages and high attrition of teachers and doctors; better pay helps attract the best students into teaching and medicine and retain experienced staff.
4. Doctors and specialists train for many years, and the profession was losing people to private practice and jobs abroad.

Concerns:
1. Other civil servants - engineers, agriculture and livestock extension workers, administrators - also work hard and in remote places, and large disparities can lower their morale and cause resentment.
2. Pay should be linked to performance and responsibility, not only to profession.
3. The extra cost must be sustainable for the budget.

My opinion: teachers and medical practitioners deserve higher pay because of the critical and demanding nature of their work and the shortages Bhutan faces. However, the government should also recognise other critical and hard-to-fill posts through allowances, link pay to performance, and explain its reasons clearly to keep the civil service united.', null, '[{"point": "Context: 2019 pay revision gave teachers and health professionals higher allowances/ pay to attract and retain them; reaction", "marks": 2}, {"point": "Arguments for: nation-building role of education and health, heavy workload, remote postings, shortage and attrition of teachers and doctors, long training, GNH priority", "marks": 4}, {"point": "Arguments against/ concerns: disparity and morale of other civil servants, other critical professions (engineers, agriculture, police), fiscal cost; balanced opinion and suggestions", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-civil-service-pay'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'India''s attempt to land a robotic spacecraft near the moon''s South Pole appeared to end in failure. The initial parts of the descent went smoothly. But less than two miles above the surface, the trajectory diverged from the planned path. The mission control room fell silent as communications from the lander were lost. Will you consider India''s moon landing mission a complete failure? (10 marks)', 'I would not consider India''s Chandrayaan-2 mission a complete failure.

What failed: in September 2019 the Vikram lander lost contact about 2.1 km above the lunar surface and crash-landed, so India could not achieve a soft landing near the Moon''s south pole on that attempt.

Why it was not a complete failure:
1. The mission had three parts - orbiter, lander and rover. The orbiter was placed successfully in lunar orbit and continued working for years, sending high-resolution images and data on water-ice, minerals and the Moon''s surface. ISRO said most mission objectives were met.
2. India gained valuable experience in launching, travelling to the Moon, entering orbit and attempting a landing - very few countries had come so close.
3. The mission was carried out at a much lower cost than similar missions by other nations.
4. It inspired young people in India and the region to take an interest in science and technology.
5. Failure in science is a source of learning: ISRO studied what went wrong in the lander''s guidance software and engines. Using those lessons, Chandrayaan-3 landed successfully near the lunar south pole in August 2023, making India the first country to do so.

Bhutan too benefits from India''s space programme: ISRO helped launch Bhutan''s satellites and trained Bhutanese engineers. Like Chandrayaan-2, every setback can be a step towards success if we learn from it.', null, '[{"point": "Stand: not a complete failure; Chandrayaan-2 (2019) - Vikram lander lost, but the orbiter succeeded", "marks": 3}, {"point": "Evidence: orbiter continued to orbit and send high-resolution data (water, minerals, mapping); most mission objectives met; technology and experience gained; low cost; public interest", "marks": 4}, {"point": "Lessons and later outcome (Chandrayaan-3 landed near the south pole in August 2023); value of failure in science; relevance for Bhutan (e.g. Bhutan''s satellites with ISRO help)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-science-and-space'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The territory of Bhutan comprises twenty Dzongkhags with each Dzongkhag consisting of Gewogs and Thromdes. Alteration of areas and boundaries of any Dzongkhag or Gewog shall be done only with the consent of not less than', null, 'Article 1 of the Constitution requires the consent of not less than three-fourths of the total number of members of Parliament.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'three-fourth of the total number of members of Parliament.', true, 1), ('B', 'all the members of the Parliament.', false, 2), ('C', 'two-third of the total number of the members of the Parliament.', false, 3), ('D', 'one-fourth of the total number of the members of Parliament.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a requirement for a person who applies for citizenship by naturalization in Bhutan?', null, 'Article 6(3) of the Constitution lists 15 years'' lawful residence, no record of imprisonment and ability to speak and write Dzongkha (among others); 18 years of age is not one of them (the Citizenship Act 1985 sets 21 years).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Be able to speak and write Dzongkha.', false, 1), ('B', 'Have lawfully resided in Bhutan for at least fifteen years.', false, 2), ('C', 'Not have any record of imprisonment for criminal offences within the country or outside.', false, 3), ('D', 'Must have attained 18 years of age.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan signed the Rio Convention on Biological Diversity on 11 June 1992 but became a party to the convention in', null, 'Bhutan ratified the Convention on Biological Diversity on 25 August 1995.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1994', false, 1), ('B', '1995', true, 2), ('C', '1993', false, 3), ('D', '1996', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What was the theme of the International Youth Day in 2019?', null, 'The UN theme for International Youth Day 2019 (12 August) was ''Transforming Education''.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transforming Education', true, 1), ('B', 'Mother Tongue Education', false, 2), ('C', 'Educate the Teachers', false, 3), ('D', 'Wholesome Education', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the 2018 general election, the DNT party won the election with', null, 'Druk Nyamrup Tshogpa won 30 seats and DPT 17 in the 2018 National Assembly election.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '32 of the National Assembly''s 47 seats.', false, 1), ('B', '30 of the National Assembly''s 47 seats.', true, 2), ('C', '31 of the National Assembly''s 47 seats.', false, 3), ('D', '29 of the National Assembly''s 47 seats.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which institution is Mr. Udaya Kumar Dharmalingam who invented the Indian currency rupee symbol (₹) associated with?', null, 'D. Udaya Kumar designed the rupee symbol (2010) and joined IIT Guwahati as a faculty member.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IIT Bombay', false, 1), ('B', 'IIT Guwahati', true, 2), ('C', 'IIT Kharagpur', false, 3), ('D', 'IIT Delhi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the name of Facebook''s new digital currency?', null, 'Facebook announced the Libra digital currency in June 2019 (later renamed Diem).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glossier', false, 1), ('B', 'Polaroid', false, 2), ('C', 'Genius', false, 3), ('D', 'Libra', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When was the national flag of Bhutan adopted?', null, 'The present form of the national flag was adopted in 1969 (the first flag was made for the 1949 treaty signing); the National Assembly codified its rules in 1972.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1968', false, 1), ('B', '1967', false, 2), ('C', '1969', true, 3), ('D', '1970', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the name of the drone to be launched by NASA that would fly to the Saturn moon Titan?', null, 'NASA selected the Dragonfly rotorcraft mission to Titan in June 2019.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mayfly', false, 1), ('B', 'Botfly', false, 2), ('C', 'Dragonfly', true, 3), ('D', 'Butterfly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Greenpeace data, which country is the largest emitter of anthropogenic sulphur dioxide (SO2) which is produced from burning of coal and greatly contributes to air pollution?', null, 'Greenpeace''s 2019 analysis of NASA satellite data found India to be the largest emitter of anthropogenic SO2.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'India', true, 1), ('B', 'China', false, 2), ('C', 'Russia', false, 3), ('D', 'USA', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country will host the 46th G7 summit in 2020?', null, 'The United States held the G7 presidency in 2020 (the summit was later cancelled because of COVID-19).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'China', false, 1), ('B', 'United Kingdom', false, 2), ('C', 'United States', true, 3), ('D', 'France', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The lyrics of the National Anthem of Bhutan was originally composed by', null, 'The lyrics of Druk Tsendhen were written by Dasho Gyaldun Thinley in 1953; Aku Tongmi composed the music.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dorji Lopen Dolop Droeb Namgay', false, 1), ('B', 'Aku Tongmi', false, 2), ('C', 'Pekar Jungney, the first Je Khenpo', false, 3), ('D', 'Dasho Gyaldun Thinley', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a baby cow is called ''calf'' a baby monkey is called', null, 'A young monkey is called an infant.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'kit.', false, 1), ('B', 'baby.', false, 2), ('C', 'infant.', true, 3), ('D', 'kid.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Royal Civil Service Commission (RCSC) established through a royal charter?', null, 'The RCSC was established by Royal Charter in 1982.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1982', true, 1), ('B', '1980', false, 2), ('C', '1981', false, 3), ('D', '1983', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ ང་བཅས་ར་འཛམ་བུ་གླིང་ནང་ ག་ནི་བ་ཉམས་དགའ་བའི་ དཔལ་ལྡན་འབྲུག་པའི་རྒྱལ་ཁབ་འདི་ནང་ དུས་ཚོད་ཀྱི་འགྱུར་བ་དང་བསྟུན་ རྒྱལ་སྤྱིའི་ལམ་ལུགས་དང་མཐུན་པའི་ དམངས་གཙོའི་རིང་ལུགས་ གཞི་བཙུགས་གནང་པའི་སྐོར་ལས་ ལོ་རྒྱུས་དུམ་གྲ་ཅིག་ཞུ་བ་ཅིན་ དེ་ཡང་འབྲུག་མི་ཡོངས་ཀྱི་ དྲིན་ཅན་གྱི་གཙུག་རྒྱན་ ཆོས་རྒྱལ་བྱང་ཆུབ་སེམས་དཔའ་ དཔལ་མི་དབང་ཡབ་སྲས་རྣམ་གཉིས་ཀྱིས་ སྐུ་མངོན་པར་མཐོ་བའི་གསེར་ཁྲིའི་སྟེང་ལས་ རྒྱལ་ཁབ་དང་མི་སེར་གྱི་ མཐའ་དོན་ཁོ་ན་ལུ་གཟིགས་ཏེ་ མི་དབང་རྒྱལ་པོའི་སྐུ་དབང་ དམངས་གཙོའི་རིང་ལུགས་གུ་སྦྱར་ཞིནམ་ལས་ མི་སེར་དམངས་ལུ་ གསོལ་ར་སྦེ་གནང་སྟེ་ཡོད།

དེ་ཡང་ མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གིས་ སྤྱི་ལོ་༢༠༠༡ ལས་དབུ་བཙུགས་ དམངས་གཙོའི་རིང་ལུགས་ཀྱི་དོན་ལུ་ རྩ་ཁྲིམས་ཆེན་མོ་བཞེངས་དགོ་པའི་ བཀའ་ལུང་དང་ལམ་སྟོན་ཟབ་མོ་ གནང་མ་གིས་མ་ཚད་ དམངས་གཙོའི་རིང་ལུགས་ གཞི་བཙུགས་འབད་དགོ་པའི་དགོས་པ་དང་ ཕན་ཡོན་གྱི་སྐོར་ལས་ཡང་ མི་སེར་ཡོངས་ལུ་ བཀའ་སློབ་གསེར་གྱི་ཐིགས་པ་ ཡང་ལས་ཡང་དུ་གནང་ཞིནམ་ལས་ སྤྱི་ལོ་༢༠༠༦ ལུ་ འབྲུག་གི་བཙག་འཐུ་ལྷན་ཚོགས་ གཞི་བཙུགས་གནང་། དེ་ལས་ཚུར་ རིམ་པ་བཞིན་དུ་ ལྷན་ཚོགས་དེ་ནང་ཕྱག་ལཱ་གནང་མི་དང་ མི་སེར་ཡོངས་ལུ་ བཙག་འཐུའི་བྱ་རིམ་དང་ ལམ་ལུགས་ཚུ་ནང་ སྦྱོང་བརྡར་དང་སྦྱང་བ་ཚུ་ མ་བཏུབ་བཏུབ་སྦེ་གནང་ཡི།

དེ་ལས་སྤྱི་ལོ་༢༠༠༧ སྤྱི་ཟླ་༡༢ པའི་སྤྱི་ཚེས་༣༡ ལུ་ བཙག་འཐུ་ལྷན་ཚོགས་ཀྱི་ཁ་ཐུག་ལས་ དང་པ་རྒྱལ་ཡོངས་ཚོགས་སྡེའི་བཙག་འཐུ་ཤོ་ཐེངས་དང་པ་ རྫོང་ཁག་ ༡༥ ནང་འགོ་འདྲེན་འཐབ། ཤོ་ཐེངས་གཉིས་པ་ སྤྱི་ལོ་༢༠༠༨ ཀྱི་སྤྱི་ཟླ་༡ པའི་སྤྱི་ཚེས་༢༩ ལུ་ ལྷག་ལུས་རྫོང་ཁག་ ༥ ནང་ འགོ་འདྲེན་འཐབ་སྟེ་ རྒྱལ་ཡོངས་ཚོགས་སྡེའི་བཙག་འཐུ་འདི་ རྫོང་ཁག་ ༢༠ ནང་ ལེགས་ཤོམ་སྦེ་མཇུག་བསྡུ་ཞིནམ་ལས་ མི་སེར་གྱི་འཐུས་མི་སྐུ་ཚབ་ ༢༠ མགུར་ རྩ་ཁྲིམས་ཆེན་མོའི་དགོངས་དོན་ལྟར་དུ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཞབས་ལས་ ཁྱད་ལྡན་གྱི་མི་ངོམ་ ༥ ཁ་སྐོང་སྦེ་ འདེམས་བསྐོས་གནང་སྟེ་ ཡོངས་བསྡོམས་འཐུས་མི་གྲངས་ ༢༥ སྦེ་འབྲུག་གི་རྒྱལ་ཡོངས་ཚོགས་སྡེ་ མ་བཏུབ་བཏུབ་སྦེ་ དབུ་བཙུགས་གནང་ཡོདཔ་མ་ཚད།

རྒྱལ་ཡོངས་ཚོགས་འདུའི་ཐད་ཁར་ཡང་ སྤྱི་ལོ་༢༠༠༧ སྤྱི་ཟླ་༣ པའི་སྤྱི་ཚེས་༡༩ ལུ་ བཙག་འཐུ་ལྷན་ཚོགས་ཀྱིས་ མི་སེར་གྱི་ཁ་ཐུག་ལས་ སྲིད་ཚོགས་བཟོ་ཆོག་པའི་ ཁྱབ་བསྒྲགས་གནང་མི་དང་འཁྲིལ་ཏེ་ སྲིད་ཚོགས་ཀྱི་ཚོགས་པ་འགོ་དང་པ་ མི་སེར་དམངས་གཙོ་ཚོགས་པ་དང་། འབྲུག་ཕུན་སུམ་ཚོགས་པ་གཉིས་ཐོན་པའི་ཤུལ་མར་ སྤྱི་ལོ་༢༠༠༨ སྤྱི་ཟླ་༥ པའི་སྤྱི་ཚེས་༢༨ ལུ་ ཚོགས་རྒྱན་འགོ་འདྲེན་འཐབ་ཐོག་ལས་ འབྲུག་ཕུན་སུམ་ཚོགས་པ་གིས་ གཞུང་སྐྱོང་ཚོགས་པ་དང་ མི་སེར་དམངས་གཙོ་ཚོགས་པ་གིས་ ལྡོག་ཕྱོགས་ཚོགས་པ་སྦེ་ བཙག་འཐུ་གྲུབ་སྟེ་ འབྲུག་ལུ་དམངས་གཙོའི་རིང་ལུགས་ སྒྲིང་སྒྲིང་སྦེ་ གཞི་བཙུགས་གནང་སྟེ་བཀའ་དྲིན་བསྐྱངས་ཡོད།།

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ གསུམ་གྱི་ལན་བྲིས།

ཀ༽ འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༩)
༡- རྒྱལ་ཡོངས་ཚོགས་སྡེའི་བྱ་རིམ་ནང་ ག་ཅིའི་དགོངས་དོན་ལྟར་དུ་ ག་གིས་ མི་ངོ་ག་དེ་ཅིག་ འདེམས་བསྐོས་གནངམ་ཨིན་ན? (༢)
༢- མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གིས་ ག་ཅིའི་དགོངས་དོན་ལུ་གཟིགས་ཏེ་ རྩ་ཁྲིམས་ཆེན་མོ་བཞེངས་དགོ་པའི་བཀའ་ལུང་དང་ལམ་སྟོན་ཟབ་མོ་གནང་གནངམ་ཨིན་ན? (༢)
༣- རྒྱལ་ཡོངས་ཚོགས་སྡེའི་ བཙག་འཐུ་འདི་ མཐའ་མཇུག་ར་ ཤོ་ཐེངས་ག་ཅི་ནང་ རྫོང་ཁག་ག་དེམ་ཅིག་འགོ་འདྲེན་འཐབ་སྟེ་ ག་དེ་སྦེ་མཇུག་བསྡུ་ནུག? (༢)
༤- མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གིས་ དམངས་གཙོའི་རིང་ལུགས་ དབུ་བཙུགས་གནང་ནིའི་དོན་ལུ་ ལྷན་ཚོགས་ག་ཅི་ཟེར་མི་འདི་ གཞི་བཙུགས་གནང་སྟེ་ ག་ལུ་ ག་ཅིའི་སྦྱང་བ་ཚུ་གནང་ནུག? (༢)
༥- བཙག་འཐུ་ལྷན་ཚོགས་ཀྱིས་ རྒྱལ་ཡོངས་ཚོགས་འདུའི་དོན་ལུ་ སྤྱི་ཚོགས་དང་པའི་ཚོགས་རྒྱན་འདི་ སྤྱི་ཚེས་ནམ་ འགོ་འདྲེན་འཐབ་ནུག? (༡)

(Marks: 12 - set to the latest RCSC layout; the 2019 paper gave 9.)', '༡ རྩ་ཁྲིམས་ཆེན་མོའི་ དགོངས་དོན་ལྟར་དུ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ ཞབས་ལས་ ཁྱད་ལྡན་གྱི་ མི་ངོམ་ ༥ ཁ་སྐོང་སྦེ་ འདེམས་བསྐོས་གནང་ཡི།
༢ རྒྱལ་ཁབ་དང་ མི་སེར་གྱི་ མཐའ་དོན་ ཁོ་ན་ལུ་ གཟིགས་ཏེ་ དམངས་གཙོའི་ རིང་ལུགས་ཀྱི་དོན་ལུ་ རྩ་ཁྲིམས་ཆེན་མོ་ བཞེངས་དགོ་པའི་ བཀའ་ལུང་ གནང་ཡི།
༣ ཤོ་ཐེངས་དང་པ་ སྤྱི་ལོ་ ༢༠༠༧ སྤྱི་ཟླ་ ༡༢ པའི་ སྤྱི་ཚེས་ ༣༡ ལུ་ རྫོང་ཁག་ ༡༥ ནང་ དང་ ཤོ་ཐེངས་གཉིས་པ་ སྤྱི་ལོ་ ༢༠༠༨ སྤྱི་ཟླ་ ༡ པའི་ སྤྱི་ཚེས་ ༢༩ ལུ་ ལྷག་ལུས་ རྫོང་ཁག་ ༥ ནང་ འགོ་འདྲེན་འཐབ་སྟེ་ རྫོང་ཁག་ ༢༠ ནང་ ལེགས་ཤོམ་སྦེ་ མཇུག་བསྡུ་ནུག།
༤ སྤྱི་ལོ་ ༢༠༠༦ ལུ་ འབྲུག་གི་ བཙག་འཐུ་ལྷན་ཚོགས་ གཞི་བཙུགས་གནང་སྟེ་ ལྷན་ཚོགས་ནང་ ཕྱག་ལཱ་གནང་མི་དང་ མི་སེར་ཡོངས་ལུ་ བཙག་འཐུའི་ བྱ་རིམ་དང་ ལམ་ལུགས་ཚུ་ནང་ སྦྱོང་བརྡར་དང་ སྦྱང་བ་ གནང་ནུག།
༥ སྤྱི་ལོ་ ༢༠༠༨ སྤྱི་ཟླ་ ༥ པའི་ སྤྱི་ཚེས་ ༢༨ ལུ་ (ཡིག་རྒྱུགས་ནང་ བཀོད་དོ་བཟུམ)།', null, '[{"point": "༡ རྩ་ཁྲིམས་ཆེན་མོའི་དགོངས་དོན་ལྟར་དུ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཞབས་ལས་ ཁྱད་ལྡན་གྱི་མི་ངོམ་ ༥ འདེམས་བསྐོས་གནང་ཡི།", "marks": 3.0}, {"point": "༢ རྒྱལ་ཁབ་དང་མི་སེར་གྱི་ མཐའ་དོན་ཁོ་ན་ལུ་གཟིགས་ཏེ་ (དམངས་གཙོའི་རིང་ལུགས་ཀྱི་དོན་ལུ)", "marks": 2.5}, {"point": "༣ ཤོ་ཐེངས་དང་པ་ (༣༡/༡༢/༢༠༠༧) རྫོང་ཁག་ ༡༥ དང་ ཤོ་ཐེངས་གཉིས་པ་ (༢༩/༡/༢༠༠༨) ལྷག་ལུས་རྫོང་ཁག་ ༥ - རྫོང་ཁག་ ༢༠ ནང་ ལེགས་ཤོམ་སྦེ་ མཇུག་བསྡུ་ཡི།", "marks": 2.5}, {"point": "༤ འབྲུག་གི་བཙག་འཐུ་ལྷན་ཚོགས་ (༢༠༠༦) - ལྷན་ཚོགས་ནང་ ཕྱག་ལཱ་གནང་མི་དང་ མི་སེར་ཡོངས་ལུ་ བཙག་འཐུའི་བྱ་རིམ་དང་ ལམ་ལུགས་ཀྱི་ སྦྱོང་བརྡར་དང་ སྦྱང་བ།", "marks": 2.5}, {"point": "༥ སྤྱི་ལོ་ ༢༠༠༨ སྤྱི་ཟླ་ ༥ པའི་ སྤྱི་ཚེས་ ༢༨ (ཡིག་རྒྱུགས་ནང་བཀོད་དོ་བཟུམ)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text from a PDF whose font hides or drops some stacked letters; repaired: compare with the PDF.", "Item ༥: the passage gives the National Assembly poll as ༢༨/༥/༢༠༠༨; the actual date was 24 March 2008 - accept the date as written in the passage."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2019b7-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 3.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.5, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཁ༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་ ༦x༠.༥=༣)
༡) རྒྱལ་སྤྱི།  ༢) མཐའ་དོན།  ༣) ཐད་ཁ།  ༤) རྩ་ཁྲིམས།  ༥) ཤོ་ཐེངས།  ༦) སྲིད་ཚོགས།

(Marks: 4 - set to the latest RCSC layout; the 2019 paper gave 3.)', '༡ འབྲུག་གིས་ རྒྱལ་སྤྱིའི་ ཚོགས་སྡེ་ ལེ་ཤ་ཅིག་ནང་ ཞུགས་ཏེ་ཡོད།
༢ ཞི་གཡོགཔ་ཚུ་གིས་ རྒྱལ་ཁབ་ཀྱི་ མཐའ་དོན་ལུ་ ལཱ་ འབད་དགོ།
༣ ཤེས་རིག་གི་ ཐད་ཁར་ ང་བཅས་ཀྱིས་ ཡར་འཕེལ་ ལེ་ཤ་ ཐོབ་ཡོད།
༤ རྩ་ཁྲིམས་ཆེན་མོ་འདི་ རྒྱལ་ཁབ་ཀྱི་ ཁྲིམས་ཡོངས་ལས་ མཐོ་ཤོས་ ཨིན།
༥ སློབ་ཕྲུག་ཚུ་ ཤོ་ཐེངས་གཉིས་ལུ་ བགོ་སྟེ་ ཆོས་རྒྱུགས་ བཏང་ཡི།
༦ སྲིད་ཚོགས་ག་རའི་ བཙག་འཐུའི་ ཁས་བླངས་ཚུ་ ལག་ལེན་ འཐབ་དགོ།', null, '[{"point": "ཚིག་ ༦ ལུ་ རྗོད་ཚིག་ ཀྲིག་ཀྲི་ (ཚིག་རེ་ལུ་ ༠.༥) - ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་མེན་པ།", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2019b7-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ག༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ རྣམ་གྲངས་ ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༦x༠.༥=༣)
༡) མི་དབང་།  ༢) ཧེང་སྐལ།  ༣) ཡིད་ངེ་ཐིང་ངེ་།  ༤) བརྟན་ཏོག་ཏོ།  ༥) ག་ར།  ༦) འཁྲིལ།

(Marks: 4 - set to the latest RCSC layout; the 2019 paper gave 3.)', 'མི་དབང་ = རྒྱལ་པོ (ཡང་ན་ མངའ་བདག)། ཧེང་སྐལ = ཁོ་ན (to confirm)། ཡིད་ངེ་ཐིང་ངེ = ཉམས་དགའ་བ། བརྟན་ཏོག་ཏོ = སྒྲིང་སྒྲིང་། ག་ར = ཡོངས། འཁྲིལ = བསྟུན (ཡང་ན་ ལྟར་དུ)།', null, '[{"point": "མི་དབང → རྒྱལ་པོ / མངའ་བདག། ཧེང་སྐལ → ཁོ་ན (to confirm)། ཡིད་ངེ་ཐིང་ངེ → ཉམས་དགའ་བ། བརྟན་ཏོག་ཏོ → སྒྲིང་སྒྲིང་། ག་ར → ཡོངས། འཁྲིལ → བསྟུན / ལྟར་དུ (ཚིག་རེ་ལུ་ ༠.༥)", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Synonyms: a Dzongkha teacher should confirm the expected words from the passage, especially ཧེང་སྐལ།"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2019b7-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ཨིང་སྐད་ནང་ཡོད་པའི་ ཡིག་རྒྱུགས་འདི་ རྫོང་ཁ་ནང་ལུ་ སྐད་སྒྱུར་འབད། (གནད་དོན་ཕོག་མ་ཕོག་དང་ གོ་རིམ་ སྡེབ་སྦྱོར་ཚུ་ལུ་བལྟ་སྟེ་ སྐུགས་བྱིན་ནི) (སྐུགས་ ༡༥)

The wealth of peace, compassion, and harmony cannot be given to you by others; you yourself have to exert effort to bring the training into the mind. No one wants to be ugly and destructive, but as soon as anger and hatred arise in the mind, all the ugliness manifests and you become destructive. Everyone around grows fearful, so you are isolated.

In contrast, when mind is kept in the state of loving-kindness and compassion there is space for peace and clarity and all other people will respect and rely on you. This makes you a good human being and makes it worthwhile to have a precious human life. So, whether in the conventional life or spiritual, strive on a day-to-day basis to bring joy and happiness. For spiritual progress toward enlightenment, the practice of patience is one of the most important trainings because it eliminates delusion and hatred.

(The Jewel Ornament of Liberation by Gampopa)', 'ཞི་བདེ་དང་ སྙིང་རྗེ་ མཐུན་ལམ་གྱི་ ནོར་འདི་ མི་གཞན་གྱིས་ ཁྱོད་ལུ་ བྱིན་མི་ཚུགས། སེམས་ནང་ བློ་སྦྱོང་ བཙུགས་ནིའི་དོན་ལུ་ ཁྱོད་རང་གིས་ བརྩོན་ཤུགས་ བསྐྱེད་དགོ། མི་ག་གིས་ཡང་ ཉམས་ངན་དང་ གནོད་འཚེ་ཅན་ ཨིན་ནི་ མི་འདོད། ཨིན་རུང་ སེམས་ནང་ ཁྲོ་བ་དང་ ཞེ་སྡང་ སྐྱེས་ཚར་བའི་ཤུལ་ལས་ ཉམས་ངན་ག་ར་ མངོན་གསལ་ཐོན་ཏེ་ ཁྱོད་ གནོད་འཚེ་ཅན་ཅིག་ འགྱུར་འགྱོཝ་ཨིན། མཐའ་འཁོར་གྱི་ མི་ག་ར་ འཇིགས་སྐྲག་ སྐྱེ་སྟེ་ ཁྱོད་ རྐྱངམ་གཅིག་ ལུས་འགྱོཝ་ཨིན།

དེ་ལས་ལྡོག་སྟེ་ སེམས་འདི་ བྱམས་པ་དང་ སྙིང་རྗེའི་ ངང་ལུ་ བཞག་པ་ཅིན་ ཞི་བདེ་དང་ གསལ་བའི་ གོ་སྐབས་ ཡོདཔ་ཨིན་པའི་ཁར་ མི་གཞན་ག་རའི་ ཁྱོད་ལུ་ གུས་ཞབས་འབད་དེ་ བློ་གཏད་བཅོལཝ་ཨིན། དེ་གིས་ ཁྱོད་ མི་ལེགས་ཤོམ་ཅིག་ བཟོཝ་མ་ཚད་ དལ་འབྱོར་གྱི་ མི་ལུས་ རིན་པོ་ཆེ་ ཐོབ་མི་འདི་ཡང་ དོན་ཡོད་ཅན་ བཟོཝ་ཨིན། དེ་འབདཝ་ལས་ འཇིག་རྟེན་གྱི་ འཚོ་བ་ ཨིན་རུང་ ཆོས་ཀྱི་ འཚོ་བ་ ཨིན་རུང་ ཉིན་བསར་ དགའ་སྐྱིད་དང་ བདེ་སྐྱིད་ བསྐྱེད་ནིའི་ བརྩོན་ཤུགས་ བསྐྱེད། བྱང་ཆུབ་ཀྱི་ ལམ་ལུ་ ཡར་འཕེལ་ འགྱོ་ནིའི་དོན་ལུ་ བཟོད་པ་ སྒོམ་ནི་འདི་ གཏི་མུག་དང་ ཞེ་སྡང་ སྤངས་ཐུབ་ནི་ལས་ བློ་སྦྱོང་ ཁག་ཆེ་ཤོས་ཅིག་ ཨིན།

(སྒམ་པོ་པའི་ དམ་ཆོས་ཡིད་བཞིན་གྱི་ནོར་བུ་ ཐར་པ་རིན་པོ་ཆེའི་རྒྱན་ལས།)', null, '[{"point": "གནད་དོན་ཕོག་མ་ཕོག་ - དོན་ཚན་ཆ་ཚང་ མ་ལུས་པར་ (ཞི་བདེ་གི་ནོར་ རང་གིས་ བརྩོན་དགོཔ། ཁྲོ་བ་དང་ཞེ་སྡང་གི་ཉེས་པ། བྱམས་པ་དང་སྙིང་རྗེའི་ཕན་ཡོན། བཟོད་པ་ཁག་ཆེ།)", "marks": 7}, {"point": "ཆོས་ཀྱི་ཚིག་ (བྱམས་པ་ སྙིང་རྗེ་ བཟོད་པ་ བྱང་ཆུབ་ དལ་འབྱོར་མི་ལུས་) ཀྲིག་ཀྲི།", "marks": 3}, {"point": "གོ་རིམ་དང་ སྡེབ་སྦྱོར་ བརྡ་སྤྲོད།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'translation-english-to-dzongkha'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "source": {"title": "BCSE 2019 Main Examination, Technical category, Paper I (Language and GK)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 3.0, 3 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Paro Taktsang (Tiger''s Nest) is associated with which saint, who is believed to have flown there on the back of a tigress?', null, 'Tradition holds that Guru Padmasambhava (Guru Rinpoche) flew to Taktsang on a tigress in the 8th century and meditated there.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Drukpa Kunley', false, 1), ('B', 'Terton Pema Lingpa', false, 2), ('C', 'Guru Padmasambhava', true, 3), ('D', 'Zhabdrung Ngawang Namgyel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Ngultrum introduced as the currency of Bhutan?', null, 'The Ngultrum was introduced in 1974; it is pegged at par with the Indian Rupee.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1983', false, 1), ('B', '1974', true, 2), ('C', '1964', false, 3), ('D', '1968', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the largest protected area (national park) of Bhutan?', null, 'Wangchuck Centennial National Park (about 4,914 sq km) is the largest protected area in Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phrumsengla National Park', false, 1), ('B', 'Wangchuck Centennial National Park', true, 2), ('C', 'Royal Manas National Park', false, 3), ('D', 'Jigme Dorji National Park', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Environment Day is observed every year on', null, 'World Environment Day, led by UNEP, is observed on 5 June.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16 September', false, 1), ('B', '11 December', false, 2), ('C', '22 April', false, 3), ('D', '5 June', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Royal Civil Service Commission is provided for under which Article of the Constitution of the Kingdom of Bhutan?', null, 'Article 26 of the Constitution establishes the Royal Civil Service Commission.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Article 24', false, 1), ('B', 'Article 25', false, 2), ('C', 'Article 27', false, 3), ('D', 'Article 26', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who was the first Druk Desi (temporal ruler) appointed under Zhabdrung Ngawang Namgyel''s dual system?', null, 'Umze Tenzin Drugyel served as the first Desi (1651-1656).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2019, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Umze Tenzin Drugyel', true, 1), ('B', 'Chhoegyal Mijur Tenpa', false, 2), ('C', 'Gyalse Tenzin Rabgye', false, 3), ('D', 'Jigme Namgyel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
