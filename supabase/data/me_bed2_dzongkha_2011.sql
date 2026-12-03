-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

Dzongkha as a subject is considered by many students as difficult. Do you agree with this view? Give reasons as to why you agree or disagree with this statement.', 'Outline (800-word essay):
Introduction - Dzongkha is our national language and a symbol of our identity, yet many students say it is their most difficult subject. I partly agree: it is difficult for many students, but the reasons lie mostly in how it is used and taught, not in the language itself.
Why students find it difficult - Written Dzongkha follows classical Chhoeked spelling and grammar, with prefixes, superscribed and subjoined letters and silent letters that are not pronounced, so spelling is hard. Formal written Dzongkha differs from everyday speech. Many children speak Sharchopkha, Lhotshamkha or other languages at home. English is the medium for most subjects, for the internet, films and most jobs, so students use Dzongkha little outside the Dzongkha class. Some lessons depend on memorisation, and there are fewer interesting books, comics and digital materials than in English.
Why it need not be difficult - It is our own language, spoken around us; many students who read widely and practise do very well. The Dzongkha Development Commission has standardised spelling and produced dictionaries, fonts and digital tools. Where teachers use stories, songs, drama and games, students enjoy the subject.
Suggestions - Use interesting, activity-based methods; provide more attractive reading materials, children''s books and digital apps; encourage Dzongkha at home, in offices and on media; reward good performance; train and support Dzongkha teachers.
Conclusion - Dzongkha seems difficult mainly because it is not used enough. If home, school and society use and value it, students will find it as natural as any other subject.', null, '[{"point": "Introduction: Dzongkha as national language and subject; clear stand (agree, disagree or partly)", "marks": 4}, {"point": "Reasons students find it difficult: classical grammar and spelling (silent letters, prefixes, subjoined letters), gap between spoken and written forms, little use outside class, English dominant in media/ other subjects/ jobs, home languages other than Dzongkha, teaching methods, few interesting materials", "marks": 10}, {"point": "Reasons it need not be difficult/ counter-view: it is our own language, many students do well, the Dzongkha Development Commission''s simplification and resources, digital tools, good teaching makes it easy", "marks": 7}, {"point": "Suggestions: interesting methods, reading materials, using Dzongkha at home and in public, media, motivation and rewards, teacher training", "marks": 6}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

It is often said that the quality of education in Bhutan has deteriorated. Please give your views for or against the above statement.', 'Outline (800-word essay):
Introduction - Quality of education means how well students learn - knowledge, skills and values - not only how many attend school. Many people say Bhutan''s education quality has fallen. In my view it has not simply deteriorated; it has been stretched by rapid growth, and real weaknesses must be addressed.
Arguments that quality has fallen - Enrolment grew very fast while teachers, classrooms and materials did not keep pace, giving large classes. Employers and the public complain that many graduates write and speak English and Dzongkha poorly, have weak mathematics and lack practical, job-ready skills. Much teaching still relies on rote learning for examinations. Youth unemployment, indiscipline and substance abuse are seen as signs that education is failing to build skills and values.
Arguments against - Compared with the past, far more children, including girls and rural children, now complete school; in earlier times good education reached only a few. Teachers are better qualified, curricula have been reformed, ICT and child-centred methods are spreading, and Educating for GNH brings values into schools. Many Bhutanese graduates succeed in higher studies and jobs at home and abroad.
Suggestions - Recruit and support enough well-trained teachers; reduce class sizes; strengthen reading and numeracy in early grades; move from rote learning to thinking and problem-solving; link education to skills and jobs; involve parents; monitor learning outcomes regularly.
Conclusion - Education today reaches more children than ever; the task is to make sure every child also learns well.', null, '[{"point": "Introduction: meaning of ''quality of education'' (learning outcomes, skills, values) and a clear stand", "marks": 4}, {"point": "Arguments for: rapid expansion with limited resources, large classes, weak reading/ English/ maths skills, rote learning, graduate unemployment and lack of job-ready skills, discipline and value concerns", "marks": 9}, {"point": "Arguments against: more children in school, better-qualified teachers, curriculum reforms, ICT, child-friendly and GNH-inspired education, successful graduates; past education served only a few", "marks": 9}, {"point": "Suggestions to improve quality", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow. Do not copy whole paragraphs from the passage in your answers.

Using Computers in Schools

Education systems around the world face formidable challenges that are taxing conventional strategies. Fresh approaches are needed to address pertinent problems of the past and provide students with an education appropriate to the needs of a modern, information-based global economy. Now after more than two decades of unfulfilled promises to revolutionize education, computer and communication technologies are finally able to offer opportunities to significantly improve teaching and learning.

Education and learning are among the most important of all human activities and always have been the principal means of creating productive and sustainable societies. With globalization and the increasingly dominant role that information and knowledge play in all economies, providing quality education is becoming ever more important. At the very same time, the emergence of information and knowledge as core assets for development and economic growth is widening the gap between the rich and the poor. The gap is growing between those who have access to and can manage modern information and knowledge systems and those who lack the access and ability to actively participate in the information age. As shown in various gender and ICT use studies, this gap is particularly pronounced for women of developing countries, and strategies must be created to address the gender as well as the digital divide (Hafkin and Taggart, 2001).

Quality education is fundamental to successfully addressing development problems and bridging the information gap. Recognizing the fundamental link between education and development is easy. Creating systems that provide quality education for all, even when demand outstrips human and capital resources, is an extremely difficult challenge. Yet there is an urgent need to provide education that goes beyond teaching basic literacy and numeracy skills. Education must help to build higher-order cognitive abilities, strengthen process of inquiry, enable collaborative problem solving and prepare people to compete in global markets and become productive members of democracies. No single solution exists to address these immense challenges. New approaches and strategies for change are needed, and computers, mediated communications, and related educational technologies are an important part of these strategies.

The paper presents an overview of four inter-related models-of-use that show how computers and related technologies can be used to help developing countries improve educational quality, increase access to educational resources, and enhance equity. After reviewing critical challenges facing developing countries'' education systems today, the paper describes how computers can be used to improve education. This discussion emphasizes the real and potential impact that computers can have in supporting student-focused education, which encourages and enables learners'' discovery and knowledge creation rather than conventional teacher-centered delivery of facts. Next, the paper presents strategies for planning, implementing and monitoring, and evaluating projects that seek to integrate computers into schools and education systems. The paper concludes by considering future developments and trends in using computers in schools.

When used effectively and integrated into schools, computers can improve teaching and learning, strengthen teacher professional development, support broad educational reform, enhance school-community partnerships, and improve school management. This paper helps to explain the potential uses of computers in schools and help professionals decide if such projects would help achieve strategic educational objectives and address critical learning needs.

Improving Educational Access, Equity and Quality

Over the last three decades, much international donor funding for education focused on the critical issues of strengthening basic education with an emphasis on increasing educational access and equity. These investments contributed to significant increases in school enrollments for both girls and boys in most countries, especially at the primary level. However growth in enrollments among both boys and girls generally has not been matched by improvements in the quality of education provided most students. In many cases educational quality actually has eroded as the numbers of students increased without corresponding increases in supporting educational resources.

Labour markets and our global society increasingly demand more from school graduates than just basic skills. Education in the 21st century must continue to do what it has been doing to educate students and much more.

Investment to increase educational opportunities will pay meaningful dividends only if students learn useful, real world skills, gain appropriate knowledge, develop higher cognitive abilities, and are able to work collaboratively across cultures and languages.

Unfortunately, many students leave school with grossly inadequate literacy and numeracy skills, and higher level thinking skills are often not taught at all (World Bank 1999).

For many nations, meeting educational needs is complicated by limited financial, material, and human resources, the accelerating demand for education at all levels, and persistent poverty and equity concerns. These problems result in a massive challenge for education. As Wadi Haddad (1998) states, "Business as usual will not meet the challenge. Linear projections will not do. It is time for a radical rethinking of education."

Rethinking Education and Technology''s Role

For many nations, the basic ways of organizing and practicing education have changed very little over the last century or so. Continued efforts are needed to modernize content, increase school resources, enhance teacher training, and improve access and equity. As a result of globalization, however, a new paradigm is evolving in the educational arena and changing how teaching is delivered and learning processed. To begin, learning is no longer confined to the physical school building or the classroom but can take place anytime and anywhere, such as in a computer lab and via the radio, television, or internet.

Additionally, the role of the teacher as sole provider of knowledge is also evolving to that of a facilitator and tutor. Lastly, learning materials are greatly expanding, the textbooks and some audiovisual aids are being supplemented by a plethora of multimedia materials in print, audio, video, and digital form. Through the power of networking, boundaries for learning are disappearing as both teachers and students are able to communicate, plan lessons, execute projects, share work, and forge new friendships and understanding across school districts, states and countries. Computers and multimedia technologies in schools now offer potential learning opportunities and solutions that were not readily available before.

Critical Educational Issues

No single change or reform can possibly address all educational challenges, but information and communication technology can address a broad range of changes and improvements. Some areas in which the appropriate use of computers in education might make an important difference are:
- Learner-centered education: Teachers must take on new roles as facilitators who empower students to question, experiment, collaborate, inquire, and construct knowledge and understanding.
- Higher order cognitive skills: New curricula, teaching practices, and pedagogies are needed that enable students to develop and refine critical thinking skills.
- Enabling reflective learning and creative expression: Educators need to create learning environments that enable students to acquire and use information that helps them to understand their world and experiences and, eventually, generate new information and knowledge.
- Life-long learning: Learning has to take place before, during and after formal education, beyond the classroom, and through a variety of means.
- Active inquiry, research, and analysis: Students must learn to formulate critical questions, identify, acquire, and organize information from different sources, and analyze and make judgements about collected information.
- Collaborative, project based learning: Students must be able to work cooperatively in groups, on projects that cross disciplines, constructing knowledge using a variety of both electronic and print research and reference materials, just as problems are solved in the real world and work situations.
- Technological literacy: Digital technologies have penetrated most work environments, so the lack of technical literacy and skills is a serious handicap in modern economies.
- Educational/real world relevance: Education must provide information, skills, and experiences that are relevant to the world in which students will live and work.
- Individualized instruction: Differences in individual knowledge, learning abilities, and styles are not usually accommodated in traditional classrooms. As a result, students often demonstrate lower retention rates, poor performance, a dependence on rote learning, and a lack of enthusiasm. Current learning models show that individualized, project based instruction can reverse these negative effects and contribute to greater student and teacher satisfaction.

Can computers in school improve learning?

Soon after the first personal computers appeared more than two decades ago, grand claims were made about how they, and related educational technologies, would accelerate learning, bring education to those without them, improve teaching conditions, enhance school and classroom management, encourage needed changes in pedagogy, and enrich and individualize learning. In short, computers would revolutionize education. After many promising experiments, numerous failures and near failures, and a few successes, it is clear that the promised revolution has not occurred.

(Eric Rusten, Senior Program Officer for the learning technologies (LTNet) project in Brazil.)

Question i. What do you think is the "digital divide" that the author is talking about in the passage? What are some of the reasons which contribute to this "divide"? (re-marked from 3 to 5 marks) (5 marks)', 'The digital divide is the gap between people who have access to modern information and communication technology and the skills to use it, and people who do not, and so cannot take part in the information age. It is caused by poverty - the rich can afford computers and the internet while the poor cannot; by lack of infrastructure such as electricity and internet in developing countries and remote areas; by lack of education and the skills needed to find and manage information; and by gender inequality, since women in developing countries have even less access.', null, '[{"point": "Digital divide = the gap between those who have access to and can use modern information and communication technology/ knowledge systems and those who cannot", "marks": 2}, {"point": "Reasons: poverty/ rich-poor gap; lack of access (infrastructure, devices, internet) especially in developing countries and rural areas", "marks": 1.5}, {"point": "Lack of skills/ education to manage information; gender inequality (women in developing countries)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2011-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question ii (joined with Question 2 i). What, according to the writer, must the education system do to provide education that goes beyond teaching basic literacy and numeracy skills? What should education in the 21st century continue to do? (3 + 5 marks printed, now 5 marks) (5 marks)', 'The writer says education must go beyond basic literacy and numeracy: it must build higher-order thinking abilities, strengthen the process of inquiry, enable students to solve problems together and prepare them to compete in global markets and to be productive citizens of democracies. Education in the 21st century must continue doing what it has always done - teaching basic knowledge and skills - and much more: students must learn useful real-world skills, gain appropriate knowledge, develop higher thinking abilities and learn to work together across cultures and languages.', null, '[{"point": "Build higher-order cognitive (thinking) abilities and strengthen the process of inquiry", "marks": 1.5}, {"point": "Enable collaborative problem solving; prepare people to compete in global markets and be productive members of democracies", "marks": 1.5}, {"point": "21st-century education must continue what it has been doing (basic education) and much more: real-world skills, appropriate knowledge, higher cognitive abilities, working together across cultures and languages", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2011-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question iii. When used effectively and integrated into schools, how can computers help improve teaching and learning in schools? (re-marked from 3 to 5 marks) (5 marks)', 'When used well and integrated into schools, computers support student-centred learning in which learners discover and create knowledge instead of only receiving facts from the teacher; they give access to a wide range of information and multimedia materials. They also strengthen teachers'' professional development, support broad educational reform, build partnerships between the school and the community and improve school management, for example in keeping records and planning.', null, '[{"point": "Improve teaching and learning: student-focused learning, discovery and knowledge creation instead of teacher-centred delivery of facts", "marks": 2}, {"point": "Strengthen teachers'' professional development; support educational reform", "marks": 1.5}, {"point": "Enhance school-community partnerships and improve school management", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2011-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question iv. The passage talks about the need to modernize content, increase school resources and enhance teacher training. What are some ways in which we can do the same in the context of Bhutan? (re-marked from 3 to 5 marks) (5 marks)', 'In Bhutan, content can be modernised by regularly reviewing the curriculum to include ICT, critical thinking, problem solving and vocational and life skills, while keeping our values, culture and Dzongkha. Resources can be increased by providing computers, internet, libraries and laboratories to all schools, including remote ones, by developing local and digital teaching materials, and by working with donors, communities and the private sector. Teacher training can be strengthened through regular in-service courses, ICT training, workshops, mentoring by experienced teachers and opportunities for further study.', null, '[{"point": "Modernize content: revise curricula to include ICT, thinking skills, vocational and real-life skills while keeping Bhutanese values", "marks": 2}, {"point": "Resources: computers and internet in schools including remote ones, libraries, laboratories, local and digital materials; partnerships with donors/ communities", "marks": 1.5}, {"point": "Teacher training: in-service courses, ICT training, workshops, mentoring, further studies", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2011-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3 (joined with Question v). List at least seven areas in which it is appropriate to use computers in education and explain briefly how computers could help address these challenges. Which three do you consider the most important, in your view? (7 + 3 marks printed, now 5 marks) (5 marks)', 'Areas: (1) learner-centred education, (2) higher-order cognitive skills, (3) reflective learning and creative expression, (4) life-long learning, (5) active inquiry, research and analysis, (6) collaborative, project-based learning, (7) technological literacy, (8) real-world relevance, (9) individualized instruction.
Computers help by giving students access to huge amounts of information, tools to research, analyse and create, ways to work together on projects online, learning at any time and place, and programmes that let each student learn at his or her own pace.
Most important (one acceptable choice): technological literacy, because the lack of digital skills is a serious handicap in modern jobs; higher-order thinking skills, because students must analyse and judge information; and individualized instruction, because it reaches students of different abilities in large classes.', null, '[{"point": "Seven areas from the passage: learner-centred education, higher-order cognitive skills, reflective learning and creative expression, life-long learning, active inquiry/ research/ analysis, collaborative project-based learning, technological literacy, real-world relevance, individualized instruction", "marks": 3}, {"point": "How computers help (e.g. access to information, research tools, collaboration online, self-paced learning)", "marks": 1}, {"point": "Three chosen as most important, with a reason", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2011-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question vi. As a result of globalization, what are the changes taking place in the field of education? (re-marked from 3 to 5 marks) (5 marks)', 'Because of globalization a new paradigm is developing. Learning is no longer confined to the school building or classroom but can happen anytime and anywhere - in a computer lab or through radio, television and the internet. The teacher is changing from the only source of knowledge into a facilitator and tutor. Learning materials are expanding beyond textbooks into multimedia in print, audio, video and digital form, and through networking teachers and students communicate, plan, do projects and make friends across districts and countries.', null, '[{"point": "Learning is no longer confined to the school building or classroom: anytime, anywhere (computer lab, radio, TV, internet)", "marks": 2}, {"point": "The teacher''s role changes from sole provider of knowledge to facilitator and tutor", "marks": 1.5}, {"point": "Learning materials expand beyond textbooks to multimedia; networking removes boundaries - teachers and students communicate and collaborate across districts and countries", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2011-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2 ii. What are the challenges facing many nations in meeting the required educational needs? (5 marks)', 'Many nations find it hard to meet educational needs because their financial, material and human resources are limited, while demand for education is growing rapidly at every level. Persistent poverty and problems of equity - unequal access for the poor, girls and rural people - make the challenge even greater, so, as Wadi Haddad says, ''business as usual'' will not do.', null, '[{"point": "Limited financial, material and human resources", "marks": 2}, {"point": "Accelerating demand for education at all levels", "marks": 1.5}, {"point": "Persistent poverty and equity concerns", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2011-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: My friend is good ______ playing volleyball.', null, 'We are ''good at'' an activity.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'with', false, 1), ('B', 'on', false, 2), ('C', 'for', false, 3), ('D', 'at', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: She complains ______ bullying.', null, 'We ''complain about'' something we are unhappy with.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at', false, 1), ('B', 'about', true, 2), ('C', 'for', false, 3), ('D', 'on', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: They are afraid ______ losing the match.', null, '''Afraid of'' + noun or -ing form.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at', false, 1), ('B', 'from', false, 2), ('C', 'of', true, 3), ('D', 'for', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: She doesn''t feel ______ working on the computer.', null, '''Feel like'' + -ing = want to do something.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'like', true, 1), ('B', 'for', false, 2), ('C', 'of', false, 3), ('D', 'as', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: We are looking forward ______ going out at the weekend.', null, '''Look forward to'' + -ing (''to'' is a preposition here).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'to', true, 1), ('B', 'at', false, 2), ('C', 'on', false, 3), ('D', 'for', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: Sonam dreams ______ living on a small island.', null, '''Dream of'' + -ing = imagine or wish for something.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on', false, 1), ('B', 'at', false, 2), ('C', 'for', false, 3), ('D', 'of', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: Pema apologized ______ being late.', null, 'We ''apologize for'' something we did.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on', false, 1), ('B', 'for', true, 2), ('C', 'at', false, 3), ('D', 'of', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: The girls insisted ______ going out with Tenzin.', null, '''Insist on'' + -ing.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on', true, 1), ('B', 'at', false, 2), ('C', 'in', false, 3), ('D', 'for', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: Tandin thinks ______ climbing trees this afternoon.', null, '''Think of'' + -ing = consider doing something.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on', false, 1), ('B', 'at', false, 2), ('C', 'to', false, 3), ('D', 'of', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct verbs (mind whether the noun is singular or plural) for the two sentences, in order: (1) Ladies and gentlemen. Here ____ the news. (2) Where ____ my jeans?', null, '''News'' is uncountable and takes a singular verb (is); ''jeans'' is a plural noun (are).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'are ... is', false, 1), ('B', 'is ... are', true, 2), ('C', 'is ... is', false, 3), ('D', 'are ... are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct verbs (mind whether the noun is singular or plural) for the two sentences, in order: (1) Further information ____ available in the office. (2) The stairs ____ over there, Sir.', null, '''Information'' is uncountable (is); ''stairs'' is plural (are).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is ... are', true, 1), ('B', 'is ... is', false, 2), ('C', 'are ... are', false, 3), ('D', 'are ... is', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct verbs (mind whether the noun is singular or plural) for the two sentences, in order: (1) The furniture in our classroom ____ uncomfortable. (2) The USA ____ a very nice country.', null, '''Furniture'' is uncountable (is); ''the USA'' is one country, so singular (is).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'are ... is', false, 1), ('B', 'is ... are', false, 2), ('C', 'is ... is', true, 3), ('D', 'are ... are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct verbs (mind whether the noun is singular or plural) for the two sentences, in order: (1) Your sunglasses ____ on the table. (2) Homework ____ boring.', null, '''Sunglasses'' is a plural noun (are); ''homework'' is uncountable (is).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is ... is', false, 1), ('B', 'is ... are', false, 2), ('C', 'are ... is', true, 3), ('D', 'are ... are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct verbs (mind whether the noun is singular or plural) for the two sentences, in order: (1) The scissors on the table ____ mine. (2) Physics ____ not easy.', null, '''Scissors'' is a plural noun (are); ''physics'' ends in -s but is a singular subject name (is).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is ... is', false, 1), ('B', 'are ... is', true, 2), ('C', 'are ... are', false, 3), ('D', 'is ... are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the passage below and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

iKids in the New Millennium

One of our goals is to help students become iKids and truly global citizens.

In many countries today''s students are referred to as "digital natives", and today''s educators as "digital immigrants". Teachers are working with students whose entire lives have been immersed in the 21st century media culture. Today''s students are digital learners - they literally take in the world via the filter of computing devices: the cellular phones, handheld gaming devices, PDAs, and laptops they take everywhere, plus the computers, TVs, and game consoles at home. A survey by the Henry J. Kaiser Family Foundation found that young people (ages 8-18) mainline electronic media for more than six hours a day, on average. Many are multitasking - listening to music while surfing the Web or instant-messaging friends while playing a video game.

Even toddlers utilize multimedia devices and the Internet with tools such as handheld video games like Leapster and web sites such as www.PBSkids.org and www.Nick.com. Preschoolers (including my 2-year-old grandson) easily navigate these electronic, multimedia resources on games in which they learn colors, numbers, letters, spelling, and more complex tasks such as mixing basic colors to create new colors, problem-solving activities, and reading.

However, as Dr. Michael Wesch points out, although today''s students understand how to access and utilize these tools, many of them are used for entertainment purposes only, and the students are not truly media literate. Read the section below on Web 2.0 and new social communities. Dr. Wesch shows us how to use the tools to enable our students to become truly media literate as they function in an online collaborative, research-based environment - researching, analyzing, synthesizing, critiquing, evaluating and creating new knowledge!', 'Title: Making Digital Natives Media Literate
Today''s students are "digital natives" whose lives are filled with media. They learn through phones, games, computers and televisions, spend over six hours a day on electronic media and often do several things at once. Even toddlers and preschoolers use games and websites to learn colours, numbers, letters, reading and problem solving. However, as Dr Michael Wesch notes, most young people use these tools mainly for entertainment and are not truly media literate. Teachers must therefore help them use technology to research, analyse, evaluate and create knowledge together, so that they become informed global citizens.', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Today''s students are ''digital natives'' immersed in media - devices everywhere, over six hours a day, multitasking", "marks": 5}, {"point": "Even toddlers and preschoolers use multimedia and the internet to learn colours, numbers, letters, reading and problem solving", "marks": 4}, {"point": "But many use these tools only for entertainment and are not truly media literate; the goal is to teach them to use the tools to research, analyse, evaluate and create knowledge collaboratively - global citizens", "marks": 5}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct preposition to complete the sentence: She is very interested ______ learning to play the dranyen.', null, 'We are ''interested in'' something.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on', false, 1), ('B', 'for', false, 2), ('C', 'in', true, 3), ('D', 'at', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
