"""ME B.Ed. Paper II (English Language) for DZONGKHA GRADUATES, BCSE 2015 - real paper (PDF from the RCSC past-papers page,
sent for the B.Ed. older-years round 2, 3 Dec 2026). Exam held 11 January 2016 (BCSE-B.Ed. Graduates Examination 2015).
In 2015 RCSC numbered this paper "Paper I: English for B.Ed Dzongkha Graduates"; it is loaded under the latest (2025)
numbering and layout and ADDED to the paper's pattern: A essay any 1 of 3 (30, about 800 words); B comprehension - Q I
15 MCQ (15) + Q II 4 x 5 (20) = 35; C language and grammar 15 (Q I MCQ, Q II phrasal verbs, Q III homonyms - asked as
4-option MCQs as in 2025); D precis 20. All 11 pages present.
Passage: H. G. Wells, A Short History of the World (1922), the chapter on Gautama Buddha (as printed by RCSC).
Re-layout to the 2025 marks:
- B Q II was printed as five questions 2 + 3 + 5 + 3 + 7 = 20. Q1 (whom Gautama met) and Q4 (the
  "project" he was meditating on) are about the same moment and are joined into one 5-mark question; Q2 is re-marked
  3 -> 5, Q3 stays 5 and Q5 7 -> 5, so Q II is 4 x 5 as in 2025.
- D precis: printed limit "115 words or one third of the extract", no title asked; set to the 2025 layout (one paragraph,
  not more than 100 words, short title).
- C Q III asked students to underline the nouns and circle the verbs; asked as 2025-style homonym MCQs (items 2 and 4 name
  the two forms exactly - 'charge'/'charged', 'traded'/'trade').
Replaced by new questions of the same kind (marked new):
- B Q I 2 (inference: (b) "searching for happiness above all else" and (c) "conquering his own greed" are both arguable)
  -> new item 2.
- B Q I 6 ("encouraged to leave his family by": (a) disease and mortality, (b) insecurity and (c) a desire to seek truth are
  all in the passage) -> new item 6.
- B Q I 10 (aim of getting rid of desire: (b) Nirvana and (c) serenity are the same thing in the passage - "serenity of
  soul, Nirvana") -> new item 10.
- B Q I 11 ('externalized': none of the options - show off / voice out / make it important / tell a lie - fits "externalized
  curiosity") -> new item 11.
- B Q I 14 ('grapples': (a) Gautama's search for truth and (d) Gautama's struggles are both defensible) -> new item 14.
- B Q I 15 (the passage calls the question "introspective"; no option says so, and the options do not fit "It was a
  highly ...") -> new item 15.
- C Q II 4 and 5 are repeats (see below) and are left out; two new phrasal-verb items CN2, CN3 keep Section C at 15.
Corrected: in the precis extract the printed "flattened papaya stems known as 'papyrus'" is a factual slip - papyrus was
made from the stems of the papyrus plant - so it reads "flattened stems of the papyrus plant known as 'papyrus'"
(Britannica, "papyrus (writing material)", https://www.britannica.com/topic/papyrus-writing-material).
Kept as printed: B Q I 7 (the "new tie" is the newborn son - best matched by (a) "his family that would bar him from his
search for truth"; editor: check (b) "his present from his wife" is not read as also correct).
Repeats (left out; recorded as 2015 appearances of the live 2021 questions):
- C Q II 4 "I ____ Amir today at the supermarket. It was great to see him." (ran into) = 2021 C2-2 (same sentence, "Pema
  Sedey").
- C Q II 5 "I thought I would ____ for a cup of coffee. Is that okay?" (drop in) = 2021 C2-5.
Checked against the live B.Ed. stems and the 2014 paper of this round: no other repeats; no overlap with the 2015 English
for General Graduates paper.
Phrasal-verb items keep the paper's two choices and add two distractors.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2023.py"))

BATCH = "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1"
GROUP_TAG = "beddzo2015"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-dzongkha-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the passage below and answer the questions that follow. (Source: H. G. Wells, A Short History of the World, 1922.)\n\n" + """Siddhartha Gautama was the son of an aristocratic family which ruled a small district on the Himalayan slopes. He was married at nineteen to a beautiful cousin. He hunted and played and went about in his sunny world of gardens and groves and irrigated rice-fields. And it was amidst this life that a great discontent fell upon him. It was the unhappiness of a fine brain that seeks employment. He felt that the existence he was leading was not the reality of life, but a holiday - a holiday that had gone on too long.

The sense of disease and mortality, the insecurity and the unsatisfactoriness of all happiness, descended upon the mind of Gautama. While he was in this mood, he met one of those wandering ascetics who already existed in great numbers in India. These men lived under severe rules, spending much time in meditation and in religious discussion. They were supposed to be seeking some deeper reality in life, and a passionate desire to do likewise took possession of Gautama.

He was meditating upon this project, says the story, when the news was brought to him that his wife had delivered a son. "This is another tie to break," said Gautama.

He returned to the village amidst the rejoicings of his fellow clansmen. There was a great feast and a Nautch dance to celebrate the birth of his new tie, and in the night Gautama awoke in a great agony of spirit, "like a man who is told that his house is on fire." He resolved to leave his happy aimless life forthwith. He went softly to the threshold of his wife's chamber, and saw her by the light of a little oil lamp, sleeping sweetly, surrounded by flowers, with his infant son in her arms. He felt a great craving to take up the child in one first and last embrace before he departed, but the fear of waking his wife prevented him, and at last he turned away and went out into the bright Indian moonshine and mounted his horse and rode off into the world.

Very far he rode that night, and in the morning he stopped outside the lands of his clan, and dismounted beside a sandy river. There he cut off his flowing locks with his sword, removed all his ornaments and sent them and his horse and sword back to his house. Going on he presently met a ragged man and exchanged clothes with him, and so having divested himself of all worldly entanglements he was free to pursue his search for wisdom. He made his way southward to a resort of hermits and teachers in a hilly spur of the Vindhya Mountains. There lived a number of wise men in a warren of caves, going into the town for their simple supplies and imparting their knowledge by word of mouth to such as who cared to come to them.

Gautama became versed in all the metaphysics of his age. But his acute intelligence was dissatisfied with the solutions offered to him.

The Indian mind has always been disposed to believe that power and knowledge may be obtained by extreme asceticism, by fasting, sleeplessness, and self-torment, and these ideas Gautama now put to the test. He betook himself with five disciple companions to the jungle and there he gave himself up to fasting and terrible penances. His fame spread, "like the sound of a great bell hung in the canopy of the skies." But it brought him no sense of truth achieved. One day he was walking up and down, trying to think in spite of his enfeebled state. Suddenly he fell unconscious. When he recovered, the preposterousness of these semi-magical ways to wisdom was plain to him.

He horrified his companions by demanding ordinary food and refusing to continue his mortifications. He had realized that whatever truth a man may reach is reached best by a nourished brain in a healthy body. Such a conception was absolutely foreign to the ideas of the land and age. His disciples deserted him, and went off in a melancholy state to Benares. Gautama wandered alone.

When the mind grapples with a great and intricate problem, it makes its advances step by step, with but little realisation of the gains it has made, until suddenly, with an effect of abrupt illumination, it realises its victory. So it happened to Gautama. He had seated himself under a great tree by the side of a river to eat, when this sense of clear vision came to him. It seemed to him that he saw life plain. He is said to have sat all day and all night in profound thought, and then he rose up to impart his vision to the world.

He went on to Benares and there he sought out and won back his lost disciples to his new teaching. In the King's Deer Park at Benares they built themselves huts and set up a sort of school to which came many who were seeking wisdom.

The starting point of his teaching was his own question as a fortunate young man, "Why am I not completely happy?" It was an introspective question. It was a question very different in quality from the frank and self-forgetful externalized curiosity with which Thales and Heraclitus were attacking the problems of the universe, or the equally self-forgetful burden of moral obligation that the culminating prophets were imposing upon the Hebrew mind. The Indian teacher did not forget the self, he concentrated upon the self and sought to destroy it. All suffering, he taught, was due to the greedy desires of the individual. Until man has conquered his personal cravings his life is trouble and his end sorrow. There were three principal forms that the craving for life took and they were all evil. The first was the desire of the appetites, greed and all forms of sensuousness, the second was the desire for a personal and egotistic immortality, the third was the craving for personal success, worldliness, avarice and the like. All these forms of desire had to be overcome to escape from the distresses and chagrins of life. When they were overcome, when the self had vanished altogether, then serenity of soul, Nirvana, the highest good was attained.

This was the gist of his teaching, a very subtle and metaphysical teaching indeed, not nearly so easy to understand as the Greek injunction to see and know fearlessly and rightly and the Hebrew command to fear God and accomplish righteousness. It was a teaching much beyond the understanding of even Gautama's immediate disciples, and it is no wonder that so soon as his personal influence was withdrawn it became corrupted and coarsened. There was a widespread belief in India at that time that at long intervals Wisdom came to earth and was incarnate in some chosen person who was known as the Buddha. Gautama's disciples declared that he was a Buddha, the latest of the Buddhas, though there is no evidence that he himself ever accepted the title. Before he was well dead, a cycle of fantastic legends began to be woven about him. The human heart has always preferred a wonder story to a moral effort, and Gautama Buddha became very wonderful.

Yet there remained a substantial gain in the world. If Nirvana was too high and subtle for most men's imaginations, if the myth-making impulse in the race was too strong for the simple facts of Gautama's life, they could at least grasp something of the intention of what Gautama called the Eight-fold way, the Aryan or Noble Path in life. In this there was an insistence upon mental uprightness, upon right aims and speech, right conduct and honest livelihood. There was a quickening of the conscience and an appeal to generous and self-forgetful ends."""

PRECIS = """Today, with just twenty-six letters, we can write a letter to our friends or answer an examination question. Thousands of years ago, there was no writing system at all. News, knowledge and information were passed on from one person to another by word of mouth. If you ever played 'rumour clinic' where a cognate message is passed from one person to another down the chain by mouth, you will understand the inefficiency of the system. Messages passed down are unreliable as the speakers may mix up or lose part of the information.

The first written language was invented by the early cave man. They tied bits of animal hair together to form brushes and painted pictures on the cave wall, telling their friends about their hunts. It was after several centuries that different writing systems like the Chinese characters and hieroglyphs in Egypt were invented. The alphabetical system that we are using currently also came about only after many decades of development.

Besides alphabets, the invention of writing tools is another major transition. In olden times, the kind of writing tools used, depended on the material they wrote on. For example, in the Middle East, where clay is abundant in supply, the early people used hollow reed 'pens' to carve onto the wet clay tablets. After which, these clay pieces were baked till rock hard to make the writings permanent. In ancient Egypt, Egyptians either wrote on scraped thin pieces of animal skins called 'parchment' or flattened stems of the papyrus plant known as 'papyrus'. Their writing tool was a primitive kind of fountain pen - a reed with ink inside.

It was only in the 1880s, that fountain pens were invented. Before that, most people used either quill pens - sharpened bird feathers or nibbed pens, which were dipped into ink before writing. Fountain pens invented later have both plus and minus points. With tiny ink tanks in them, fountain pens are superior to quill or nibbed ones as the ink in them do not run out as quickly. The disadvantage is that sometimes, the nibs of the fountain pens may break, causing the ink to leak, staining the writer's fingers.

The flaw in fountain pens has led to further investigation and the successful invention of the first 'ballpoint' pen by a Hungarian, Ladislao Biro. There were many people after him who tried to improve upon the appearance of his ballpoint pens. Today, 'ballpoint' pens are conveniently and widely used in the world."""

G = "me-bed-2-beddzo2015-cp"
C, M = "passage", "mcq"
mcq, pv, hom = _h["mcq"], _h["pv"], _h["hom"]
ESSAY = _h["ESSAY"]

def cq(pos, stem, kp, model, marks=5):
    return dict(key=f"B{pos}", real=True, type=C, marks=marks, topic="Comprehension", group=G, pos=pos + 1, stem=stem + f" ({marks} marks)", key_points=kp, model=model)

HOM_OPTS = ["noun, then verb", "verb, then noun", "noun both times", "verb both times"]

MCQS = """Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. Which question(s) is/are left unanswered because insufficient evidence is provided in the passage? I. How does Gautama unveil the Eight-fold way? II. Who did Gautama meet that would lead him away from his wife and young son? III. How did Gautama's teachings differ from those of the Hebrew scholars? (A) I only (B) II only (C) III only (D) I and II
2. (New question) Which statement can be reasonably inferred from the passage as a whole? (A) Gautama found wisdom mainly through extreme fasting. (B) Gautama turned away from both a life of pleasure and a life of self-torment before he found his insight. (C) Gautama's disciples stayed with him throughout his search. (D) Gautama himself claimed the title of Buddha.
3. Which of the following best summarizes Gautama Buddha's philosophy to achieve Nirvana? (A) Nourish your body to satisfy your mind. (B) Abstain from physical cravings to increase your knowledge. (C) Rid yourself of simple pleasures to pursue solitude. (D) Destroy your personal desires and your sorrows will end.
4. As it is used in the passage, the word asceticism most nearly means: (A) torture (B) purity (C) self-denial (D) regard
5. According to the passage, would Gautama Buddha agree with the following statement? "Do not forget self. Concentrate on self, then destroy it." (A) Yes, he would. (B) No, he wouldn't. (C) Not sure if he would or not. (D) No information in the text.
6. (New question) After he left the lands of his clan, where did Gautama go first to learn from wise men? (A) To Benares (B) To the King's Deer Park (C) To a resort of hermits and teachers in a hilly spur of the Vindhya Mountains (D) Back to his village
7. "There was a great feast ... to celebrate the birth of his new tie ..." This new tie in the passage refers to: (A) His family that would bar him from his search for truth (B) His present from his wife (C) His new dress to celebrate the birth of his son (D) His marriage to his wife
8. "... and so having divested himself of all worldly entanglements ..." The word 'divested' in this sentence means: (A) Diverse interests (B) Free to seek truth (C) Free of all attachments (D) Diverted to wisdom
9. Gautama refused to continue his mortifications because: (A) It was the conception at the time and age (B) His disciples deserted him (C) It requires a good brain in a healthy body (D) He wanted to wander alone
10. (New question) According to the passage, what is attained when all forms of desire have been overcome and the self has vanished? (A) Fame like the sound of a great bell (B) A personal and egotistic immortality (C) Power gained through fasting and sleeplessness (D) Serenity of soul - Nirvana, the highest good
11. (New question) The "externalized curiosity" of Thales and Heraclitus was curiosity directed at: (A) their own unhappiness (B) the teachings of the Hebrew prophets (C) the problems of the universe outside themselves (D) Gautama's new teaching
12. According to the passage, did Buddha accept his title, "The Buddha"? (A) Yes he did. (B) No he did not. (C) Yes he may have. (D) There is no evidence of this.
13. "Yet there remained a substantial gain in the world." What was the substantial gain that is referred to in the passage? (A) To attain Nirvana (B) Encouragement to lead good lives (C) To make myths (D) To grasp the intention
14. (New question) "When the mind grapples with a great and intricate problem ..." As used here, the word 'intricate' most nearly means: (A) ancient (B) complicated (C) simple (D) sacred
15. (New question) How does the passage describe Gautama's question "Why am I not completely happy?" (A) As a question about the problems of the universe (B) As a question of moral obligation to God (C) As a frank and self-forgetful question (D) As an introspective question, looking into the self"""
KEY = "1 A, 2 B, 3 D, 4 C, 5 A, 6 C, 7 A, 8 C, 9 C, 10 D, 11 C, 12 D, 13 B, 14 B, 15 D"

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "All students are faced with the decision of what to do after high school graduation. Some students decide to enrol in college, while others go directly into the job market. Think about your plans beyond graduation. Write an essay identifying your choice and explaining why it is the best decision for you. Give reasons and examples to support your decision.",
     key_points=[("Introduction: the choice faced after Class XII (college/ further study or a job) and a clear statement of the writer's own choice", 4),
                 ("Reasons for the choice, each developed with personal examples (interests, abilities, career goal, family situation, finances)", 12),
                 ("Awareness of the other option: its advantages and why it is not best for the writer", 6),
                 ("Plan to make the choice work (steps, scholarships, skills, back-up plan)", 5),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - At the end of Class XII every Bhutanese student must choose: go on to college, or start work at once. I chose to go to college and train as a Dzongkha teacher, and I am sure it was the best decision for me.
Reasons - First, I love our national language and literature, and a degree lets me study them deeply. Second, a teaching career gives security and a chance to serve the country and pass our culture to children. Third, my parents, though farmers, encouraged me, and a government scholarship covered my fees, so money was not a barrier. Fourth, a degree opens more doors later - further study, promotion, leadership in schools.
The other option - Going straight into a job brings early income, work experience and independence, and it suits students who already have a skill or a family business, or whose families need support at once. But without qualifications, my choices would have been limited to low-paid, insecure work.
Plan - I study hard, practise teaching in my placement school, improve my English and ICT skills, and keep a back-up plan (private schools, translation or media work).
Conclusion - There is no single right choice for everyone, but for my interests, goals and circumstances, college was clearly the best decision."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Given the many different personalities at a high school and the varying interests of the students, what kind of a student makes a good leader? What are the qualities that help someone earn the respect of his or her peers? Write an essay in which you describe the qualities of a good student leader.",
     key_points=[("Introduction: variety of personalities in a school and the role of student leaders (captains, prefects, club leaders)", 4),
                 ("Qualities described and explained: integrity/ honesty, leading by example, responsibility and discipline", 8),
                 ("Qualities: good communication and listening, fairness and respect for all, empathy, teamwork", 8),
                 ("Qualities: confidence and decision-making, balancing studies and duties, humility; examples from school life", 7),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - A high school brings together students of many personalities and interests - the sporty, the studious, the shy, the rebellious. A good student leader is not the loudest or most popular student, but one whom all of them respect.
Integrity and example - A good leader is honest, keeps promises and follows the rules he or she enforces: a captain who comes late cannot ask others to be punctual. Leading by example earns respect faster than giving orders.
Responsibility and discipline - Leaders carry out duties (assemblies, cleaning campaigns, events) without being reminded and keep up their own studies.
Communication and fairness - A good leader listens to classmates, passes their concerns to teachers politely, explains decisions clearly, and treats everyone equally, without favouring friends.
Empathy and teamwork - The leader notices students who are struggling, homesick or bullied, helps them, and draws on others' talents instead of doing everything alone.
Confidence and humility - The leader makes decisions calmly in difficult moments, admits mistakes and shares credit.
Conclusion - Peers respect a leader who is honest, fair, caring and hard-working; such qualities, learned in school, prepare young people to serve their community and country."""),
dict(key="E3", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Thanks to the availability of home computers and increasingly powerful Internet access, some schools have the ability to transmit live classroom lectures via computer to students unable to attend class in person. Imagine that a school in Thimphu is considering expanding its \"virtual classroom\" program to reduce overcrowding and save money on bus transportation for students in distant areas. However, some people argue that students who do not attend school in person will not develop the skills necessary to compete in the real world. Write an essay explaining your opinion about the expansion of virtual classroom learning. Provide reasons and examples to support your position.",
     key_points=[("Introduction: what a virtual classroom is, the school's reasons, and a clear position", 4),
                 ("Arguments for expansion: less overcrowding, savings on transport, safety and time for distant students, access to recorded lessons, digital skills", 9),
                 ("Arguments against/ concerns: social and teamwork skills, discipline and motivation, practical subjects, internet cost and connectivity, digital divide, teacher-student interaction", 9),
                 ("Reasoned judgement with examples (e.g. a blended model) and conditions for success", 5),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - A virtual classroom streams live lessons to students at home. A Thimphu school wants to expand it to ease overcrowding and save on buses. I support a limited, blended expansion rather than full online schooling.
For - Fewer students in crowded classrooms means more attention for those present; the school saves money on transport; students from distant areas avoid long, tiring and sometimes unsafe journeys and gain study time; recorded lessons can be watched again; students learn digital skills needed today. The COVID-19 school closures showed that online lessons can keep learning going.
Against - School is more than lectures: students learn teamwork, communication, leadership, sports and values by being together; at home many lack discipline and are distracted; science practicals, arts and games need physical presence; teachers cannot easily check understanding through a screen; not every family can afford a device and reliable internet, so the poorest students may fall behind.
Judgement - A blended model is best: distant students join online on some days and come to school for practicals, tests, sports and group work on others; the school supplies devices or data where needed and trains teachers in online teaching.
Conclusion - Virtual classrooms are a useful tool, but they should support, not replace, real school life."""),
cq(0, PASSAGE + "\n\n" + MCQS, [(x, 1) for x in KEY.split(", ")],
   "Answers: " + KEY + "\n1: the passage names the Eight-fold way and its parts but never says how Gautama unveiled it; II (a wandering ascetic) and III (Hebrew command to fear God) are answered. 2: he left his life of pleasure, then gave up fasting and penances before his insight came. 6: 'He made his way southward to a resort of hermits and teachers in a hilly spur of the Vindhya Mountains.' 7: the 'new tie' is his newborn son, one more family bond holding him back. 10: 'when the self had vanished altogether, then serenity of soul, Nirvana, the highest good was attained.' 11: their curiosity was 'attacking the problems of the universe'. 12: 'there is no evidence that he himself ever accepted the title.' 15: 'It was an introspective question.'", marks=15),
cq(1, "Question II. 1) Who did Gautama meet that would lead him away from his wife and young son? 4) \"He was meditating upon this project ...\" What is the project that the passage talks about? (Questions 1 and 4 are joined; printed 2 + 3 marks.)",
   [("He met one of the wandering ascetics, of whom there were many in India", 1), ("They lived under severe rules, spending time in meditation and religious discussion, seeking a deeper reality in life", 1),
    ("The project: to leave his comfortable life (and family) and do as the ascetics did", 2), ("- that is, to seek the deeper reality/ truth of life", 1)],
   "1) While he was troubled by thoughts of disease, death and the emptiness of happiness, Gautama met a wandering ascetic - one of the many holy men in India who lived under strict rules, meditating and discussing religion in search of a deeper reality. 4) The 'project' was Gautama's plan to give up his easy princely life and follow the ascetics' way, seeking the deeper truth of life; he was thinking about it when the news came that his son was born."),
cq(2, "Question II. 2) How did Gautama's teachings differ from those of the Hebrew scholars? (re-marked from 3 to 5 marks)",
   [("Hebrew teaching: a self-forgetful burden of moral obligation - fear God and accomplish righteousness (duty directed outward, to God)", 2),
    ("Gautama's teaching: introspective - concentrated on the self and sought to destroy it; suffering comes from personal desires, Nirvana when they are overcome", 2),
    ("Gautama's teaching was subtle and metaphysical, much harder to understand than the plain Hebrew command", 1)],
   "The Hebrew prophets laid on people a self-forgetful burden of moral duty: fear God and do what is right. Their teaching looked outward, to God and to obligation. Gautama's teaching looked inward: he did not forget the self but concentrated on it in order to destroy it, teaching that suffering comes from personal cravings and that Nirvana is reached when they are overcome. His teaching was also subtle and metaphysical, far harder to understand than the simple Hebrew command."),
cq(3, "Question II. 3) Summarize Buddha's advice to attain Nirvana.",
   [("Conquer/ overcome all personal desires and cravings (appetites, desire for personal immortality, craving for success and worldliness)", 2),
    ("When desire is overcome and the self vanishes, serenity of soul - Nirvana - is reached", 1),
    ("Follow the Eight-fold (Noble) Path: mental uprightness, right aims and right speech", 1), ("right conduct, honest livelihood, generous and self-forgetful ends", 1)],
   "The Buddha taught that to reach Nirvana a person must overcome every personal craving - greed and the pleasures of the senses, the wish for a personal immortality, and the hunger for success and worldly gain. When these desires are conquered and the self disappears, the soul becomes serene: this is Nirvana, the highest good. In daily life he pointed to the Eight-fold or Noble Path - mental uprightness, right aims and speech, right conduct and an honest livelihood, with a generous, unselfish purpose."),
cq(4, "Question II. 5) The starting point of his teaching was his own question as a fortunate young man, \"Why am I not completely happy?\" What were the answers to this question according to the Buddha? (re-marked from 7 to 5 marks)",
   [("All suffering is due to the greedy desires (cravings) of the individual", 1.5), ("Until personal cravings are conquered, life is trouble and its end is sorrow", 1),
    ("Three forms of craving, all evil: desire of the appetites/ sensuousness; desire for personal, egotistic immortality; craving for personal success, worldliness, avarice", 1.5),
    ("Happiness (serenity, Nirvana) comes only when these desires are overcome and the self vanishes", 1)],
   "The Buddha's answer was that we are unhappy because of our own greedy desires. As long as a person has not conquered his cravings, his life is full of trouble and ends in sorrow. These cravings take three forms, all evil: the desire of the appetites and the senses; the desire for a personal, selfish immortality; and the craving for personal success, worldly gain and wealth. Only when all of them are overcome and the self has vanished does a person find serenity of soul - Nirvana, the highest good."),
mcq("C1-1", "I'd like to change 100 dollars ______ euros, please.", ["by", "into", "with", "from"], "B", "We change money 'into' another currency."),
mcq("C1-2", "I didn't like the film. I thought it was very ______.", ["bored", "bores", "boring", "bore"], "C",
    "'-ing' adjectives describe the thing that causes the feeling (a boring film); '-ed' adjectives describe how a person feels (I was bored)."),
mcq("C1-3", "I ______ I pass my driving test.", ["expect", "wait", "think", "hope"], "D",
    "'Hope' can be followed by the present simple for a future wish (I hope I pass); 'expect' and 'think' would need 'will pass', and 'wait' does not fit."),
mcq("C1-4", "Maria gave ______ for his birthday.", ["a football her little brother", "to her little brother a football", "a football for her little brother", "her little brother a football"], "D",
    "With 'give', the indirect object comes first without a preposition (gave her little brother a football) or after the object with 'to' (gave a football to her little brother)."),
mcq("C1-5", "You ______ to listen carefully to your teacher.", ["should", "ought", "had better", "must"], "B", "Only 'ought' is followed by 'to'; should, had better and must take the bare infinitive (should listen)."),
pv("C2-1", "His father always taught him not to ______ those people with less.", "look up to", "look down on", "look over", "look through", "B"),
pv("C2-2", "Stop complaining and ______ your work!", "get on with", "get over", "get away with", "get across", "A"),
pv("C2-3", "The boss wants you to ______ your figures for this month to him.", "hand out", "hand in", "hand down", "hand round", "B"),
dict(pv("CN2", "The meeting was ______ until next week because the chairperson was ill.", "put off", "put on", "put up with", "put across", "A"), real=False, new=True),
dict(pv("CN3", "She ______ smoking after her doctor warned her about her lungs.", "gave up", "gave in", "gave away", "gave out", "A"), real=False, new=True),
hom("C3-1", "The fish were biting, so we decided to stay longer and fish some more.", "fish"),
mcq("C3-2", "\"The charge on the credit card was charged to the wrong person.\" How are 'charge' and then 'charged' used?", HOM_OPTS, "A",
    "'The charge' names a thing (noun: an amount to pay); 'was charged' is an action (verb)."),
hom("C3-3", "She began to laugh, and I realized that it was the loudest laugh I'd ever heard.", "laugh", verb_first=True),
mcq("C3-4", "\"When I traded with Billy, I knew it was a good trade.\" How are 'traded' and then 'trade' used?", HOM_OPTS, "B",
    "'Traded' is an action (verb); 'a good trade' names a thing (noun: an exchange)."),
hom("C3-5", "I could smell that smell from across town!", "smell", verb_first=True),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Before writing, information passed by word of mouth, which was unreliable", 3),
                 ("Cave paintings were the first written language; later Chinese characters, Egyptian hieroglyphs and, after long development, the alphabet", 4),
                 ("Writing tools depended on materials: reed pens on clay tablets, reed pens with ink on parchment and papyrus; then quill and nibbed pens", 4),
                 ("Fountain pens (1880s) held ink but could leak; this led to Biro's ballpoint pen, now used everywhere", 3),
                 ("One paragraph, own words, within 100 words, correct language", 4)],
     model="""Title: From Spoken Word to Ballpoint Pen
Before writing existed, news passed by word of mouth, which was unreliable because messages got changed or lost. Cave people produced the first written language by painting pictures on cave walls; much later came Chinese characters, Egyptian hieroglyphs and, after long development, the alphabet. Writing tools depended on materials: reed pens on clay tablets in the Middle East, and reed pens with ink on parchment and papyrus in Egypt. Quill and nibbed pens were followed in the 1880s by fountain pens, which held ink but could leak. This weakness led to Biro's ballpoint pen, now used worldwide. (97 words)"""),
]
