"""ME B.Ed. Paper II (English Language) for DZONGKHA GRADUATES, BCSE 2019 - real paper (PDF from the RCSC past-papers page,
sent for the B.Ed. older-years round, 3 Dec 2026). Exam held 11 October 2019. In 2019 RCSC numbered this paper
"Paper I: English for B.Ed. Dzongkha Graduates"; it is loaded under the latest (2025) numbering and layout and ADDED to the
paper's pattern: A essay any 1 of 3 (30, about 800 words); B comprehension - Q I 15 MCQ (15) + Q II 4 x 5 (20) = 35;
C language and grammar 15 (Q I MCQ, Q II phrasal verbs, Q III homonyms - asked as 4-option MCQs as in 2025); D precis 20.
Passage: Nel Noddings, "Creating a climate for caring" (extract), Oxford Review of Education 38(6), December 2012, pp. 771-781.
Re-layout to the 2025 marks:
- B Q II was printed as five questions 3 + 4 + 4 + 4 + 5 = 20. Q1 and Q2 (benefits and aims of education) are joined into
  one 5-mark question, Q3 and Q4 are re-marked 4 -> 5, so Q II is 4 x 5 as in 2025.
- D precis: printed limit 115 words; set to the 2025 limit of 100 words (one paragraph, short title).
- C Q III asked students to underline the noun and circle the verb; asked as 2025-style homonym MCQs.
Replaced by new questions of the same kind (marked new):
- B Q I 9 ("study what we order" is about a prescribed curriculum, not memorisation; none of interactive/ rote/ visual/
  new-age learning fits well) -> new item 9.
- C Q III-1 ('hoarded'/ 'horde' are two different words (homophones), not one homonym, and the sentence has an agreement
  error 'grains ... was') -> CN1.
Repeats: none (checked against the live B.Ed. stems and the 2020/2018 papers of this round).
Phrasal-verb items keep the paper's two choices and add two distractors.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2023.py"))

BATCH = "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1"
GROUP_TAG = "beddzo2019"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-dzongkha-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the passage below and answer the questions that follow.\n\n" + """Creating a climate for caring

A climate in which caring relations can flourish should be a goal for all teachers and educational policymakers. In such a climate, we can best meet individual needs, impart knowledge, and encourage the development of moral people. Every teacher is a moral educator, and social/moral issues should be discussed in every class as they arise. A climate of care and trust is one in which most people will want to do the right thing, will want to be good. We need to spend time in our classrooms talking about the moral problems we all face - the temptation to cheat, to feel envy, fear, anger - and ways to manage them.

In discussing moral education today, as mentioned earlier, some psychologists put great emphasis on empathy. The idea is to encourage children to learn to 'read' and respond appropriately to the feelings of others. There are at least two cautions for teachers to observe in teaching empathy. The first, noted before, is that the idea of empathy is too often interpreted with reference to the self. The person supposedly empathising projects herself into the other's situation and asks how she would feel under those conditions. But the empathy of care ethics is other-oriented, not self-oriented. The second difficulty is that, often, not enough time is spent attending receptively to the other. We are too quick to assume that we know what the other is feeling. Our lack of empathic accuracy is partly a result of self- reference, but even when that mistake is avoided, we simply do not know the other well enough to make an accurate reading.

In talks with teachers about this approach, I am often asked how they can 'do this' - establish a climate of care - 'on top of all the other demands'. My answer is that establishing such a climate is not 'on top' of other things, it is underneath all we do as teachers. When that climate is established and maintained, everything else goes better.

The academic demands on teachers today are increasingly misdirected. Standardisation requires the same curriculum for all regardless of interests or aptitudes, with achievement measured quantitatively by test scores. Teacher quality, in turn, is judged by student test scores. Almost explicitly, the aim of education is to gain high test scores. What has happened to the idea that education should help people to find out what they are good at, what they would like to do in life, and how they might live their lives as individuals, friends, parents and citizens?

Change is needed, but it will be very difficult. All over the world, thoughtful educators now emphasise the need to place cooperation over competition. This does not mean to eliminate competition entirely; some competition is both necessary and healthy. At its best, it helps us to improve performances and turn out better products. In the 21st century, however, recognition of our global interdependence and a commitment to cooperation must replace the 20th-century emphasis on competition.

Care ethics endorses this new spirit of global cooperation and advises that we should rethink much of what we do in schools to prepare students for this new world. Academic achievement, for example, should not be evaluated entirely by how much higher one scores than others on a standardised test or by one's rank as measured by grade-point average (GPA). Yet that is exactly the accepted measure of educational success today in the United States, and students often register for Advanced Placement courses to increase their GPA. It is appropriate that students receive college credit when they pass Advance Placement tests, but why should excellence in such courses gain more high school credit? Why is an 'A' in calculus worth more than an 'A' in metal shop? We do a disservice to both students when we put a higher value on the calculus grade than an equally well-earned grade in metal shop. The future welder or metal craftsman is warned that his contribution to the world of work is not highly valued, and the calculus student is confirmed in his belief that few people would study calculus without some extrinsic reward. To preserve and enhance our democracy, we must acknowledge our interdependence and teach our young people to appreciate it at both national and international levels. Suppose we stopped awarding extra points for Advanced Placement and Honors courses. Suppose, instead, we called them courses for the passionately interested? That would be a powerful first step in renewing integrity to the search for knowledge.

Two great educational aims are impeded by our continued mode of evaluating students' achievement by where they stand with respect to their peers. The newly (and wisely) embraced aim of worldwide cooperation is impeded by the fierce competition encouraged in our schools. Most thoughtful people today recognise that nations must work together for global peace and prosperity, but the spirit of 20th- century competition still dominates in our schools. Second, this competitive spirit and the notion that economic motives should drive schooling undermine the richest aims of education: full, moral, happy lives; generous concern for the welfare of others; finding out what one is fitted to do occupationally. On this last, Dewey said, 'To find out what one is fitted to do and to secure an opportunity to do it is the key to happiness' (1916, p. 308). We give students little help toward this key aim. Instead, we tell them simply to study what we order, go to college, and all will be well.

We need a system of evaluation that considers both assumed needs and expressed needs. There are some things that all students need to know and be able to do, but what are these 'things', and where should they be addressed in the curriculum? Then there are things that individual students want to learn. Well-designed education should help them to discover what they might want to do and help them both to explore areas of interest and to evaluate their own aptitude in an area of choice. A truly useful form of evaluation would tell students and parents how their children are doing on the universal requirements and in the specialities they have chosen. A good system of education would also make it possible for students to try out specialities and change them from year to year. We should seek modes of evaluation that will encourage students to cooperate - to work together to achieve universal competence, to identify and respect a large range of talents, to provide help to students in finding out what they are suited to do. It is counter-productive to continue with modes of evaluation that rank all students from top to bottom on tasks forced on them, on which they have no choice and no opportunity to exercise their individual capabilities.

Nel Noddings, Stanford University, USA. Oxford Review of Education Vol. 38, No. 6, December 2012, pp. 771-781"""

PRECIS = """No matter how orderly the school or good the "control", tension exists between students and teachers - just as it exists in any situation where interaction is an hourly activity. The students are in same-age groups, reinforcing both the best and worst of young adolescents. Teachers work with over 100 students each day, and all teachers, no matter how experienced, and talented, will experience bad days and encounter students who confound, puzzle and trouble them.

Some students consistently please us and others, just as consistently challenge and frustrate us. No matter how good our efforts, we will lose some along the way, some dramatically to death or prison; others will simply fade into oblivion and soon as the law permits them to leave school. Apathy and alienation are real and take varying forms.

Some students do absolutely nothing and bother no one. They do not open books or bring writing materials to class. No amount of teacher effort can encourage them to participate. Other students can be physically threatening and verbally abusive, despite the fact that a teacher has done nothing to provoke such a response. You will experience these students in both inner-city schools and in rural or suburban areas. Why? Because in many schools and classrooms, students have not been part of the teaching and learning process: teachers have centered instruction around themselves rather than around their students. Further, until recently, school curricula have focused on college-bound students. The tightly controlled classroom and curriculum appear to some students to be artificial, irrelevant, and exceedingly boring. Sitting in rows while one or two students recite what the teacher already knows or filling in worksheets or end-of-chapter questions sends at-risk students into their own world, into the role of the outsider."""

G = "me-bed-2-beddzo2019-cp"
C, M = "passage", "mcq"
mcq, pv, hom = _h["mcq"], _h["pv"], _h["hom"]
ESSAY = _h["ESSAY"]

def cq(pos, stem, kp, model, marks=5):
    return dict(key=f"B{pos}", real=True, type=C, marks=marks, topic="Comprehension", group=G, pos=pos + 1, stem=stem + f" ({marks} marks)", key_points=kp, model=model)

MCQS = """Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. The word counter-productive means (A) highly useful and measurable (B) an essential element (C) having the opposite of the desired effect (D) adequate
2. According to the passage, what do thoughtful educators consider more important than competition? (A) opportunity (B) religion (C) research (D) cooperation
3. The word empathy means (A) the ability to understand and share the feelings of another. (B) the same thing as sympathy. (C) taking an analytical approach to problems. (D) having control over another person.
4. As used in the passage, the word temptation means (A) being against certain actions (B) following rules (C) the desire to do something (D) possessing positive qualities
5. According to the author, an 'A' grade in a calculus class should be (A) worth more than an 'A' in metal shop class. (B) worth less than an 'A' in metal shop class. (C) equally valuable as an 'A' in metal shop class. (D) none of the above
6. The word impeded does NOT mean (A) obstructed (B) supported (C) prevented (D) blocked
7. "Empathic accuracy" can be best defined as (A) the accuracy with which a person can understand the thoughts and feelings of another person. (B) a measure of a student's intelligence. (C) the relative importance of different school subjects. (D) the ability to ignore one's own emotions.
8. An explicit statement is one that is (A) non-existent (B) false (C) shouted out (D) defined clearly
9. (New question) According to the passage, how is teacher quality judged today? (A) By student test scores. (B) By classroom observation. (C) By years of service. (D) By parents' feedback.
10. "We need a system of evaluation that considers both assumed needs and expressed needs." In this statement, the author is highlighting (A) the importance of teaching the same curriculum to all students. (B) the importance of letting students study anything they want. (C) the importance of teaching a basic curriculum and also letting students explore other areas of interest. (D) none of the above
11. "...they have no choice and no opportunity to exercise their individual capabilities." In this statement, exercise means (A) to put to use (B) to engage physically (C) to think about (D) to be unique
12. The opposite of quantitative is (A) intangible (B) immeasurable (C) numerical (D) qualitative
13. Ethics can be defined as (A) corruptive practices (B) moral principles (C) legal contracts (D) emotional expressions
14. Which of the following statements can be reasonably inferred from the passage as a whole? (A) Psychologists care a lot about morality and ethics, but it is irrelevant in the area of education. (B) Empathy is hard to define, so teachers should worry less about the emotional and mental health of their students. (C) Academic achievement should not be the only focus of school education. (D) Although test scores are not accurate measures of intelligence, we should continue using them as the dominant method of evaluating student performances.
15. The word disservice means (A) refusal (B) exceptional (C) neutral (D) harmful"""
KEY = "1 C, 2 D, 3 A, 4 C, 5 C, 6 B, 7 A, 8 D, 9 A, 10 C, 11 A, 12 D, 13 B, 14 C, 15 D"

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "The study of language and culture is no longer a useful subject in the 21st century. Bhutanese citizens should focus instead on becoming doctors, engineers or businessmen.\n\nDo you agree or disagree with this statement?",
     key_points=[("Introduction and a clear stand (most answers will disagree, but a reasoned 'agree' is accepted)", 4),
                 ("Value of language and culture: identity and sovereignty of a small nation, GNH pillar of culture, communication and critical thinking, teaching, media, tourism and heritage jobs", 10),
                 ("The other side: need for doctors, engineers and entrepreneurs; jobs and economy; science and technology", 8),
                 ("Balance: both are needed; professionals also need language and values; language skills support every career", 5),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Some say that in a technological age Bhutanese should study medicine, engineering or business instead of language and culture. I disagree: our country needs both, and language and culture are more useful than ever.
Value of language and culture - For a small country between two giants, our language and culture are the heart of our identity and sovereignty, and cultural preservation is a pillar of GNH. Language study builds clear communication, reading and critical thinking, which every profession needs. It also leads to real careers: teachers, translators, writers, journalists, lawyers, guides in our high-value tourism, and experts who preserve dzongs, festivals and texts.
The other side - It is true that Bhutan needs more doctors, engineers and businesspeople for health care, hydropower, digital growth and private-sector jobs, and young people need employment.
Balance - The choice is not either/or. A doctor must explain a diagnosis clearly in Dzongkha or English; an engineer writes reports; a businessman markets products using our culture (textiles, handicrafts, cuisine). A nation of professionals who have lost their language and values would be rich but rootless.
Conclusion - Language and culture remain essential in the 21st century; they should be studied alongside science and business, not replaced by them."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Tourism is a major contributor to the Bhutanese economy. What are some of the positive and negative effects that tourism has had on our country, and what are some measures that the government can take to develop the sector?",
     key_points=[("Introduction: tourism's place in the economy and the 'high value, low volume' policy", 4),
                 ("Positive effects: foreign exchange and revenue (SDF), jobs (guides, hotels, transport, handicrafts), promotion of culture and image, infrastructure", 8),
                 ("Negative effects: waste and pressure on environment and sites, cultural dilution/ commercialisation, seasonal and regional concentration (west), dependence and vulnerability (COVID-19)", 8),
                 ("Measures: spread tourism to the east and south, off-season products, quality services and training, waste management, protect culture, marketing", 7),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Tourism is one of Bhutan's biggest earners of foreign currency and a major employer. Guided by 'high value, low volume', it has brought many benefits and some problems.
Positive effects - It earns foreign exchange and government revenue through the Sustainable Development Fee; it creates jobs for guides, drivers, hotel and restaurant staff, farmers and weavers selling handicrafts; it presents our culture and environment to the world and strengthens our image; it has driven better roads, hotels and airports.
Negative effects - Popular sites and trekking routes face waste and wear; festivals and religious sites risk being treated as shows; most visitors go to Paro, Thimphu, Punakha and Bumthang, so the east and south gain little; jobs are seasonal; and the COVID-19 closure showed how dependent many families are on tourism.
Measures - Develop and market the east and south and new products (community homestays, birdwatching, spiritual and wellness tourism); promote off-season travel; train guides and hospitality workers; enforce waste management and visitor limits at sensitive sites; protect the sanctity of festivals and monuments; support local products so earnings stay in communities.
Conclusion - Managed carefully, tourism can keep growing as a sustainable pillar of our economy without costing us our culture and environment."""),
dict(key="E3", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Bullying in schools can have a damaging impact on our youth and society. Who bears the responsibility for this issue, and what are some measures that can be taken to make our schools and public spaces safe from bullying?",
     key_points=[("Introduction: forms of bullying (physical, verbal, social, cyber) and their damage to victims and society", 5),
                 ("Responsibility shared: bullies themselves, parents/ home environment, schools and teachers, peers/ bystanders, society, media and online platforms", 9),
                 ("Measures: clear anti-bullying policies and reporting, counsellors, teacher vigilance, values education, peer support, parent involvement, cyber-safety, community and police in public spaces", 12),
                 ("Conclusion", 4)],
     model="""Outline (800-word essay):
Introduction - Bullying - hitting, name-calling, excluding, threatening and now cyberbullying on social media - harms victims through fear, low self-esteem, poor results, depression and even self-harm; bullies who are not corrected often carry violence into adult life and society.
Responsibility - It is shared. Bullies are responsible for their actions, but many copy violence or neglect at home, so parents bear responsibility for values and supervision. Schools and teachers must notice and act rather than dismiss bullying as 'children's play'. Bystanders who laugh or stay silent allow it to continue. Society, media and online platforms shape attitudes toward violence and respect.
Measures - Schools: a clear anti-bullying policy, safe and confidential reporting, quick fair action, guidance counsellors, supervision of hostels, toilets and grounds, values and social-emotional education, peer helpers. Parents: spend time with children, model respect, monitor online activity. Public spaces: lighting, community and police patrols, youth programmes. Online: digital-safety lessons and reporting harmful content.
Conclusion - Bullying can be reduced only when students, parents, teachers and the community take responsibility together, so every young person feels safe and respected."""),
cq(0, PASSAGE + "\n\n" + MCQS, [(x, 1) for x in KEY.split(", ")],
   "Answers: " + KEY + "\n5: 'We do a disservice to both students when we put a higher value on the calculus grade than an equally well-earned grade in metal shop.' 9: 'Teacher quality, in turn, is judged by student test scores.' 12: quantitative (measured in numbers) is the opposite of qualitative.", marks=15),
cq(1, "Question II. 1) In an educational climate where caring relations can flourish, what are the three benefits that we can achieve? 2) According to the passage, what are the noble aims of education that are undermined by emphasizing competitiveness and economic motives? (Questions 1 and 2 are joined.)",
   [("Benefits: meet individual needs; impart knowledge; encourage the development of moral people", 2.5),
    ("Aims undermined: full, moral, happy lives; generous concern for the welfare of others; finding out what one is fitted to do occupationally (also worldwide cooperation)", 2.5)],
   "1) In a climate where caring relations flourish, teachers can best meet individual needs, impart knowledge, and encourage students to become moral people. 2) Competition and economic motives undermine the richest aims of education: living full, moral and happy lives; showing generous concern for the welfare of others; and finding out what one is fitted to do in work (Dewey's 'key to happiness'). The competitive spirit also blocks the aim of worldwide cooperation."),
cq(2, "Question II. 3) \"We need a system of evaluation that considers both assumed needs and expressed needs.\" Based on your reading of the paragraph from which this quote is extracted, what is the definition of assumed needs and expressed needs? (re-marked from 4 to 5 marks)",
   [("Assumed needs: what all students are expected to know and be able to do - universal requirements/ common curriculum decided for them", 2.5),
    ("Expressed needs: what individual students themselves want to learn - their chosen interests and specialities", 2.5)],
   "Assumed needs are the things that educators and society assume every student needs to know and be able to do - the universal requirements of the curriculum, decided for students. Expressed needs are the things individual students themselves say they want to learn - their own interests and the specialities they choose to explore and test their aptitude in. A good evaluation system reports on both."),
cq(3, "Question II. 4) According to the passage, what are the two cautions that teachers must observe when teaching empathy? (re-marked from 4 to 5 marks)",
   [("Caution 1: empathy is often wrongly self-oriented - projecting oneself into the other's situation; care ethics needs other-oriented empathy", 2.5),
    ("Caution 2: not enough time is spent attending receptively to the other; we assume we know what they feel and lack empathic accuracy because we do not know them well enough", 2.5)],
   "First, empathy is too often understood in relation to the self: the person imagines herself in the other's place and asks how she would feel, whereas the empathy of care ethics must be other-oriented, focused on what the other person actually feels. Second, we often do not spend enough time listening receptively to the other person; we are too quick to assume we know their feelings, and because we do not know them well enough our reading of their feelings is inaccurate."),
cq(4, "Question II. 5) Do you agree that education systems should not place huge importance on test scores? Explain why or why not.",
   [("Clear stand", 1), ("Reason 1 explained (e.g. scores measure only narrow skills; ignore talents, values, care, cooperation; encourage rote learning and unhealthy competition)", 2),
    ("Reason 2 or counterpoint with example (e.g. stress, ranking harms weak students; tests still useful for accountability/ feedback - balanced assessment)", 2)],
   "I agree. Test scores measure only a narrow part of what a student can do - mostly memory and exam skills - and ignore creativity, practical talents, values, care for others and the ability to cooperate, which the passage says are the richest aims of education. Ranking students by scores breeds fierce competition, stress and rote learning, and tells students with other talents (like the future welder in the passage) that they are less valued. Tests are still useful to check basic learning and give feedback, so they should be one part of a balanced assessment that also includes projects, portfolios and continuous assessment."),
mcq("C1-1", "\"You ______ want to ride your bike to school\", my mother suggested.", ["will", "shall", "would", "might"], "D", "'You might want to ...' is a polite way of making a suggestion."),
mcq("C1-2", "The young man's parents would have preferred a more docile woman for their daughter-in-law than a know-it-all loudmouth. The antonym for the highlighted word 'docile' is", ["amenable", "wilful", "compliant", "controllable"], "B",
    "Docile = obedient, easily controlled; amenable, compliant and controllable are synonyms; 'wilful' is the opposite."),
mcq("C1-3", "Dorji has a sense of humour ______ his father.", ["as", "like", "with", "from"], "B", "'Like' is the preposition for similarity before a noun phrase: 'like his father'."),
mcq("C1-4", "The cat was hungry and tired, so it ate all ______ food and fell asleep.", ["its", "its'", "it's", "it is"], "A", "'Its' is the possessive; 'it's' = 'it is'; 'its'' does not exist."),
mcq("C1-5", "Is it his, hers, yours, or ______?", ["they", "them", "theirs", "theres"], "C", "The list needs a possessive pronoun: 'theirs'."),
pv("C2-1", "The rich have to ______ to the poor.", "reach out", "reach towards", "reach up", "reach over", "A"),
pv("C2-2", "He has ambitions which ______ the mere production of cheap note pads.", "go beyond", "go over", "go under", "go through", "A"),
pv("C2-3", "He was ______ at school because he was smaller than the other boys.", "picked at", "picked on", "picked off", "picked over", "B"),
pv("C2-4", "As he walked into the room, a group of students ______ to greet him.", "came through", "came over", "came off", "came about", "B"),
pv("C2-5", "I saw the gun in his hand so I ______.", "backed off", "backed from", "backed onto", "backed in", "A"),
dict(hom("CN1", "The coaches will train the athletes before they board the train to Phuentsholing.", "train", verb_first=True), real=False, new=True),
hom("C3-2", "\"You have no right to judge others like that, when you are the one who is accused!\" exclaimed the judge.", "judge", verb_first=True),
hom("C3-3", "Sonam is an advocate for needy people and unfailingly advocates justice in their favour.", "advocate"),
hom("C3-4", "It took quite a lot for him to climb the most difficult climb.", "climb", verb_first=True),
hom("C3-5", "To escort the girls on their camping trip, the school selected two female teachers as their escorts.", "escort", verb_first=True),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Tension between students and teachers is natural; every teacher, however good, has bad days and difficult students; some students are lost (dropout, prison, death)", 5),
                 ("Apathy and alienation take forms from total passivity to threats and abuse, in city and rural schools alike", 4),
                 ("Cause: teacher-centred instruction, curricula for college-bound students, tightly controlled, artificial and boring lessons push at-risk students into the role of outsiders", 5),
                 ("One paragraph, own words, within 100 words, correct language", 4)],
     model="""Title: Why Some Students Turn Away
However well a school is run, tension between students and teachers is natural, because they interact all day. Every teacher, however skilled, has bad days and students who puzzle or frustrate them, and some students are lost to death, prison or dropping out. Apathy and alienation take many forms: some students simply do nothing, while others threaten or abuse teachers without cause, in city and rural schools alike. The main reason is that teaching has centred on teachers and college-bound students; rigid, irrelevant and boring lessons push at-risk students into the role of outsiders. (94 words)"""),
]
