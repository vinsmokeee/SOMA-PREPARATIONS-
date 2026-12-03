-- ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

In many of the developed and highly literate nations, some parents prefer to home-school their children. While there are benefits to the child, many believe the disadvantages outweigh the advantages in this practice. Discuss.', 'Outline (1000-word essay):
Introduction - Home-schooling means parents educate their children at home instead of sending them to school. In some developed, highly literate countries it is growing, because parents are educated, have resources and want more control over their children''s learning.
Advantages - One-to-one attention and learning at the child''s own pace; a curriculum shaped to the child''s interests and needs; flexible timing; close family bonds; protection from bullying, drugs and negative peer pressure; values and beliefs taught by the family.
Disadvantages - Children miss daily interaction with peers, teamwork, competition and learning to live with diversity, which school provides; few parents have expertise in every subject or in teaching methods; one parent often has to give up a job, so it is costly in time and money; limited access to laboratories, libraries, sports and co-curricular activities; the child may see only the parents'' views; qualifications and admission to higher studies can be harder.
Judgement - For most children, especially in Bhutan where schooling also builds national identity, driglam namzha and social skills, the disadvantages outweigh the advantages; home-schooling may suit special cases (illness, special needs, remote locations) if supported by the state.
Conclusion - School offers a social and academic richness that a home can rarely match; parents serve children best by working closely with schools rather than replacing them.', null, '[{"point": "Introduction: what home-schooling is and why some parents choose it", "marks": 4}, {"point": "Advantages: individual attention and pace, flexible curriculum, close family bonds, safety from bullying and negative peer influence, values taught at home", "marks": 8}, {"point": "Disadvantages: limited social interaction and teamwork, parents may lack subject and teaching expertise, cost and time burden on parents, few facilities (labs, sports), narrower exposure, recognition of qualifications", "marks": 9}, {"point": "Balanced judgement (own stand) with reference to Bhutan''s context", "marks": 5}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

A large class-size, common in most Bhutanese schools, generally consists of students with varying levels of abilities. As a teacher in such a context, what strategies will you use to ensure every student''s learning needs are met as far as possible?', 'Outline (1000-word essay):
Introduction - Many Bhutanese classrooms hold 35-45 students whose abilities, backgrounds and learning styles differ widely; a single lecture pitched at the middle leaves the weak behind and the able bored.
Knowing the learners - Begin with diagnostic tests and observation; keep simple learner profiles; use continuous formative assessment (exit slips, questioning, quizzes) to see who needs what.
Differentiated instruction - Tiered tasks on the same topic at different levels; varied methods (visuals, hands-on activities, discussion) for different learning styles; flexible grouping by ability or mixed ability; peer tutoring and cooperative learning so able students help others and learn more themselves.
Classroom management - Clear routines and rules, purposeful seating, group leaders and roles, and time-saving procedures so more time goes to learning.
Extra support - Remedial classes for slow learners, enrichment and challenge for fast learners, use of ICT and library resources, and regular contact with parents.
Teacher attitude - Inclusive mindset, patience, encouragement and reflection on what works; collaborate with colleagues and the school''s SEN focal teacher.
Conclusion - A large class need not mean neglected learners; careful planning, differentiation and cooperation can meet most students'' needs.', null, '[{"point": "Introduction: large, mixed-ability classes in Bhutan and the challenge for the teacher", "marks": 4}, {"point": "Knowing learners: diagnostic and formative assessment, learner profiles", "marks": 5}, {"point": "Differentiated instruction: tiered tasks, varied materials and methods, flexible grouping, peer tutoring and cooperative learning", "marks": 9}, {"point": "Classroom management and support: routines, seating, remedial and enrichment sessions, use of ICT and resources, parental involvement", "marks": 7}, {"point": "Teacher attitude (inclusion, patience, reflection) and conclusion", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Climate change is possibly the greatest threat to mankind''s survival. The lack of cooperation among countries has compounded the problem further. In the face of this global challenge, what can Bhutan as a country, and the Bhutanese people as individual citizens, do to set an example for the rest of the world?', 'Outline (1000-word essay):
Introduction - Rising temperatures, melting glaciers, floods, droughts and extreme weather threaten food, water and lives everywhere; Bhutan, with glacial lakes that can burst (GLOFs) and a farming population, is highly vulnerable. Yet countries have struggled to agree and act together.
Bhutan as a country - The Constitution requires at least 60% of land under forest for all time; Bhutan has pledged to remain carbon neutral and is in fact carbon negative; it exports clean hydropower that replaces fossil-fuel electricity in the region; over half the country is in protected areas and biological corridors; GNH puts environmental conservation at the heart of policy. Bhutan can keep these commitments, promote electric vehicles and renewable energy (solar, wind), plan green cities and speak for small, vulnerable nations in international forums.
Bhutanese citizens - Reduce, reuse and recycle; avoid plastic and littering; save electricity and water; walk, share rides or use public and electric transport; plant and care for trees and protect forests from fire; practise sustainable, organic farming; buy local; and respect nature as our tradition teaches.
Education - Schools can teach climate literacy and run green-school activities; teachers model sustainable habits.
Conclusion - Bhutan is small, but by keeping its promises and living sustainably it shows the world that development and conservation can go together.', null, '[{"point": "Introduction: climate change as a threat (warming, glacial melt and GLOFs, extreme weather) and weak global cooperation", "marks": 4}, {"point": "Bhutan as a country: constitutional forest cover (at least 60%), carbon neutrality/ negativity pledge, clean hydropower, protected areas, GNH policies, voice in international forums", "marks": 9}, {"point": "Bhutanese as citizens: reduce waste and plastic, save energy and water, use public transport/ electric vehicles, plant trees, protect forests, sustainable farming, responsible consumption", "marks": 9}, {"point": "Education and leadership by example (schools, green schools, awareness) and conclusion", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the extract adapted from Emily Esfahani Smith''s "Social Connection Makes a Better Brain" and answer the questions that follow.

Lieberman''s new book Social: Why Our Brains Are Wired to Connect hits the shelves this month. It''s a book about relationships and why relationships are a central - though increasingly absent - part of a flourishing life. Lieberman draws on psychology and neuroscience research to confirm what Aristotle asserted long ago in his Politics: "Man is by nature a social animal ... Anyone who either cannot lead the common life or is so self-sufficient as not to need to, and therefore does not partake of society, is either a beast or a god."

Just as human beings have a basic need for food and shelter, we also have a basic need to belong to a group and form relationships. The desire to be in a loving relationship, to fit in at school, to join a fraternity or sorority, to avoid rejection and loss, to see your friends do well and be cared for, to share good news with your family, to cheer on your sports team, and to check in on Facebook - these things motivate an incredibly impressive array of our thoughts, actions, and feelings.

One of the most exciting findings to emerge from neuroscience in recent years underlines the brain''s inherently social nature. When neuroscientists monitor what''s going on in someone''s brain, they are typically interested in what happens in it when people are involved in an active task, like doing a math problem or reaching for a ball. But neuroscientists have looked more closely at what the brain does during non-active moments, when we''re chilling out and the brain is at rest. Every time we are not engaged in an active task - like when we take a break between two math problems - the brain falls into a neural configuration called the "default network." When you have down time, even if it''s just for a second, this brain system comes on automatically.

What''s remarkable about the default network, according to Lieberman''s research, is that it looks almost identical to another brain configuration - the one used for social thinking or "making sense of other people and ourselves," as he writes: "The default network directs us to think about other people''s minds - their thoughts, feelings, and goals." Whenever it has a free moment, the human brain has an automatic reflex to go social. Why would the brain, which forms only 2 percent of our body weight but consumes 20 percent of its energy, use its limited resources on social thinking, rather than conserving its energy by relaxing?

"Evolution has made a bet," Lieberman tells me, "that the best thing for our brain to do in any spare moment is to get ready for what comes next in social terms."

Evolution only makes bets if there are payoffs - and when it comes to being social, there are many benefits. Having strong social bonds is as good for you as quitting smoking. Connecting with other people, even in the most basic ways, also makes you happier - especially, when you know they need your help.

The psychologist Robert Seyfarth has extensively studied female baboons in the field and he finds that they respond to social loss, like the death of a loved one, by making new friends, often through grooming. In humans, too, social pain can be relieved through forming attachments. A baby''s distress cry, for example, calls the mother to reunite with the child and tend to its needs. In studies of rats and their pups, when mothers do not respond to the distress call, the pups often die within two days of birth.

Social connections are as important to our survival and flourishing as the need for food, safety, and shelter. But over the last fifty years, while society has been growing more and more prosperous and individualistic, our social connections have been dissolving. We volunteer less. We entertain guests at our homes less. We are getting married less. We are having fewer children. And we have fewer and fewer close friends with whom we''d share the intimate details of our lives. We are increasingly denying our social nature, and paying a price for it. Over the same period of time that social isolation has increased, our levels of happiness have gone down, while rates of suicide and depression have multiplied.

"To be kept in solitude is to be kept in pain," writes the socio-biologist E. O. Wilson, "and put on the road to madness. A person''s membership in his group - his tribe - is a large part of his identity."

Across the board, people are increasingly sacrificing their personal relationships for the pursuit of wealth. The American Freshman survey has been tracking the values of college students since the mid-1960s. The survey is a good barometer of social and cultural change and it shows how far we''ve come in prioritizing material values over social ones. In 1965, college freshmen said that "starting a family" and "helping others" were more important life goals than being "very well off financially." By the eighties, it was the reverse: "helping others" and "starting a family" were less important to college freshmen than making a lot of money. In 2012, freshmen prioritizing being "very well-off financially" peaked at 81 percent, the highest that number has been in the survey''s history.

"My gut says making more money will make me happier," Lieberman writes in the book, "but my gut is wrong ... The more individuals endorse materialism as a positive life value, the less happy they are with their lives." 

Question I (5 x 1 = 5 marks). Write the letter of the correct answer, e.g. 6 (A).
1. "The new book hits the shelves" means
(A) will be stored away (B) will be available for sale in the stores (C) will be stacked in the shelves (D) will be a best seller
2. (New question) In paragraph 2, "these things motivate an incredibly impressive array of our thoughts, actions, and feelings". Here ''array'' is closest in meaning to
(A) a wide range (B) fine clothing (C) a small number (D) a single idea
3. If a rule is applicable "across the board" it is
(A) to be followed by the board members only. (B) to be followed only in certain situations. (C) to be followed by every member of the institution. (D) to be followed on a case by case basis.
4. Lieberman is of the view that:
(A) Earning more money is a positive life value. (B) Making more money definitely makes people happier. (C) Being materialistic is a value that leads to a person''s happiness. (D) Attaching less importance to materialism will make people happier.
5. (New question) According to the passage, what does the brain do whenever it is not busy with an active task?
(A) It switches off to save energy. (B) It falls into the ''default network'', which directs us to think about other people. (C) It keeps working on the last math problem. (D) It uses only 2 percent of the body''s energy. (5 marks)', '1 (B)  2 (A)  3 (C)  4 (D)  5 (B)
3: ''across the board'' means applying to everyone or everything without exception. 4: ''The more individuals endorse materialism ... the less happy they are''. 5: the default network comes on automatically in down time and directs us to think about other people''s minds.', null, '[{"point": "1 (B)", "marks": 1}, {"point": "2 (A)", "marks": 1}, {"point": "3 (C)", "marks": 1}, {"point": "4 (D)", "marks": 1}, {"point": "5 (B)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2018-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1. According to Aristotle, what conditions would apply for a human to acquire the status of a "beast or a god"? Beyond normal social interaction, why is it necessary for people to have a reliable, loving relationship? (Two questions of 3 marks each in 2018, joined here.) (5 marks)', 'According to Aristotle, a human who either cannot live the common life with others or is so self-sufficient that he does not need it, and therefore takes no part in society, is either a beast or a god - in other words, no longer fully human. People need reliable, loving relationships because belonging is a basic human need, as important as food and shelter. Such relationships comfort us in loss and relieve social pain, make us happier and healthier (strong bonds are as good for us as quitting smoking), and, as the baby''s cry for its mother shows, they are even linked to survival.', null, '[{"point": "Aristotle: one who cannot lead the common life, or is so self-sufficient as not to need it, and so takes no part in society, is a beast or a god", "marks": 2.5}, {"point": "Loving relationships meet a basic need to belong, like food and shelter; they relieve social pain, bring happiness and health, and support survival (e.g. mother answering a baby''s cry)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2018-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2. Explain in your own words how the brain''s "default network" works. (4 marks in 2018, marked out of 5 here.) (5 marks)', 'Whenever we stop doing an active task - even for a second, such as a pause between two maths problems - the brain switches automatically into a pattern called the default network. This pattern is almost the same as the one the brain uses for social thinking, so in our free moments the brain turns to thinking about other people''s minds: what they think, feel and want, and how we relate to them. Lieberman explains that evolution has ''bet'' that the best use of spare moments is to prepare for what comes next socially, even though the brain uses a lot of energy to do it.', null, '[{"point": "Comes on automatically whenever we are not doing an active task, even for a second (rest, breaks)", "marks": 2}, {"point": "Almost identical to the brain system for social thinking: it makes us think about other people''s thoughts, feelings and goals", "marks": 2}, {"point": "Purpose: evolution''s ''bet'' - it prepares us for the next social situation, though the brain uses much energy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2018-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3. Consider the ways in which a person''s identity can be associated with his group "membership". (5 marks)', 'A person''s identity is shaped largely by the groups he belongs to - family, village or community, school, religion, profession, sports team and nation. These groups give him a sense of who he is and where he belongs, and they pass on values, language, customs and ways of behaving. Being accepted by the group gives self-worth and security; being cut off from it causes pain, which is why Wilson says solitude puts a person ''on the road to madness''. For example, a Bhutanese is identified by family and village, by speaking Dzongkha, wearing the gho or kira and following driglam namzha.', null, '[{"point": "Groups (family, tribe/ community, school, religion, nation, team) give a sense of who we are and where we belong", "marks": 2}, {"point": "They shape values, language, customs, behaviour and pride; being accepted gives self-worth, rejection gives pain (E. O. Wilson)", "marks": 2}, {"point": "Relevant example (e.g. a Bhutanese identity through gho/kira, Dzongkha, village and family)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2018-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4. What does the author mean when she comments that in recent decades, societies have become more individualistic? Explain in your own words citing an example. (5 marks)', 'She means that as societies became richer, people began to live more for themselves - their own careers, comfort and money - and less for family, friends and community, so social ties have weakened. She shows this through people volunteering less, inviting guests home less, marrying less, having fewer children and having fewer close friends. For example, in Thimphu today many neighbours in apartment blocks hardly know each other, whereas in a village people help one another in farm work, rituals and difficult times.', null, '[{"point": "Meaning: people focus on themselves, their own goals and wealth, rather than on family and community; social connections dissolve", "marks": 2}, {"point": "Signs from the passage: volunteer less, entertain guests less, marry less, fewer children, fewer close friends", "marks": 2}, {"point": "An example (passage or Bhutan)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2018-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 5. Which attitude among the young Americans today is seen as detrimental to personal and social relationships, according to the passage above? Do you think the same applies to the Bhutanese youth? (2 + 3 marks) (5 marks)', 'The passage says young Americans increasingly put material values first: in 2012, 81% of college freshmen ranked being ''very well-off financially'' as most important, above starting a family and helping others, and this sacrifices personal relationships. To some extent the same applies to Bhutanese youth. Many now chase well-paid jobs, migrate to cities or abroad (for example to Australia) and spend more time online than with family, so traditional ties weaken. However, family bonds, community festivals and Buddhist values of compassion are still strong in Bhutan, so the trend is not yet as deep as in America.', null, '[{"point": "The attitude: materialism - valuing being very well-off financially over starting a family and helping others (81% in 2012)", "marks": 2}, {"point": "Own opinion on Bhutanese youth with reasons", "marks": 2}, {"point": "An example", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2018-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 6. "The more individuals endorse materialism as a positive life value, the less happy they are with their lives." To what extent do you agree with this statement? Justify your position in not more than 100 words. (5 marks)', 'I largely agree. Money is needed for food, shelter and education, so it brings some happiness up to a point. But people who make wealth their main goal are never satisfied: there is always a bigger house or newer phone, and constant comparison breeds envy and stress. Chasing money also takes time from family and friends, the real sources of happiness, as the passage shows. Bhutan''s Gross National Happiness reflects this: well-being comes from balance, relationships and values, not possessions alone. (about 90 words)', null, '[{"point": "Clear position (agree, disagree or partly)", "marks": 1}, {"point": "Reasons with explanation (e.g. endless wanting, comparison, neglect of relationships; money meets basic needs)", "marks": 3}, {"point": "Example and within about 100 words", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2018-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "Everyone in that gewog was (affected, effected) by the flash floods."', null, '''Affect'' (verb) means to influence or harm; ''effect'' as a verb means to bring about.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'effective', false, 1), ('B', 'affected', true, 2), ('C', 'affecting', false, 3), ('D', 'effected', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The two brothers divided the property equally (among, between) themselves."', null, '''Between'' is used for two people or things; ''among'' for more than two.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'among', false, 1), ('B', 'amid', false, 2), ('C', 'between', true, 3), ('D', 'beside', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "Keep the papers in a secure place so that you will not (lose, loose) them."', null, '''Lose'' (verb) means to misplace; ''loose'' means not tight.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'loss', false, 1), ('B', 'lose', true, 2), ('C', 'loose', false, 3), ('D', 'lost', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The dog is trying to bite (it''s, its) own tail."', null, '''Its'' is the possessive; ''it''s'' means ''it is''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'its''', false, 1), ('B', 'it is', false, 2), ('C', 'its', true, 3), ('D', 'it''s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "She works at her shop (beside, besides) attending NFE classes."', null, '''Besides'' means in addition to; ''beside'' means next to.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'besides of', false, 1), ('B', 'aside', false, 2), ('C', 'besides', true, 3), ('D', 'beside', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: The defendant felt the sentence was too ______ for the minor ______.', null, '''Too rigorous (severe) for a minor infringement (breach of a rule)'' - the only pair where both words fit; an ''exploit'' is a daring deed, not an offence.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lenient ... indulgence', false, 1), ('B', 'harsh ... exploit', false, 2), ('C', 'frivolous ... offensive', false, 3), ('D', 'rigorous ... infringement', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: The ______ in the response to his query left him ______ of the company''s efficiency and sincerity.', null, 'An unclear (ambiguous) reply would make him doubtful (sceptical) of the company.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ambiguity ... sceptical', true, 1), ('B', 'clarity ... cynical', false, 2), ('C', 'hesitation ... intimidated', false, 3), ('D', 'promptness ... indecisive', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: After the intervention of the mediator, the two disputing parties were in a more ______ mood to sit down and resolve their differences.', null, '''Conciliatory'' means willing to make peace; ''more calm'' is also unidiomatic (calmer).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'revengeful', false, 1), ('B', 'conciliatory', true, 2), ('C', 'aggressive', false, 3), ('D', 'calm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: His casual clothes looked ______ in the formal atmosphere of the official meeting.', null, '''Incongruous'' means out of place.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'elegant', false, 1), ('B', 'uproarious', false, 2), ('C', 'sombre', false, 3), ('D', 'incongruous', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: Orthodox societies are usually ______ about their beliefs in tradition and culture.', null, '''Dogmatic'' means firmly and unquestioningly holding beliefs.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dogmatic', true, 1), ('B', 'cynical', false, 2), ('C', 'erroneous', false, 3), ('D', 'lackadaisical', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "Neither he nor his sister (has/ have) any idea about the surprise party."', null, 'With ''neither ... nor'' the verb agrees with the nearer subject, ''his sister'' (singular): ''has''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'are', false, 1), ('B', 'has', true, 2), ('C', 'have', false, 3), ('D', 'having', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "The policemen (has/ have) nabbed the suspect."', null, '''Policemen'' is plural: ''have nabbed''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have', true, 1), ('B', 'has', false, 2), ('C', 'is', false, 3), ('D', 'was', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "Pasang, who knows the villagers, (visit/ visits) them during weekends."', null, 'The subject is ''Pasang'' (singular); the clause ''who knows the villagers'' does not change it: ''visits''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'visiting', false, 1), ('B', 'have visited', false, 2), ('C', 'visit', false, 3), ('D', 'visits', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "They (lived/ have been living) in that house till last year."', null, '''Till last year'' marks a finished past period, so the simple past is needed: ''lived''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lived', true, 1), ('B', 'have lived', false, 2), ('C', 'are living', false, 3), ('D', 'have been living', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Given below is an extract from C. Northcote Parkinson''s Mrs Parkinson''s Law (about 470 words). Read it carefully and write a précis in not more than 150 words: in one paragraph, including the main points, with a short title. (20 marks)

Our self-expression takes two forms: the sort we are born with and the sort we have learnt. From childhood we have the urge to express our emotions. The baby''s wail may have no particular object, being merely the expression of a general annoyance. The child''s story of what happened at nursery school is released in a flood of incoherence, not to inform but merely to relieve the mind of its contents. The man''s oath when he drops the hammer has no purpose save to express his irritation. The woman''s chatter over the telephone has no effect merely of mitigating her present loneliness. The mind is often bursting with disappointment, with gossip, with envy or joy. Some outlet must be found and people will often talk to a dog rather than remain silent. The first and primitive aim of conversation is thus to express some emotion we can no longer contain.

From the age of about five some of us learn a different form of communication. We begin to speak with the object of conveying a message. We have some actual purpose in mind. Having defined this purpose, we have to make a great effort of imagination. Putting ourselves in the shoes of the person addressed, we have to decide what words are likely to gain the end in view. What does the other person already believe or know? How is he to be informed, impressed or influenced? Starting with the recipient of the message, we work back to the object in view. The form, detail, emphasis and tone of the communication is a reflection of our purpose, not of our current mood. All that we say is deliberate, measured and calm. Or is it? In practice we end with a mixture, most of our talk being purposeful but some of it still spontaneous. Opinions differ, moreover, on the question of which should prevail. Before uttering a sentence the early Quakers are said to have asked themselves, "Is it true? Is it kind? Is it necessary?" If at all dubious, they changed their minds and said nothing. This, within limits, is what we all do but some people rebel against the conventions, arguing that childlike spontaneity is preferable to an eternal hypocrisy. Why cannot we be honest and say whatever comes to our mind?

The answer is that we are not good enough. If all our thoughts were charitable, kindly, intelligent and pure, there would be no objection to our expressing them. There are people, no doubt, of saintly character and childlike innocence whose thoughts are always fit to share. But few of us answer to that description. Our unguarded remarks, if we uttered them, would be selfish, unsympathetic, irreverent, indecent or harsh. We have learnt, therefore, to suppress our first reactions, and substitute others which we know to be acceptable.', 'Title: Why We Guard Our Tongues
We express ourselves in two ways, one natural and one learnt. From infancy we feel the urge to release emotion: a baby''s cry, a child''s jumbled story, an angry oath or idle chatter has no aim except to relieve feelings we cannot hold in, and people will even talk to a dog rather than stay silent. From about the age of five we also learn purposeful speech: we imagine the listener''s knowledge and beliefs and choose words, tone and emphasis to inform or influence him. In practice our talk mixes purpose with spontaneity. Some, like the early Quakers, speak only what is true, kind and necessary; others prefer honest spontaneity to hypocrisy. Yet few of us are pure enough for that, since our unguarded thoughts are often selfish or harsh, so we have learnt to suppress first reactions and offer acceptable ones instead. (about 143 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Two forms of self-expression: inborn emotional outlet (baby''s wail, oath, chatter) - first aim of talk is to release emotion", "marks": 4}, {"point": "Learnt purposeful communication from about five: imagine the listener, choose words for the purpose; in practice a mixture of purposeful and spontaneous", "marks": 5}, {"point": "Debate (Quakers'' tests: true, kind, necessary vs. honest spontaneity) and the answer: we are not good enough, so we suppress first reactions for acceptable ones", "marks": 5}, {"point": "One paragraph, own words, within 150 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "The number of students in our class (has/ have) increased this year."', null, '''The number of'' + plural noun takes a singular verb, because the subject is ''the number'': ''has increased''. (''A number of students have ...'' would be plural.)', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have', false, 1), ('B', 'were', false, 2), ('C', 'has', true, 3), ('D', 'are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
