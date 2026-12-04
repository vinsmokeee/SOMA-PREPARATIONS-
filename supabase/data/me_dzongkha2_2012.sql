-- ME Paper II (Dzongkha category): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-history', 'Current affairs: Bhutan history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-literature', 'Current affairs: Bhutan literature' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-constitution', 'Current affairs: Constitution' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-international-organisations', 'Current affairs: international organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-literature', 'Current affairs: literature' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-sports', 'Current affairs: sports' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world', 'Current affairs: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-education', 'Essay: education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-youth', 'Essay: youth' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-informal-letters', 'Letter writing: informal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Most study-abroad programs should be renamed "party abroad": they are a waste of time and money. What are your views on such study-abroad programs? (25 marks)', 'Introduction: Every year many Bhutanese go abroad to study. Some critics say these programmes should be called "party abroad" because students waste time and money. In my view, this is unfair as a general judgment: study abroad is valuable, although it can be wasted by some students and some poor-quality institutions.
Benefits: Bhutan cannot yet offer every course. Our doctors, engineers, architects and many specialists were trained abroad, mostly in India, Thailand, Australia and other countries. Studying abroad also opens young minds: students learn new languages, meet people of different cultures, become independent and build networks that later help our nation. Many return with fresh ideas and skills that improve our institutions.
Where the critics are right: Freedom far from home can tempt some students to spend more time at parties than in libraries. Some private colleges abroad offer weak degrees at high fees, and families take loans that become a burden. Some graduates never return, and the country loses their talent.
Making it worthwhile: Students and parents should choose recognised institutions and courses that match the country''s needs. Government scholarships should continue to require graduates to return and serve. Before leaving, students need orientation on managing money, avoiding alcohol and drugs, and keeping their goals in mind. Above all, each student must remember the sacrifices of family and nation.
Conclusion: Study abroad is not "party abroad" by nature; it becomes so only through poor choices. Used wisely, it is one of the best investments a young Bhutanese and the country can make.', null, '[{"point": "Introduction: what study-abroad programmes are and a clear stand on the ''party abroad'' claim", "marks": 4}, {"point": "Benefits: quality and specialised courses not available at home, exposure to other cultures, languages, independence, networks, skills brought back to Bhutan (doctors, engineers)", "marks": 7}, {"point": "Where the criticism is fair: some students treat it as holiday/ party, poor-quality colleges, high cost and loans, brain drain, culture shock", "marks": 6}, {"point": "How to make it worthwhile: careful choice of institution, scholarships tied to national needs, student discipline, return and service", "marks": 5}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Our schools have the right to ban cell phones (or mobiles) in their schools. Explain why you favour or oppose such a ban. (25 marks)', 'Introduction: Mobile phones are now in almost every student''s pocket. Should schools be allowed to ban them? I favour a ban on the free use of phones in school, with clear exceptions for learning and emergencies.
Reasons for the ban: Phones distract students in class: one message or game can break a whole lesson. They make cheating in tests easy, and they are used for cyberbullying and sharing harmful pictures and videos. Expensive phones cause theft and make poorer students feel left out. Students who spend breaks on their phones talk and play less with friends, and late-night use leaves them tired in the morning. A school has a duty to protect a good learning environment, so it has the right to set rules.
The other side: Some parents want their children to carry phones for safety, especially those who travel long distances. Phones can also be useful learning tools, with dictionaries, educational apps and the internet for research, and students must learn digital skills for the modern world. A complete ban is also hard to enforce.
A sensible policy: Students who need phones could hand them in at the office or keep them switched off in lockers during school hours, and parents could call the school in an emergency. Teachers could allow phones or school tablets for specific lessons. Schools should also teach responsible "digital citizenship".
Conclusion: Schools have both the right and the reason to ban the free use of mobiles, but the ban should be practical, so that phones serve learning instead of disturbing it.', null, '[{"point": "Introduction and a clear stand (favour, oppose or favour with limits)", "marks": 4}, {"point": "Arguments for the ban: distraction in class, cheating, cyberbullying, inappropriate content, theft and inequality, less face-to-face interaction, health/ sleep", "marks": 7}, {"point": "Arguments against/ limits: safety and contact with parents, learning apps and research, digital skills needed, a total ban is hard to enforce", "marks": 6}, {"point": "Practical policy: phones kept in lockers/ off in class, teacher-approved educational use, digital citizenship lessons", "marks": 5}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Getting a driving license is an important event in the lives of many teenagers. Do you think this is true with regard to Bhutanese teenagers? What are your reasons for and against the issue in question? (25 marks)', 'Introduction: In many countries, getting a driving licence is a rite of passage that marks the move from childhood to adulthood. Is this true for Bhutanese teenagers? I think it is becoming true in our towns, but it is still less important for most young Bhutanese than for teenagers in richer countries.
Why it is important: In Thimphu, Phuentsholing and other towns, the number of cars has grown quickly, and many young people see driving as a sign of freedom and status. A licence can also lead to work as a taxi or truck driver or in delivery services, and it helps families who need someone to drive parents to hospital or children to school.
Why it is less important: In Bhutan one can get a driving licence only at the age of eighteen, so most school-going teenagers cannot have one. Cars and fuel are expensive, and many families in villages do not own a vehicle at all. For most teenagers, board examinations and college places matter far more. There are also dangers: young drivers are more likely to drive fast, show off or drink and drive, and our narrow mountain roads are unforgiving.
A responsible approach: Young people who learn to drive should be trained properly at recognised institutes, learn traffic rules and respect speed limits, and never drink and drive. Parents should set an example and not hand over vehicles to unlicensed children.
Conclusion: A driving licence is a step towards independence for some Bhutanese youth, but it is not yet the milestone it is elsewhere. What matters more is that, when they do drive, they drive responsibly.', null, '[{"point": "Introduction and a clear stand for Bhutan (partly true - more so in towns)", "marks": 4}, {"point": "Reasons it is important: independence and status, jobs (taxi, delivery, driving), family needs, growing number of cars in towns", "marks": 7}, {"point": "Reasons it is less important/ against: legal age 18, cost of cars and fuel, rural roads and limited vehicles, studies come first, risks - accidents, drink-driving, rash driving", "marks": 7}, {"point": "Responsible approach: proper training, road safety, parental guidance", "marks": 4}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-youth'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

Do you know someone who needs to hear a reassuring word, or rather read a reassuring word, from a friend? Write a comforting letter to a friend. Mention the situation your friend is in and comfort him/her through your letter. (20 marks)', 'Sherubtse College
Kanglung
20 October 2012

Dear Pema,

I heard from your sister that you did not pass the Class XII examination this year and that you have been staying at home, refusing to meet anyone. I wanted to write to you at once.

I can imagine how disappointed you feel after working so hard, and how hard it is to watch your friends leave for college. But please remember that one examination does not decide who you are or what you can become. You were ill for almost a month before the exams; anyone would have struggled.

You are one of the most hard-working and kind people I know. You can repeat the examination as a private candidate next year, or join a technical training institute and learn a skill you enjoy. Many successful people failed once and became stronger because of it.

Please do not keep your feelings to yourself. Talk to your parents, go out for walks, and call me whenever you want. I will be home in December, and we can plan your next steps together.

I believe in you, and I always will.

With love,
Your friend,
Sonam', null, '[{"point": "Informal letter layout (address, date, salutation, closing)", "marks": 4}, {"point": "The friend''s situation stated clearly and sensitively", "marks": 4}, {"point": "Comfort and reassurance: empathy, perspective, belief in the friend, practical encouragement or advice", "marks": 8}, {"point": "Offer of support and warm close; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-informal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You are writing the BCSE 2012 examinations along with several of your friends. During the examination you see two of your close friends exchanging answer sheets. The invigilator does not notice this. After the exam is over your conscience does not let you rest in peace, and you decide to do something about the incident. Write a letter of complaint to the Chief Commissioner, RCSC, Thimphu, citing exactly what took place during the exam. In your letter, be sure to mention the time of the incident, the paper that was being examined, the invigilator involved and what you expect the Commissioner to do in response to your letter. (20 marks)', 'Candidate Registration No. 2012-1234
Motithang, Thimphu
16 October 2012

The Chief Commissioner
Royal Civil Service Commission
Thimphu

Subject: Report of malpractice during the BCSE 2012 examination

Dear Sir,

I am writing, with a heavy heart, to report an act of malpractice that I witnessed during the Bhutan Civil Service Examination 2012.

On 13 October 2012, during Paper II (English Language and Current Affairs) for the Dzongkha category in Hall 3 of the Thimphu examination centre, at about 10:30 a.m., I saw two candidates seated in the fourth row exchange their answer booklets for about ten minutes and then exchange them back. The invigilator on duty in that part of the hall, a lady teacher who was seated at the front desk reading, did not notice the incident.

These two candidates are my close friends, and it was not easy for me to write this letter. However, the BCSE is meant to select the best people for the civil service fairly, and I believe that keeping silent would be unfair to all the honest candidates.

I therefore request you to look into the matter, compare the answer booklets concerned, and take whatever action the rules require. I also suggest that invigilators be reminded to move around the hall. I am willing to give a written or oral statement if needed, and I request that my identity be kept confidential.

Yours faithfully,
(Signature)
Registration No. 2012-1234', null, '[{"point": "Formal letter layout with subject line and correct addressee", "marks": 4}, {"point": "Exact facts: date and time, centre/ hall, paper being examined, what was seen, the invigilator on duty (without naming the candidates if not required, or naming them factually)", "marks": 7}, {"point": "Reason for writing (fairness, integrity of the civil service, conscience) in a measured tone", "marks": 4}, {"point": "Clear request: investigation and appropriate action, better invigilation; willingness to give a statement; at least 150 words", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the story below, ''Ready for Anything!'' by Jean Lawler, and then answer ALL the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Justin was always prepared. His motto was "Never throw anything out, you never know when it might come in handy." His bedroom was so full of flat bicycle tires, bent tennis rackets, deflated basketballs, and games with missing pieces that you could barely get in the door. His parents pleaded with him to clean out his room.

"What use is a fish tank with a hole in the bottom?" his father asked. But Justin simply smiled and repeated his motto, "Never throw anything out, you never know when it might come in handy."

When Justin was away from home, he always carried his blue backpack. He liked to think of it as a smaller version of his bedroom - a place to store the many objects that he collected. It was so worn and stretched that it hardly resembled a backpack anymore. It was full of the kind of things that seemed unimportant, but when used with a little imagination, might come in handy.

Justin had earned a reputation for figuring things out and getting people out of otherwise hopeless situations. Many of his classmates and neighbors sought him out when they needed help with a problem. On the first day of school, his friend Kenny came looking for Justin.

"Do you think you have something in your bag that could help me remember my locker combination?" he asked. "I lost the scrap of paper it was written on. I have science class in two minutes and if I''m late on the first day it''ll make me look bad for the rest of the year." Kenny looked genuinely worried.

"Relax," Justin said, taking his backpack off and unzipping the top. "Remember how you borrowed my notebook in homeroom to write the combination down? Well, I know how we can recover what you wrote."

He took the notebook and a soft lead pencil out of his bag. The page that Kenny had written on had left faint indentations on another page in the notebook. Justin held the pencil on its side and rubbed it lightly over the indentations. Slowly but surely the numbers of the locker combination appeared in white, set off by the gray pencil rubbings.

"That''s amazing!" Kenny said. "I owe you one." And he dashed off to open his locker.

During science class, Mr. Tran was lecturing on the structure of the solar system using a model. He made a sudden gesture and the model fell apart. Planets and rings and connector rods went everywhere, rolling and clattering and disappearing under desks. The students scrambled around on the floor for ten minutes and were finally able to recover every piece except one - a connector rod that was lodged in a crack between two lab stations.

"If we had a magnet," said Mr. Tran, "we could easily coax it out that way. But I loaned all of the magnet kits to the elementary school yesterday."

Justin was already searching through his backpack. "I have some materials that will work just as well, I think," he told Mr. Tran. He pulled out a battery, an iron nail, and some electrical wire and tape, while Mr. Tran and the other students looked on in amazement.

"Why do you have all of that stuff?" Louise Baxter asked. Justin just smiled and repeated his motto. "Never throw anything out, you never know when it might come in handy."

By wrapping the wire around the nail and taping each end to a battery terminal, he was able to make a magnet strong enough to lift the rod out of the crack.

"Bravo!" said Mr. Tran.

"No problem," said Justin.

After school, Justin rode the bus to the mall where he worked at a music store. His boss, Gail, was taking inventory of all of the CDs and tapes in the classical music section. As he helped a customer at the register, Justin heard her exclaim, "Oh, no! I forgot my glasses! There''s no way I can read this list without them." Justin sighed, picked up his backpack, and walked over to Gail.

"I think I can help you out," he said, unzipping the bag. While Gail watched in surprise, he pulled out a jar of petroleum jelly, a washer, a glass slide, and a small bottle of water. He put the jelly on the bottom of the washer, placed it securely, jelly-side down, on the glass slide, and then put a drop of water in the center of the washer.

He put the contraption on top of the inventory list and said to his boss, "See what happens when you look through the water droplet." Gail looked and her eyes widened with delight.

"Wow!" she cried. "It enlarges the print that I''m looking at, just like a magnifying glass!" She patted Justin on the back. "I''m all set now," she said. "Thanks."

Justin smiled. "No problem," he said, returning to the register.

It was just another day in the life of the boy whose motto was "Never throw anything out, you never know when it might come in handy." 

Question A (5 x 1 = 5 marks)
Answer ALL questions by writing the correct option against each question number, for example 11 (c). Each question carries 1 mark.
1. Why is Justin''s room such a mess?
a) He forgets to clean.  b) He never throws anything away.  c) He has no time to clean.  d) He shares his room with his brother.
2. Read this sentence from the story: "Justin had earned a reputation for figuring things out and getting people out of otherwise hopeless situations." What does reputation mean?
a) One''s personality.  b) An award.  c) How one is seen by others.  d) The support of others.
3. In what way is Justin''s backpack a smaller version of his bedroom?
a) He stores many things in it.  b) He carries it everywhere.  c) He has had it for a long time.  d) He shares it with his friends.
4. Read this sentence from the story: "His parents pleaded with him to clean out his room." Which word is a synonym for pleaded?
a) Ignored.  b) Asked.  c) Pushed.  d) Begged.
5. How does Justin help his friends?
a) He gives them advice.  b) He loans them his backpack.  c) He listens to their problems.  d) He uses the objects in his backpack.', '1 (b)  2 (c)  3 (a)  4 (d)  5 (d)
1: his motto is "Never throw anything out", so the room is full of old things.
2: reputation = the opinion others hold of someone.
3: like his bedroom, the backpack is "a place to store the many objects that he collected".
4: pleaded = begged (more than just asked).
5: he solves every problem with things from his backpack (pencil, nail and battery, washer and water drop).', null, '[{"point": "1 (b)", "marks": 1}, {"point": "2 (c)", "marks": 1}, {"point": "3 (a)", "marks": 1}, {"point": "4 (d)", "marks": 1}, {"point": "5 (d)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2012b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
What kind of a person is Justin? How do you know this? Use details from the story to support your answer.', 'Justin is a resourceful, helpful and modest boy who is always prepared.
He is resourceful and inventive: he recovers Kenny''s locker combination by rubbing a pencil over the indentations in his notebook, makes an electromagnet from a nail, wire and a battery to lift the rod, and turns a washer, jelly and a drop of water into a magnifying glass for Gail.
He is helpful and kind: classmates and neighbours seek him out with their problems, and he helps them at once, even sighing and leaving the register to help his boss.
He is calm and modest: he tells the worried Kenny to "Relax", and when Mr. Tran says "Bravo!" he simply answers "No problem", without boasting. His motto, "Never throw anything out, you never know when it might come in handy", shows that he thinks ahead and is always ready.', null, '[{"point": "Two or three suitable qualities (resourceful/ inventive, helpful/ kind, calm and confident, modest, prepared)", "marks": 2}, {"point": "Each quality supported by a detail from the story (locker combination, electromagnet, magnifier; ''Relax''; ''No problem''; motto)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2012b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
Is the author''s purpose in writing this story to inform, to entertain, or both? Explain your answer.', 'The author''s purpose is both to entertain and to inform, although entertainment comes first.
The story entertains us with a likeable hero whose room is so full of junk that "you could barely get in the door", with a funny repeated motto, and with three small crises that Justin solves in surprising ways, each ending happily with "No problem".
At the same time, it informs. Readers learn three real, practical tricks: how rubbing a soft pencil over indentations reveals what was written on the page above, how wrapping wire around an iron nail and connecting it to a battery makes an electromagnet, and how a drop of water can act as a magnifying lens. It also teaches the value of reusing things and thinking creatively.', null, '[{"point": "Clear answer: both (entertain mainly, and inform)", "marks": 1}, {"point": "Entertain: a likeable, slightly funny hero, a messy room, repeated motto, three problems solved in surprising ways, happy ending", "marks": 2}, {"point": "Inform: real science and tricks the reader can learn (pencil rubbing of indentations, electromagnet, water-drop magnifier); a lesson about reusing things and creative thinking", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2012b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
How does the author achieve this purpose? Use details and examples from the story to support your answer.', 'The author builds the story from three short episodes in a single day - at school with Kenny, in Mr. Tran''s science class and at the music store with Gail. Each episode presents a problem that seems hopeless and then a clever solution, which keeps the reader curious about what Justin will pull out of his backpack next.
Lively dialogue and the characters'' reactions ("That''s amazing!", "Bravo!", "Wow!") make the scenes vivid and amusing, while the motto "Never throw anything out, you never know when it might come in handy" is repeated like a refrain and gives the story humour and unity. Funny details, such as the fish tank with a hole in the bottom, add to the fun.
To inform, the author describes each trick step by step - holding the pencil on its side, wrapping the wire around the nail and taping each end to a battery terminal, putting a drop of water in the centre of the washer - so readers understand how it works and could try it themselves.', null, '[{"point": "Structure: three short episodes in one day (school, science class, music store), each a problem and a clever solution", "marks": 2}, {"point": "Techniques: dialogue and reactions (''That''s amazing!'', ''Bravo!'', ''Wow!''), the repeated motto, humour and vivid description", "marks": 2}, {"point": "Clear step-by-step description of each trick so the reader learns how it works", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2012b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country is also known as the ''Country of Copper''?', null, 'Zambia''s economy is built on the Copperbelt; it is one of the world''s largest copper producers.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Egypt', false, 1), ('B', 'Zambia', true, 2), ('C', 'Kenya', false, 3), ('D', 'Botswana', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The new Anglo-Bhutanese Treaty (Treaty of Punakha) was signed on', null, 'The Treaty of Punakha, revising the 1865 Treaty of Sinchula, was signed at Punakha on 8 January 1910 during the reign of the First Druk Gyalpo.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-history'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 January 1912', false, 1), ('B', '15 January 1910', false, 2), ('C', '8 January 1910', true, 3), ('D', '5 January 1911', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With which author is the character Robinson Crusoe associated?', null, 'Robinson Crusoe (1719) was written by Daniel Defoe.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-literature'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cervantes', false, 1), ('B', 'Walter Scott', false, 2), ('C', 'Charles Dickens', false, 3), ('D', 'Daniel Defoe', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who topped the 2010 Forbes list of the ''World''s Most Powerful People''?', null, 'Forbes'' 2010 list was headed by Chinese President Hu Jintao, ahead of Barack Obama.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hu Jintao', true, 1), ('B', 'Bill Gates', false, 2), ('C', 'Manmohan Singh', false, 3), ('D', 'Barack Obama', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With which sport is the Ryder Cup associated?', null, 'The Ryder Cup is a men''s golf competition between teams from Europe and the United States.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-sports'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cricket', false, 1), ('B', 'Golf', true, 2), ('C', 'Tennis', false, 3), ('D', 'Horse racing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 2012 ICC World Twenty20 cricket tournament was held in', null, 'The 2012 ICC World Twenty20 was played in Sri Lanka (West Indies won).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-sports'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sri Lanka', true, 1), ('B', 'Nepal', false, 2), ('C', 'Maldives', false, 3), ('D', 'India', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy in translation, and correctness of spelling, grammar and punctuation) (25 marks)

སློབ་ཕྲུག་ཚུ་གི་ དཔེ་དེབ་ལྷག་ནིའི་གོམས་གཤིས།

༉ དེང་སང་ སློབ་ཕྲུག་ལེ་ཤ་ཅིག་གིས་ ཉིན་རེ་བཞིན་ ཆུ་ཚོད་ལེ་ཤ་ཅིག་ ཁ་པར་གུ་ བཏང་དོ་ཡོདཔ་ལས་ དཔེ་དེབ་ལྷག་ནིའི་ གོམས་གཤིས་དེ་ ཉམས་འགྱོ་དོ་ཡོདཔ་སྦེ་ སློབ་དཔོན་ཚུ་གིས་ སླབ་དོ་ཡོདཔ་ཨིན། དཔེ་དེབ་ལྷག་མི་ཚུ་གིས་ ཤེས་ཡོན་ཡར་རྒྱས་གཏང་ཚུགས་ནི་མ་ཚད་ ཚིག་མཛོད་དང་ ཡིག་འབྲི་ནིའི་ལྕོགས་གྲུབ་ཡང་ ལེགས་ཤོམ་བཟོ་ཚུགསཔ་ཨིན།

སློབ་གྲྭ་ལེ་ཤ་ཅིག་གིས་ སློབ་ཕྲུག་ཚུ་ལུ་ དཔེ་དེབ་ལྷག་ནི་ལུ་ སེམས་ཤུགས་བྱིན་ནིའི་དོན་ལུ་ ཉིན་བསྟར་ སྐར་མ་ ༢༠ གི་རིང་ ལྷག་ནིའི་དུས་ཚོད་ བཞག་སྟེ་ཡོདཔ་ཨིན། དེ་མ་ཚད་ དཔེ་མཛོད་ཚུ་ནང་ རྫོང་ཁ་དང་ ཨིང་ལིཤ་གི་ དཔེ་དེབ་གསརཔ་ཚུ་ ཁ་སྐོང་བཙུགས་ཏེ་ ལྷག་ནིའི་འགྲན་བསྡུར་ཡང་ འགོ་འདྲེན་འཐབ་དོ་ཡོདཔ་ཨིན།

ཨིན་རུང་ ལྷག་ནིའི་གོམས་གཤིས་འདི་ སློབ་གྲྭ་རྐྱངམ་གཅིག་གིས་ བཟོ་མི་ཚུགས། ཕ་མ་ཚུ་གིས་ ཁྱིམ་ནང་ ཨ་ལོ་ཚུ་དང་གཅིག་ཁར་ དཔེ་དེབ་ལྷག་སྟེ་ དཔེ་སྟོན་འབད་པ་ཅིན་ ཨ་ལོ་ཚུ་ ཆུང་ཀུ་ལས་ར་ ལྷག་ནི་ལུ་ དགའ་ཚོར་སྐྱེ་ནི་ཨིན།', 'Students'' reading habits

These days many students spend many hours on their phones every day, and teachers say that the habit of reading books is declining. Reading books not only increases one''s knowledge but also improves one''s vocabulary and writing skills.

To encourage students to read, many schools have set aside a reading time of 20 minutes every day. In addition, they have added new Dzongkha and English books to their libraries and are also organising reading competitions.

However, the school alone cannot build the reading habit. If parents read books together with their children at home and set an example, children will develop a love of reading from a young age.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions (students'' declining reading habit and how schools and parents can build it)", "marks": 10}, {"point": "Completeness: all details (many hours on phones every day; teachers say reading is declining; reading increases knowledge and improves vocabulary and writing; 20 minutes'' daily reading time; new Dzongkha and English books in libraries; reading competitions; school alone cannot build the habit; parents reading with children at home as an example; love of reading from a young age)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing.", "New passage written by Claude (the real 2012 passage could not be read with certainty: no text layer and a faulty font on the page): a fluent Dzongkha reader must check spelling, grammar and naturalness."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who wrote ''The Raven Crown: The Origins of Buddhist Monarchy in Bhutan'' (1994)?', null, 'The Raven Crown (Serindia, 1994) is a history of the Wangchuck dynasty by the Tibetologist Michael Aris.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-literature'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Michael Aris, The Raven Crown: The Origins of Buddhist Monarchy in Bhutan, Serindia Publications, 1994"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Michael Aris', true, 1), ('B', 'Kunzang Choden', false, 2), ('C', 'Karma Ura', false, 3), ('D', 'Françoise Pommaret', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year did the United Nations General Assembly adopt the UN Global Counter-Terrorism Strategy?', null, 'The UN Global Counter-Terrorism Strategy was adopted by consensus on 8 September 2006 (resolution 60/288) and is reviewed every two years.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-international-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UN Office of Counter-Terrorism, https://www.un.org/counterterrorism/un-global-counter-terrorism-strategy"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2015', false, 1), ('B', '2006', true, 2), ('C', '2011', false, 3), ('D', '2001', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the Constitution of the Kingdom of Bhutan, the Druk Gyalpo shall step down and hand over the Throne on reaching the age of', null, 'Article 2(6): upon reaching the age of sixty-five years, the Druk Gyalpo shall step down and hand over the Throne to the Crown Prince or Crown Princess.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Constitution of the Kingdom of Bhutan 2008, Art. 2(6), https://www.wipo.int/wipolex/en/text/490652"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '70', false, 1), ('B', '60', false, 2), ('C', '75', false, 3), ('D', '65', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of the Kingdom of Bhutan, the Speaker of the National Assembly is', null, 'Article 12: the National Assembly elects a Speaker and a Deputy Speaker from among its members (by secret ballot).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Constitution of the Kingdom of Bhutan 2008, Art. 12, https://www.wipo.int/wipolex/en/text/490652; National Assembly, https://nab.gov.bt/page/speaker"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'elected directly by the people', false, 1), ('B', 'the leader of the largest party', false, 2), ('C', 'elected by the members of the National Assembly from among themselves', true, 3), ('D', 'appointed by the Druk Gyalpo from outside Parliament', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V14';
commit;
