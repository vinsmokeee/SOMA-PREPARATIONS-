-- ME Paper II (Dzongkha category): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-history', 'Current affairs: Bhutan history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-institutions', 'Current affairs: Bhutan institutions' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-monarchy', 'Current affairs: Bhutan monarchy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-constitution', 'Current affairs: Constitution' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-constitution-and-elections', 'Current affairs: Constitution and elections' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-international-organisations', 'Current affairs: international organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-regional-organisations', 'Current affairs: regional organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-sports', 'Current affairs: sports' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world-geography', 'Current affairs: world geography' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-bhutanese-heritage', 'Essay: Bhutanese heritage' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-environment-and-development', 'Essay: environment and development' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-public-health-policy', 'Essay: public health policy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

The arrival of Zhabdrung Ngawang Namgyel in Bhutan in 1616 heralded an era of construction of Dzongs, occupying strategic locations, across the country. Dzongs are still being built in Bhutan today. Discuss the significance of the Dzong system in Bhutan and their contributions to the development of Bhutanese polity and cultural heritage. (25 marks)', 'Introduction: When Zhabdrung Ngawang Namgyel arrived in Bhutan from Ralung in 1616, the valleys were divided among many local chiefs and religious schools. To bring them together, he built a chain of dzongs, beginning with Simtokha Dzong in 1629 and Punakha Dzong in 1637-38. Nearly four hundred years later, dzongs remain the heart of Bhutanese public life.
Defence and unity: The dzongs were built on ridges, spurs and river junctions from where they could watch over valleys and trade routes. With thick walls and a central tower (utse), they served as fortresses against invasions from Tibet and against rival chiefs. Through them, the Zhabdrung brought the whole country under one authority.
Polity: The dzongs gave shape to the dual system of government, chhoesi nyiden, in which the religious authority and the civil administration shared one building. The monk body occupied one part of the dzong and the civil officials another. This tradition continues: the dzongkhag administration and the district monk body still work from the dzong, and the Tashichhodzong houses the Throne Room, government offices and the Central Monk Body.
Cultural heritage: Dzongs are masterpieces of Bhutanese architecture, built traditionally without written plans or nails. They hold priceless statues, paintings and scriptures, and their courtyards are the stage for tshechus and other festivals that bring communities together. The building of new dzongs and the careful restoration of old ones, such as Wangduephodrang Dzong after the 2012 fire, keep traditional skills such as carpentry and painting alive.
Conclusion: The dzong system is far more than a set of buildings. It unified Bhutan, shaped its unique form of government and remains a living symbol of our identity, faith and sovereignty.', null, '[{"point": "Introduction: the Zhabdrung''s arrival in 1616 and the building of dzongs (e.g. Simtokha 1629, Punakha 1637-38) to unify the country", "marks": 4}, {"point": "Defence and unity: strategic sites on ridges and river junctions, protection against invasions from Tibet and internal rivals, control of valleys and trade routes", "marks": 5}, {"point": "Polity: the dual system (chhoesi nyiden) - religious and civil authority under one roof; seats of dzongkhag administration and the monk body to this day", "marks": 6}, {"point": "Cultural heritage: architecture without nails or plans, art, festivals (tshechus), religious objects, national identity; new dzongs and restoration today", "marks": 6}, {"point": "Conclusion; organisation, style and accuracy", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-bhutanese-heritage'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

While on a holiday trip to New York in the United States, you lose your passport and money. Write a letter to the Ambassador of Bhutan to the United Nations in New York explaining your situation and seeking consular assistance to help you return to Bhutan. (20 marks)', 'Room 512, (name of hotel)
Manhattan
New York, NY
15 November 2011

His Excellency the Ambassador
Permanent Mission of the Kingdom of Bhutan to the United Nations
New York

Subject: Request for consular assistance after the loss of my passport and money

Your Excellency,

I am a Bhutanese citizen (CID No. 1xxxxxxxxxx) on a two-week holiday in New York. On 13 November 2011, while I was travelling on the subway to Central Park, my bag was stolen. It contained my passport (No. Bxxxxxx), my return air ticket printout and all my cash, about US$ 900. I reported the theft to the New York Police Department the same day, and a copy of the police report is enclosed.

I am due to fly back to Bhutan via Bangkok on 20 November 2011, but without a passport I cannot travel, and I have little money left for my hotel and food.

I therefore humbly request the Mission to:
1. issue me an emergency travel document so that I can return to Bhutan;
2. help me contact my family in Thimphu so that they can send money to me; and
3. advise me on changing my flight if the document cannot be ready by 20 November.

I enclose copies of my citizenship identity card and the police report. I can be reached at the address above or on +1 xxx xxx xxxx. I will be most grateful for your kind help.

Yours faithfully,
(Signature)
Tshering Dorji', null, '[{"point": "Formal letter layout: sender''s temporary address, date, correct addressee (Ambassador/ Permanent Representative, Permanent Mission of Bhutan to the UN, New York), subject, salutation, close", "marks": 4}, {"point": "Clear account: who you are, purpose of the trip, when and where the passport and money were lost, police report filed", "marks": 6}, {"point": "Specific requests: emergency travel document/ new passport, help with contacting family or money transfer, help to change the flight", "marks": 6}, {"point": "Polite tone, enclosures (police report, copy of passport/ CID), contact details; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

Your father is diagnosed with cancer which cannot be treated in any hospital in Bhutan. The condition of your father requires him to be referred to a specialized hospital in India immediately. Coming from a modest background, you are unable to finance his medical treatment. Write an appeal letter to His Majesty the King, seeking Kidu to finance your father''s medical treatment in India. (20 marks)', 'Sonam Choden
Village: Gangzur, Lhuentse
Mobile: 17xxxxxx
5 November 2011

His Majesty the Druk Gyalpo
Through: The Gyalpoi Zimpon
Office of the Gyalpoi Zimpon (Kidu Office)
Tashichhodzong, Thimphu

Subject: Humble appeal for Kidu for my father''s cancer treatment in India

Your Majesty,

I, Sonam Choden, daughter of Dorji Wangdi of Gangzur, Lhuentse, most humbly submit this appeal for Your Majesty''s kind consideration.

In October 2011, my father, aged 58, was diagnosed with cancer of the stomach at the Jigme Dorji Wangchuck National Referral Hospital. The doctors have advised that the treatment he needs is not available in Bhutan and that he must be referred to a specialised cancer hospital in India at the earliest. The referral letter and medical reports are enclosed.

Our family depends on a small farm. My mother is not well, and I am the eldest of four children; my younger siblings are still in school. Although the government supports referral treatment, we are unable to meet the other costs of my father''s treatment, medicines, travel and stay in India with an attendant, which may last several months.

I therefore humbly appeal to Your Majesty to kindly grant Kidu to help us meet these expenses so that my father can receive treatment without delay.

Our whole family will remain forever grateful and will pray for Your Majesty''s long life and good health.

Your Majesty''s humble subject,
(Signature)
Sonam Choden
Enclosures: referral letter, medical reports, copy of CID cards', null, '[{"point": "Respectful formal layout addressed to His Majesty the Druk Gyalpo (through the Gyalpoi Zimpon/ Office of Gyalpoi Zimpon, Kidu Office), with honorific language", "marks": 4}, {"point": "Facts: who you are, father''s diagnosis, hospital''s referral to India and urgency (supporting documents)", "marks": 6}, {"point": "The family''s financial situation explained honestly and the specific help sought (treatment, travel, stay, attendant costs)", "marks": 6}, {"point": "Humble, grateful close and enclosures; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'The following article is an editorial by Business Bhutan. Read the article carefully and answer ALL the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

The children''s television show, Blue''s Clues, is a global phenomenon. Since it premiered in the US in 1996, it has been acclaimed as the highest rated show for preschoolers on commercial television. It has received nine Emmy awards. One of its versions is telecast in over 60 countries and has become a pop culture in Korea. It has also been dubbed as "one of the most successful, critically acclaimed, and ground-breaking preschool television series of all time."

However, the show is a monotone. It follows the same format for every show with a human host involving Blue, the animated dog, asking a puzzle and leaving three clues for the audience to unravel and finally helps the viewers to come up with the answer. But how did it become so successful?

The answer is the painstaking research done to produce the show. The producers went through research done over 30 years on a similar children''s television show called Sesame Street. They planned how to exploit the intellectual and behavioral capacity of preschoolers while they were watching television. The producers consulted a 90-page curriculum guide to make sure that every episode contained an analytical induction of language, arts, colors, numbers and auditory skills.

Doing your home work always pays off.

Back home, something like Blue''s Clues could not have been possible. Not because of the lack of ideas, infrastructure or the expertise but because of the lack of will to invest in a research before the work. The importance of research has not been underscored in the Bhutanese psyche. It applies from individuals to institutions including the government.

Hardly any businessman does proper research before starting a new business. Today, most of the corporate decisions are taken based on their experience and understanding about the market rather than any formal research work. Most of the government''s decisions are also not based on detailed research work but on desk assessments.

The recent government''s decision to increase taxes was not based on any formal research. The finance ministry was asked to study the implications but apart from a desk assessment, no concrete research was done. In absence of a proper research to back up its decision, the government''s decision has been subjected to criticism both from the public and the media. The public does not want to hear the prime minister say the new taxes will promote gross national happiness, increase revenue or keep the people healthy. The public wants to know how it will impact him or her and how the revised taxes will also benefit him or her.

Similarly, hardly any comprehensive research is done before introducing a new vaccine, changing the school curricula, or while introducing a new policy or law.

Because of the lack of focus in research work, most of the consultancy services in Thimphu are engaged in doing research for foreign donor firms. The only nationalized research center in the country, the Center for Bhutan Studies, is more dedicated to record the vastly unwritten history and to develop measurement parameters of gross national happiness.

As the central apex body to validate, authenticate and disseminate national statistics, the National Statistical Bureau, develops and maintain a national data bank with not much focus on research work. Colleges, which conduct major research in other countries, are more focused on academic teaching and researches are hardly given any leverage. Most of the research on Bhutan has been done by foreign experts with the first ever comprehensive history book on Bhutan being written by a non-Bhutanese. Therefore, there is a no real institutionalized effort to propagate and develop research initiatives in the country.

Today, we are living in an information age. The success or the failure of any project depends on the information one has and also on how effectively one can use it to his advantage. This is an art that the Bhutanese need to learn and exploit. The complexity of research is that it requires time, effort and money and it is the main reason why many people avoid it. But there is no shortcut to success... apart from being informed.

Question A (5 x 1 = 5 marks)
Each question below is followed by four responses. Choose the correct option against each question, for example 11 (b). Each question carries 1 mark.
1. What has been dubbed "one of the most successful, critically acclaimed, and ground-breaking preschool television series of all time"?
a) Commercial television  b) Emmy Awards  c) Pop culture in Korea  d) Blue''s Clues
2. The television show is meant for which audience?
a) Researchers  b) Businessmen  c) Bhutanese  d) Children
3. The decision of the government to increase taxes was based on
a) research  b) criticism by the media  c) the decision of the Prime Minister  d) a desk assessment by the Ministry of Finance
4. Which of the following statements is false?
a) Bhutanese history has been written both by foreigners and Bhutanese.  b) The National Statistical Bureau develops and maintains a national data bank.  c) The success of the television show was due to extensive research done by the producers.  d) The Center for Bhutan Studies conducts research only on unwritten Bhutanese history and to develop measurement parameters of gross national happiness.
5. Today we live in an information age where we have so much information. What do we do with the information we have?
a) Avoid it  b) Make it an art  c) Take advantage of it  d) Research on it for a purpose', '1 (d)  2 (d)  3 (d)  4 (d)  5 (c)
1: the quotation in the first paragraph describes Blue''s Clues.
2: it is "the highest rated show for preschoolers" - young children.
3: "apart from a desk assessment, no concrete research was done" by the finance ministry.
4: (d) is false: the passage says the Centre is "more dedicated to" history and GNH measures, not that it works "only" on them; (a) is true - "most", not all, research on Bhutan was done by foreigners.
5: success depends on "how effectively one can use it to his advantage".', null, '[{"point": "1 (d)", "marks": 1}, {"point": "2 (d)", "marks": 1}, {"point": "3 (d)", "marks": 1}, {"point": "4 (d)", "marks": 1}, {"point": "5 (c)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2011b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
"Doing your home work always pays off." In the passage above, what does ''doing home work'' refer to? Explain why it is important.', 'In the passage, ''doing your home work'' means doing careful research and preparation before starting a piece of work or taking a decision. The producers of Blue''s Clues studied more than 30 years of research on Sesame Street and followed a 90-page curriculum guide, and that is why a simple show became a worldwide success.
It is important because decisions based on facts are more likely to succeed and to win people''s trust. The writer contrasts this with Bhutan, where businessmen start businesses without studying the market and the government raised taxes on the basis of a desk assessment only, so the decision was criticised and the public could not see how it would affect them. Research takes time, effort and money, but it saves greater losses later; as the writer says, there is no shortcut to success apart from being informed.', null, '[{"point": "''Doing home work'' = careful research and preparation before starting any work/ decision (the Blue''s Clues producers'' 30 years of Sesame Street research and 90-page curriculum guide)", "marks": 2}, {"point": "Why it matters: decisions based on facts succeed (Blue''s Clues) while unresearched ones fail or draw criticism (the tax rise); saves time and money later; shows people how a policy affects them", "marks": 2}, {"point": "Clear expression with an example from Bhutan (business, government, vaccines, curricula)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2011b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 x 1 = 5 marks)
Given below are five words selected from the above passage. For each word, choose a word from the box that has a similar meaning in the context of the passage, for example 11 (a).
1. Acclaimed  2. Animated  3. Psyche  4. Comprehensive  5. Leverage
Box: a) mind  b) lively  c) aid  d) praised  e) complete', '1 (d) praised - the show "has been acclaimed as the highest rated show".
2 (b) lively - Blue is an animated (cartoon, lively) dog.
3 (a) mind - "the Bhutanese psyche" = the Bhutanese mind/ way of thinking.
4 (e) complete - "comprehensive research" = complete, thorough research; "comprehensive history book".
5 (c) aid - researches "are hardly given any leverage" = given hardly any support or aid.', null, '[{"point": "1 Acclaimed - (d) praised", "marks": 1}, {"point": "2 Animated - (b) lively", "marks": 1}, {"point": "3 Psyche - (a) mind", "marks": 1}, {"point": "4 Comprehensive - (e) complete", "marks": 1}, {"point": "5 Leverage - (c) aid", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2011b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 x 1 = 5 marks)
Given below are five more words selected from the above passage. For each word, choose a word from the box that has a similar meaning in the context of the passage, for example 11 (a).
1. Exploit  2. Disseminate  3. Vastly  4. Apex  5. Complexity
Box: a) tip  b) intricacy  c) use  d) spread  e) mainly', '1 (c) use - "exploit the intellectual and behavioral capacity of preschoolers" = make use of it.
2 (d) spread - "disseminate national statistics" = spread them.
3 (e) mainly - "the vastly unwritten history" = history that is mainly (largely) unwritten.
4 (a) tip - "the central apex body" = the body at the tip (top).
5 (b) intricacy - "the complexity of research" = its intricacy.', null, '[{"point": "1 Exploit - (c) use", "marks": 1}, {"point": "2 Disseminate - (d) spread", "marks": 1}, {"point": "3 Vastly - (e) mainly", "marks": 1}, {"point": "4 Apex - (a) tip", "marks": 1}, {"point": "5 Complexity - (b) intricacy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2011b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy in translation, and correctness of spelling, grammar and punctuation) (25 marks)

རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་གཙོ་འཛིན་དང་འཐུས་མི་ཡོངས་ལུ།

དོན་འབྲས་དེ་ནི་རྒྱལ་གཞུང་གི་སྲིད་བྱུས་དང་འཁྲིལ་ཏེ་ཕྱི་ལས་ཐོབ་མིའི་གྲོགས་རམ་གྱི་རིགས་ཆ་མཉམ་སྔར་བཞིན་དུ་མི་སྡེ་དཔལ་འབྱོར་ཡར་རྒྱས་ཀྱི་གཞི་རྟེན་དང་གཞན་ཡང་གསོ་བ་ཤེས་རིག་སོ་ནམ་སྒོ་ནོར་ལ་སོགས་པ་མི་སེར་སྤྱིར་བཏང་ལུ་འཕྲལ་ཕུགས་གཉིས་ལུ་ཐད་ཀར་ཁེ་ཕན་རྒྱ་ཆེ་ཏོག་ཏོ་ཡོད་པའི་གོང་འཕེལ་ལས་རིམ་ཁོ་ནའི་དོན་ལུ་ཟད་གྲོན་བཏང་དགོས་པའི་ཁར་རྒྱུན་སྐྱོང་ཟད་གྲོན་ཚུ་ཡང་རྒྱལ་ཁབ་ནང་འཁོད་ཀྱིས་འོང་འབབ་ཀྱིས་བདའ་ཟུན་ཚུགསཔ་བཟོ་ནིའི་དམིགས་ཡུལ་འདི་ཁྱེད་ཆ་མཉམ་གྱིས་མ་ཤེསཔ་མེད་པའི་ཁར་ན་ཧིང་འཆར་གཞི་བདུན་པ་འགོ་མ་བཙུག་པའི་སྔ་གོང་ལས་སྲིད་བྱུས་འདི་གི་སྐོར་ལས་དྲན་བསྐུལ་གྱི་བཀའ་རྒྱ་ལོགས་སུ་གནང་སྟེ་ཡོདཔ་ཨིན། ཨིན་རུང་གོང་དོན་ལས་འགལ་ཏེ་ད་རེས་འཆར་གཞི་བདུན་པའི་ལོ་ངོ་དང་པའི་ཟླ་ངོ་༦གི་ནང་འཁོད་རང་མ་དངུལ་ཟད་ཆད་དངུལ་ཀྲམ་ས་ཡ་༢༤༠ཐོན་ཡོདཔ་མ་ཚད་རྒྱ་གར་གྱི་ཏི་རུ་ས་ཡ་༡༤༢༠དང་ཕྱི་དངུལ་ཡུ་ཨེས་ཌོ་ལར་གྱི་ཐོག་ལུ་༩༣༢༣༤བུ་ལོན་བཏབ་དགོཔ་གྱུར་འདུག་པ་ལས་བརྟེན་འདི་ལུ་མི་དབང་ཞབས་ཡང་ཐུགས་ཚ་གྱང་གདིང་ལས་རང་བཞེས་ཏེ་སྤྱི་ལོ་༡༩༩༣ཟླ་༡ཚེ་༢༦ལུ་འཆར་གཞི་ལྷན་ཁག་ནང་འབན་བློན་པོ་ཚུ་དང་གཞུང་གི་ཆེ་མཐོའི་འགོ་དཔོན་ཚུ་འཛོམས་སར་གོང་གསལ་སྲིད་བྱུས་ཀྱི་དམིགས་ཡུལ་གྲུབ་ཐབས་ལུ་གཞུང་གི་རྒྱུ་དངོས་དང་ཟད་དངུལ་ཆུད་ཟད་གཏང་ནི་ལུ་དམ་དམ་བཟོ་དགོ་པའི་ཁར་འབྲུག་རྒྱལ་ཡོངས་ཀྱི་མི་སེར་སྤྱིར་བཏང་ལུ་འཕྲལ་ཕུགས་གཉིས་ལུ་ཉེ་བར་མཁོ་བའི་ལས་རིམ་ཚུ་ལུ་བརྩོན་ཤུགས་སྐྱེད་དེ་འཛི་སྐྱོང་གི་ལམ་ལུགས་ཚུ་ཡང་བསྐྱར་ཞིབ་ཐོག་ལུ་ལེགས་བཅོས་བཟོ་ནི་དང་སྔར་བ་ལྷག་པའི་བེད་སྤྱོད་ཀྱི་སྐྱོང་བཞག་འཐབ་སྟེ་ད་རེས་ཡོད་པའི་གཞུང་གཡོགཔ་ཚུ་གི་ལཱ་གི་གྲུབ་འབྲས་ཡར་འཕེལ་གཏང་དགོ་པའི་བཀའ་རྒྱ་གནང་ཡི།

དེ་ཁར་ད་རེས་ལྷན་ཁག་དང་ལས་ཁུངས་ཚུ་གིས་ཟད་གྲོན་མར་ཕབ་རྐྱབ་ནིའི་ཐབས་ཤེས་ཚུ་བཏོན་པའི་སྐབས་ལུ་འཆར་གཞིའི་ལས་རིམ་གལ་ཅན་ཚུ་ཕར་ཕུད་རྐྱབ་ནི་དང་ག་ཐོབ་བཏོག་ནི་ལ་སོགས་པ་དང་ར་ཁུངས་མ་དཔྱད་པའི་མི་སྟོབས་མར་ཕབ་རྐྱབ་ནི་མིན་པར་གཞུང་གཡོགཔ་ཚུ་ལུ་ལྕོགས་གྲུབ་དང་བསྟུན་པའི་འགན་ཁུར་སྤྲོད་དེ་འཛི་སྐྱོང་འཐབ་ལུགས་དང་གྲུབ་འབྲས་ཀྱི་བལྟ་རྟོག་སྒྲིང་སྒྲིང་འཐབ་དགོ་པའི་བཀའ་རྒྱ་གནང་ཡོདཔ་ཨིན་རུང་ད་རེས་འབདཝ་ད་ལས་ཁུངས་ཚུ་ལས་གཞུང་གཡོགཔ་མི་གྲངས་༣༠༠དེ་ཅིག་ལྕོགས་གྲུབ་མེད་པའི་གྲངས་སུ་བཏོན་ཏེ་དགོངས་ཞུ་གཏང་ནིའི་ཐོ་བཀོད་ནུག། འདི་གི་ཐད་ལུ་གཞུང་གཡོགཔ་ཚུ་གིས་རང་སོའི་ལཱ་འགན་ལུ་དང་འདོད་སྐྱིད་དེ་ཅི་ལྕོགས་གང་ལྕོགས་ཀྱིས་ཕྱག་ཕྱིད་ལེགས་ཤོམ་འབད་ཞུ་མ་བཏུབ་མི་དང་ཡང་ན་རྩ་ལས་རང་ལྕོགས་གྲུབ་མེད་མི་ཨིན་ན་མ་གཏོགས་དེ་མིན་པའི་གཞན་ཧེ་མ་རང་སོའི་ལྕོགས་གྲུབ་ཀྱི་འོས་བབས་དང་འཁྲིལ་ཏེ་ལཱ་གཡོག་གི་འགན་ཁུར་མ་སྤྲོད་པར་བཞག་ཞིནམ་ལས་ཤུལ་ལུ་ལྕོགས་གྲུབ་མེད་པའི་གྲངས་སུ་བརྩིས་ཏེ་གཞུང་གཡོག་ནང་ལས་བཏོན་གཏང་ནི་འདི་མ་ཆོགཔ་ཨིན། གལ་སྲིད་རང་སོའི་ལྷན་ཁག་དང་ལས་ཁུངས་ཁག་ལུ་ལཱ་གཡོག་གི་དགོས་མཁོ་དང་མ་འཁྲིལ་བའི་མི་རེ་ཡོད་པ་ཅིན་དགོས་མཁོ་ཡོད་སའི་ལས་ཁུངས་ཚུ་ནང་གནས་སོར་གཏང་སྟེ་རང་སོའི་ལྕོགས་གྲུབ་དང་བསྟུན་པའི་ལཱ་འགན་བསྐོས་དགོ་པའི་བཀའ་ཐམས་ལུ།

ཞེས་ཆུ་མོ་གླང་ལོ་ཟླ་༣ཚེ་༡ལུ་བཀྲིས་ཆོས་རྫོང་ལས་གནང་བ་དགེ།', 'To the Chairman and Members of the Royal Civil Service Commission.

As you all know, in keeping with the Royal Government''s policy, the aim is that all kinds of assistance received from abroad should, as before, be spent only on development programmes that form the basis of socio-economic development and bring wide and direct benefits, both immediate and long-term, to the people in general, such as health, education, agriculture and animal husbandry; and that recurrent expenditure should be met from the country''s own internal revenue. Moreover, a separate reminder about this policy was issued last year, before the Seventh Five-Year Plan began.

However, contrary to this, within the first six months of the first year of the Seventh Plan the budget has already run a deficit of Nu 240 million, and loans of 1,420 million Indian rupees and US$ 93,234 have had to be taken. Being deeply concerned about this, His Majesty personally attended a meeting of ministers and senior government officials at the Planning Commission on 26 January 1993 and commanded that, to achieve the aims of the above policy, government property and funds must be strictly protected from waste; that efforts must be concentrated on programmes essential, both now and in the long term, to the people of Bhutan as a whole; that administrative systems must be reviewed and improved; and that, through better use and management, the performance of the present civil servants must be raised.

At that time His Majesty also commanded that, when ministries and agencies work out ways of reducing expenditure, they must not drop important plan programmes, cut allowances and the like, or reduce staff without proper study, but must give civil servants responsibilities that match their abilities and closely monitor administration and performance. Now, however, the agencies have listed about 300 civil servants as incompetent, to be retired.

In this regard, except for civil servants who are unwilling to serve diligently in their duties to the best of their ability, or who are genuinely incompetent, it is not permissible to dismiss others from the civil service by later counting them as incompetent when they were never given responsibilities that suited their abilities. If any ministry or department has people who do not fit its job requirements, they must be transferred to agencies where they are needed and be given duties that match their abilities.

Thus issued from Tashichhodzong on the first day of the third month of the Female Water Ox Year.', null, '[{"point": "Accuracy: the meaning of every sentence kept (a Royal Kasho to the RCSC on the policy for foreign aid and recurrent costs, the 1993 deficit and loans, His Majesty''s commands, and the order not to retire about 300 civil servants listed as incompetent)", "marks": 10}, {"point": "Completeness: all details (aid only for development programmes such as health, education, agriculture and livestock; recurrent costs from internal revenue; reminder before the 7th Plan; Nu 240 million deficit in the first 6 months; loans of IRs 1,420 million and US$ 93,234; meeting of 26 January 1993; no cuts to important programmes, allowances or staff without study; transfer people who do not fit; issued from Tashichhodzong, 3rd month, 1st day)", "marks": 6}, {"point": "Clarity, natural English and suitable formal/ honorific register", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing.", "Taken from the PDF text layer (cursive font) and checked against the page image where it looked damaged; spelling slips corrected (see the module docstring). Compare with the RCSC PDF. Kept as printed and to be checked: འབན་བློན་པོ (perhaps a slip), ''US dollars 93234'' (no unit word), and the date ཆུ་མོ་གླང་ལོ (the 3rd month of 1993 fell in the Female Water Bird year)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the largest archipelago in the world?', null, 'Indonesia, with more than 17,000 islands, is the world''s largest archipelagic country.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world-geography'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Indonesia', true, 1), ('B', 'The Maldives', false, 2), ('C', 'The Philippines', false, 3), ('D', 'Japan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Seventeenth SAARC Summit was held in 2011 in which of the following countries?', null, 'The 17th SAARC Summit was held at Addu City, Maldives, on 10-11 November 2011.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-regional-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Maldives', true, 1), ('B', 'Bangladesh', false, 2), ('C', 'India', false, 3), ('D', 'Nepal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mr. Dag Hammarskjold, the second Secretary-General of the United Nations, was a citizen of which country?', null, 'Dag Hammarskjold of Sweden was UN Secretary-General from 1953 until his death in 1961.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-international-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Finland', false, 1), ('B', 'Denmark', false, 2), ('C', 'Sweden', true, 3), ('D', 'Austria', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Treaty of Sinchula signed between Bhutan and British India?', null, 'The Treaty of Sinchula, which ended the Duar War, was signed on 11 November 1865.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-history'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1864', false, 1), ('B', '1866', false, 2), ('C', '1867', false, 3), ('D', '1865', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before it was renamed in January 2008, the Gross National Happiness Commission was known as the', null, 'By executive order of 24 January 2008 the Planning Commission was renamed the Gross National Happiness Commission (the GNHC was later dissolved in the civil service reform and its planning work moved to the Ministry of Finance).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-institutions'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'National Development Commission', false, 1), ('B', 'Planning Commission', true, 2), ('C', 'Development Commission', false, 3), ('D', 'Ministry of Planning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'His Majesty the Fourth Druk Gyalpo issued the Royal Kasho of stepping down from the Golden Throne on', null, 'The Royal Kasho handing over the Throne to the Crown Prince is dated 9 December 2006; it was made public on 14 December 2006.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-monarchy'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'December 6, 2005', false, 1), ('B', 'December 9, 2006', true, 2), ('C', 'November 9, 2005', false, 3), ('D', 'January 6, 2006', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many National Assembly constituencies (demkhongs) are there in Bhutan?', null, 'The National Assembly has 47 members, one from each demkhong (constituency). 20 is the number of dzongkhags (National Council constituencies) and 205 the number of gewogs.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution-and-elections'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '47', true, 1), ('B', '20', false, 2), ('C', '205', false, 3), ('D', '75', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The annual ''State of the Nation'' report to the Parliament of Bhutan is presented by', null, 'Under the Constitution (Art. 10) the Prime Minister presents the annual report on the State of the Nation to Parliament.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Speaker of the National Assembly', false, 1), ('B', 'the Finance Minister', false, 2), ('C', 'His Majesty the King', false, 3), ('D', 'the Prime Minister', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Bhutan needs roads to bring markets, schools and hospitals closer to remote villages, but some proposed roads would pass through national parks and the core habitat of tigers and other endangered animals. Present your argument for or against building motorable roads through protected areas. (25 marks)', 'Introduction: Roads have transformed Bhutan, bringing health centres, schools and markets within reach of villages that once were days'' walk away. Yet more than half of our country lies in protected areas, and some new roads would cut through the forests where tigers, red pandas and other endangered animals live. I believe roads should pass through protected areas only when there is no reasonable alternative, and then only under strict conditions.
Arguments for: For people in remote gewogs, a road can mean that a sick mother reaches hospital in hours instead of days, that farmers sell their produce before it rots, and that teachers and goods reach schools. A shorter road can save fuel and travel costs for thousands of people every year and may slow the movement of young people to towns. Development that leaves rural people behind is not fair.
Arguments against: A road through a national park breaks a large forest into smaller pieces. Animals such as tigers need wide ranges; roads disturb them, cause road kills and make it easier for poachers and illegal loggers to enter. Road cutting on steep slopes also causes landslides and erosion. The Constitution requires Bhutan to keep at least 60 percent of its land under forest for all time, and our reputation as a carbon-negative, conservation-minded country is a national asset.
A middle way: Before any road is approved, a full environmental impact assessment should compare other alignments. If a road must pass through a park, it should be narrow, have wildlife crossings and speed limits, avoid core breeding areas and be closely monitored by park staff, with heavy penalties for poaching.
Conclusion: Development and conservation need not be enemies. In the spirit of Gross National Happiness, Bhutan should build roads that serve people while protecting the forests that sustain us all.', null, '[{"point": "Introduction and a clear stand (for, against, or for with strict conditions)", "marks": 4}, {"point": "Arguments for: shorter travel, access to markets, health and schools, lower costs, connection of east and centre, rural-urban migration slowed", "marks": 6}, {"point": "Arguments against: habitat fragmentation, road kills, poaching and logging made easier, landslides and erosion, the Constitution''s 60% forest cover, Bhutan''s conservation image", "marks": 6}, {"point": "Middle way: environmental assessment, alternative alignments, wildlife corridors and underpasses, seasonal closures, monitoring", "marks": 5}, {"point": "Conclusion; organisation, style and accuracy", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-environment-and-development'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

In 2021, Parliament amended Bhutan''s Tobacco Control Act to allow the import and sale of tobacco products, which had long been banned. The government said the change would stop smuggling across the borders, which risked spreading COVID-19. Others argue that the ban should have been kept to protect people''s health. Present your views for or against lifting the ban on the sale of tobacco. (25 marks)', 'Introduction: In 2021 Parliament passed the Tobacco Control (Amendment) Act, which allows licensed shops to import and sell tobacco products, although manufacturing tobacco in Bhutan is still banned and smoking in public places is still restricted. I believe lifting the ban was a sensible decision, provided it is followed by strong controls.
Arguments for lifting the ban: The ban did not stop people from using tobacco. Instead, cigarettes and chewing tobacco were smuggled across the border and sold at high prices on the black market, and many ordinary people were jailed for carrying small amounts. During the pandemic, smugglers crossing the closed border became a real risk of bringing COVID-19 into the country. A legal market can be taxed, licensed and watched, so the government earns revenue and can control what is sold.
Arguments for keeping the ban: Tobacco causes cancer, heart disease and lung disease, and our free health care system pays the cost. Legal sale may make tobacco seem acceptable, especially to young people. Tobacco is also against our Buddhist values, and Bhutan was proud to be known as the first nation to ban the sale of tobacco.
Better control: Lifting the ban must not mean giving up the fight against tobacco. Taxes should be kept high, sales to minors forbidden and shops licensed and inspected. No-smoking areas should be enforced, and schools, health workers and religious leaders should continue campaigns, with services to help users quit.
Conclusion: A ban that people break every day does little good and much harm. Controlled, legal sale combined with strong health education is a more honest and effective way to reduce tobacco use in Bhutan.', null, '[{"point": "Introduction: the 2021 amendment (sale allowed; manufacture still banned; smoking in public places still restricted) and a clear stand", "marks": 4}, {"point": "Arguments for lifting: the ban did not stop use, smuggling and black-market prices, COVID-19 risk at the border, people punished harshly for small amounts, tax revenue and regulation possible", "marks": 6}, {"point": "Arguments for the ban: health harms (cancer, heart and lung disease), young people, costs to free health care, Buddhist values and Bhutan''s image as the first tobacco-free nation", "marks": 6}, {"point": "Better control: high taxes, licensing and age limits, no-smoking areas, awareness and help to quit", "marks": 5}, {"point": "Conclusion; organisation, style and accuracy", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-public-health-policy'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: BBS, NA decides lifting the ban on sale of tobacco products, https://www.bbs.bt/na-decides-lifting-the-ban-on-sale-of-tobacco-products; WHO FCTC implementation database, https://extranet.who.int/fctcapps/node/17856"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At 8,586 metres, which is the third highest mountain in the world?', null, 'Kangchenjunga (8,586 m), on the Nepal-Sikkim (India) border, is the third highest peak after Everest and K2. Makalu is the fifth.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world-geography'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Encyclopaedia Britannica, Kanchenjunga, https://www.britannica.com/place/Kanchenjunga"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jomolhari', false, 1), ('B', 'Makalu', false, 2), ('C', 'Kangchenjunga', true, 3), ('D', 'Nanga Parbat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan took part in the Olympic Games for the first time in 1984, sending only archers. Where were these Games held?', null, 'Bhutan made its Olympic debut at the 1984 Los Angeles Games with six archers, a year after the Bhutan Olympic Committee was formed (1983).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-sports'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Olympedia, Bhutan at the 1984 Summer Olympics, https://www.olympedia.org/countries/BHU/editions/21"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Barcelona', false, 1), ('B', 'Los Angeles', true, 2), ('C', 'Seoul', false, 3), ('D', 'Moscow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
commit;
