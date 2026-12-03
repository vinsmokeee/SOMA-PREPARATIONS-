"""ME B.Ed. Paper II (English Language) for GENERAL GRADUATES (B.Ed. General / Primary and B.Ed. Secondary), BCSE 2012 -
real paper (PDF from the RCSC past-papers page: cover/instruction page + all 10 numbered pages present, text layer intact;
underlined words checked on the page images). In 2012 RCSC numbered it "Paper I: English for B.Ed General Graduates"; it is
loaded under the latest (2025) numbering and layout and ADDED to the paper's pattern: A essay (30, about 1000 words);
B comprehension 35; C grammar and language 15; D precis 20. Exam held 08 January 2013 (BCSE 2012; 3 hours + 15 minutes
reading). Passage: extract from Horatio Alger, Jr., Brave and Bold (the gold pencil case; Halbert Davis and Robert Rushton).
Precis: about 235 words on preaching and practice. Checked against the 2011 paper (me_bed2_general_2011.py): a different
paper (other passage, essays, grammar items and precis).
Layout changes to follow 2025 (same method as the 2014 module):
- The 2012 paper put Comprehension first (Section A) and Writing second (Section B); loaded as 2025's Section B
  (comprehension) and Section A (essay). Essays: the paper asked for about 800 words marked thought and content 15,
  communicative competence 10, style and presentation 5; loaded with the 2025 instruction (about 1000 words; 15/10/5).
  The paper offered three topics (2025: two) - two real topics + one new one loaded (see replaced items).
- Comprehension: 2012 had Q 1 = 15 MCQs (15) + Q 2 = five short questions (2+2+2, 5, 5, 2, 2 = 20) = 35. All real items
  are kept and grouped into 5-mark parts (one 5-mark MCQ part + six 5-mark parts, as 2014):
  B0 = MCQs 1-5, B1 = MCQs 6-10, B2 = MCQs 11-15 (each 5 x 1); B3 = Q2-(i) (Halbert and Robert contrasted, 6 -> 5);
  B4 = Q2-(ii) (5); B5 = Q2-(iii) (5); B6 = Q2-(iv) + Q2-(v) (gift and why + two meanings of 'engaged', 2 + 2 -> 2 + 3).
- Section C: Q 1 (MCQ) loaded as printed; Q 2 (write a suitable preposition) asked as 4-option MCQs; Q 3 ("construct a
  sentence using each word in its exact form": except, accept, alter, altar, alternate) asked as 4-option MCQs - choose
  the sentence that uses the word correctly (2014 method), since 2025 Section C is 15 MCQs.
- Precis: the paper asked for not more than 80 words ("or one third of the length") of a 235-word extract; 2025 asks for
  150 words of a longer text. The 80-word limit is kept; marks are the 2025 20; a short title is asked as in 2025.
Replaced by new questions of the same kind (marked new):
- B Q1 (vi) "dressed with more pretension than taste" best illustrates (A) pride and prejudice (B) a lack of understanding
  (C) a wealthy character (D) a miserly character: (A) and (C) are both arguable, none says vanity/ showiness -> new item 6.
- B Q1 (xii) Hester Paine can be described as (A) very attractive (B) well mannered and sensible (C) pure heart (D) in love
  with the factory boy: (A), (B) and (C) are all supported by the passage -> new item 12.
- B Q1 (xiv) "superintendent" describes (A) an officer (C) a supervisor (D) someone in charge: (C) and (D) are both
  correct (Merriam-Webster "superintendent" https://www.merriam-webster.com/dictionary/superintendent) -> new item 14.
- A essay 3 "Sherig Century has been celebrated with great fervor all over the country in varied ways. Did you feel you
  were a part of the celebrations?" - out of date (the Sherig Century was observed from 2 May 2012 to 21 February 2013;
  today's candidates were young children then; BBS https://www.bbs.bt/12373/ ; The Bhutanese "Sherig Century
  celebrations launched on Teachers' Day" https://thebhutanese.bt/?p=1581) -> new essay NE3 on a century of modern
  education in Bhutan (no founding date is stated: sources give 1912, 1913 or 1914 for the first school in Haa).
  The same Sherig Century topic is also printed in the 2012 English for Dzongkha Graduates paper.
- C Q2 (ii) "I have no ______ to your proposal." - the blank stands where a noun ('objection') belongs, not a preposition,
  so the item cannot be answered as directed -> new item CN1 (preposition after 'objection').
Kept with a note for the editor:
- B Q1 (ix) key (B) "Miss Paine was an exceptionally beautiful lady" rests on "the reigning belle among the girls of her
  age"; (D) is the trap (the professor's speech only seemed emotional - it was a set form). FLAG: confirm.
- C Q1 (iii) "A dog alive is better than a dead lion" (cf. Ecclesiastes 9:4, "a living dog is better than a dead lion") -
  key (B) "Something is better than nothing" is the only option close to the proverb's meaning (being alive, however
  humble, is better than being great but dead). FLAG: the option is loose; confirm.
- C Q1 (v) "even if he were not among those ..." - key (C); 'even though' introduces a real fact and does not take 'were'.
Repeats: none. No stem, essay theme, passage or precis matches a live B.Ed. English item (bedstems.json, 2014-2025, both
groups) or the 2011 paper. Closest: essay 1 (teaching about discipline must develop the students' minds) vs 2014 (responses
to student problems rest on outdated assumptions about discipline) and 2020 (discipline - teachers' or parents' job): other
questions, kept; Section C Q3 'except/accept' sentence vs 2015 C1-4 "(accept, except) his invitation" - other task, kept.
Text repairs: non-standard hyphens in "self-possession", "well-to-do"; closing quotation mark after "telling the truth."
The passage keeps the paper's footnote numbers [1]-[4] (the questions refer to them).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2023.py"))

BATCH = "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1"
GROUP_TAG = "bedgen2012"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-general-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the excerpt given below carefully and answer the questions that follow. Use your own words in your answers as far as possible.\n\n" + """from Brave and Bold - by Horatio Alger, Jr.

There was a thumping of feet, mingled with a clapping of hands, as the professor closed his speech, and a moment later a boy of sixteen, occupying one of the front seats, rose, and, advancing with easy self-possession, drew from his pocket a gold pencil case, containing a pencil and pen, and spoke as follows:

"Professor Granville, the members of your writing class, desirous of testifying their appreciation of your services as teacher, have contributed to buy this gold pencil case, which, in their name, I have great pleasure in presenting to you. Will you receive it with our best wishes for your continued success as a teacher of penmanship?" With these words, he handed the pencil case to the professor and returned to his seat.

The applause that ensued was terrific, causing the dust to rise from the floor where it had lain undisturbed till the violent attack of two hundred feet raised it in clouds, through which the figure of the professor was still visible, with his right arm again extended.

"Ladies and gentlemen," he commenced, "I cannot give fitting utterance to the emotions that fill my heart at this most unexpected tribute of regard and mark of appreciation of my humble services. Believe me, I shall always cherish it as a most valued possession, and the sight of it will recall the pleasant, and, I hope, profitable hours which we have passed together this winter. To you, in particular, Mr. Rushton, I express my thanks for the touching and eloquent manner in which you have made the presentation, and, in parting with you all, I echo your own good wishes, and shall hope that you may be favored with an abundant measure of health and prosperity."

This speech was also vociferously applauded. It was generally considered impromptu, but was, in truth, as stereotyped as the other. Professor Granville had on previous occasions been the recipient of similar testimonials, and he had found it convenient to have a set form of acknowledgment. He was wise in this, for it is a hard thing on the spur of the moment suitably to offer thanks for an unexpected gift.

"The professor made a bully[1] speech," said more than one after the exercises were over.
"So did Bob Rushton," said Edward Kent.
"I didn't see anything extraordinary in what he said," sneered Halbert Davis. "It seemed to me very commonplace."
"Perhaps you could do better yourself, Halbert," said Kent.
"Probably I could," said Halbert, haughtily.
"Why didn't you volunteer, then?"
"I didn't care to have anything to do with it," returned Halbert, scornfully.
"That's lucky," remarked Edward, "as there was no chance of your getting appointed."
"Do you mean to insult me?" demanded Halbert, angrily.
"No, I was only telling the truth."

Halbert turned away, too disgusted to make any reply. He was a boy of sixteen, of slender form and sallow[2] complexion, dressed with more pretension than taste. Probably there was no boy present whose suit was of such fine material as his. But something more than fine clothes is needed to give a fine appearance, and Halbert's mean and insignificant features were far from rendering him attractive, and despite the testimony of his glass, Halbert considered himself a young man of distinguished appearance, and was utterly blind to his personal defects.

What contributed to feed his vanity was his position as the son of the richest man in Millville. Indeed, his father was superintendent[3], and part owner, of the great brick factory on the banks of the river, in which hundreds found employment.

Halbert found plenty to fawn upon him, and was in the habit of strutting about the village, swinging a light cane, neither a useful nor an ornamental member of the community.

After his brief altercation with Edward Kent, he drew on a pair of kid gloves, and looked about the room for Hester Paine, the lawyer's daughter, the reigning belle among the girls of her age in Millville. The fact was that Halbert was rather smitten with Hester, and had made up his mind to escort her home on this particular evening, never doubting that his escort would be thankfully accepted. But he was not quick enough. Robert Rushton had already approached Hester, and said, "Miss Hester, will you allow me to see you home?" "I shall be very glad to have your company, Robert," said Hester.

Robert was a general favorite. He had a bright, attractive face, strong and resolute when there was occasion, frank and earnest at all times. His clothes were neat and clean, but of a coarse, mixed cloth, evidently of low price, suiting his circumstances, for he was poor, and his mother and himself depended mainly upon his earnings in the factory for the necessaries of life.

Hester Paine, being the daughter of a well-to-do lawyer, belonged to the village aristocracy, and so far as worldly wealth was concerned, was far above Robert Rushton. But such considerations never entered her mind, as she frankly, and with real pleasure, accepted the escort of the poor factory boy.

Scarcely had she done so when Halbert Davis approached, smoothing his kid gloves and pulling at his necktie. "Miss Hester," he said, consequentially, "I shall have great pleasure in escorting you home."
"Thank you," said Hester, "but I am engaged[4]."
"Engaged!" repeated Halbert. "And to whom?"
"Robert Rushton has kindly offered to take me home."
"Robert Rushton!" said Halbert, disdainfully. "Never mind. I will relieve him of his duty."
"Thank you, Halbert," said Robert, who was standing by, "I won't trouble you. I will see Miss Paine home."
"Your escort was accepted because you were the first to offer it," said Halbert.
"Miss Hester," said Robert, "I will resign in favor of Halbert, if you desire it."
"I don't desire it," said the young girl, promptly. "Come, Robert, I am ready if you are."
With a careless nod to Halbert, she took Robert's arm and left the schoolhouse.

Mortified and angry, Halbert looked after them, muttering, "I'll teach the factory boy a lesson. He'll be sorry for his impudence.\""""

PRECIS = """"To be good is noble but to teach others how to be good is nobler - and no trouble", said a well known writer. This may account for the great preponderance of preaching over practice. We do not mean the preaching which we get from the pulpit, but that which is given freely and without stint in the buses, in the streets and even in the homes of our land. Where is the parent who does not discover himself telling his child not to do just what he himself does regularly? How many people are there who are certain that they know just how to make a fortune, and who tell others so and they have never made anything save financial mistakes. The man who cannot find his way even to a modest competence knows just how to save the nation from all its economic ills. It is no trouble to preach, but it is considerable trouble to carry out what we preach. This is so true that the honest preacher preaches to himself even more than to his hearers in every season. Only the man who is striving to climb the loftiest heights knows just how difficult is the way. And so the man who climbs as he preaches will preach all the more earnestly and effectively, because he is trying to answer his own prayers and work out his own salvation."""

G = "me-bed-2-bedgen2012-cp"
C, M = "passage", "mcq"
mcq = _h["mcq"]
MCQ_HEAD = "Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)\n"

def cq(pos, stem, kp, model):
    return dict(key=f"B{pos}", real=True, type=C, marks=5, topic="Comprehension", group=G, pos=pos + 1, stem=stem + " (5 marks)", key_points=kp, model=model)

def blk(pos, stem, kp, model):  # a block of five 1-mark MCQs (the marks are already in MCQ_HEAD)
    return dict(key=f"B{pos}", real=True, type=C, marks=5, topic="Comprehension", group=G, pos=pos + 1, stem=stem, key_points=kp, model=model)

def prep(key, sent, opts, ans, exp):
    return mcq(key, "Choose the preposition that best fills the blank: " + sent, opts, ans, exp)

def use(key, word, opts, ans, exp):
    return mcq(key, f"In which sentence is the word '{word}' used correctly (in its exact form)?", opts, ans, exp)

ESSAY = _h["ESSAY"]

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Any teaching concerning discipline must be geared towards the development of mind of the students. How true is this for you as a teacher graduate?",
     key_points=[("Introduction: discipline understood as self-discipline - a habit of mind (self-control, responsibility, judgement), not mere obedience; clear stand", 5),
                 ("Why discipline must develop the mind: rules obeyed out of fear last only while the teacher watches; understanding reasons builds inner control, values and decision-making; links to GNH values and character education", 8),
                 ("How I will do it as a teacher: explain reasons for rules, involve students in making them, reflection and restorative talks after mistakes, logical consequences, praise for responsible choices, counselling, role-modelling", 9),
                 ("Limits/ balance: some firm external rules and consequences are still needed, especially for safety and for younger learners", 4),
                 ("Conclusion", 4)],
     model="""Outline (1000-word essay):
Introduction - Discipline comes from the same root as 'disciple' - a learner. True discipline is not silence and obedience in front of the teacher but self-discipline: the ability to control oneself, act responsibly and make good choices when no one is watching. I strongly agree that teaching about discipline must develop the students' minds.
Why - Rules enforced only through fear or punishment work only while the teacher is present; students learn to avoid being caught, not to behave well. When students understand why honesty, punctuality, respect and care for others matter, the values become their own. Such inner discipline helps them in studies, work and citizenship, and fits Bhutan's aim of educating the whole child (GNH-infused education, values education).
How I will practise it - Explain the reason behind every class rule and let students help make them; hold class meetings to solve problems; when a student misbehaves, talk privately, help him or her reflect on the effect of the action and make amends (restorative approach); use logical consequences rather than humiliation; praise responsible behaviour; give responsibilities such as class captain or cleaning roster; work with counsellors and parents; above all, model punctuality, fairness and self-control myself.
Balance - Developing the mind takes time. Clear limits and consistent consequences are still needed, especially for safety and with younger children; the aim is that external control gradually gives way to self-control.
Conclusion - A disciplined mind is one of the most valuable things a school can give. As a new teacher I will aim for students who behave well because they understand and believe in it, not because they fear me."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "It is often said that teachers are there in the schools solely for the students. What does this mean to you as a teacher?",
     key_points=[("Introduction: meaning of the statement - the student's learning and wellbeing are the purpose of the teacher's work; stand", 4),
                 ("What it means in practice: preparing lessons well, caring for every learner (slow, gifted, disadvantaged, with disabilities), fair assessment and feedback, guidance and counselling, safety and wellbeing", 9),
                 ("Professional conduct: punctuality, honesty, no favouritism, ethical boundaries, putting students before personal convenience or gain", 6),
                 ("Balance: teachers also serve parents, community and nation, and must care for their own growth and wellbeing in order to serve students well", 6),
                 ("Conclusion: personal commitment", 5)],
     model="""Outline (1000-word essay):
Introduction - Schools exist because of students; without them there would be no need for teachers. To me the statement means that every decision I make as a teacher should be judged by one question: does it help my students learn and grow?
In the classroom - Plan and prepare lessons carefully; use methods that suit different learners; give extra time to slow learners and challenges to quick ones; include students with disabilities and those from poor or distant homes; assess fairly and give useful feedback.
Beyond the classroom - Know my students as people; guide and counsel them; keep them safe from bullying and abuse; take part in games, clubs and community service with them; work with parents.
Professional conduct - Be punctual and present; never favour some students; never exploit them for private tuition or personal gain; keep professional boundaries; set an example of honesty and hard work.
The other side - Teachers also serve the school, the community and the nation; they have duties to colleagues and to their own families. A tired, stressed teacher cannot serve students well, so continuing professional development and wellbeing are part of serving students too.
Conclusion - Being 'there solely for the students' does not mean having no other life; it means that students come first in my professional life. I accept that responsibility with pride."""),
dict(key="NE3", real=False, new=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Modern education in Bhutan is now more than a hundred years old. In your view, what have been its greatest achievements, and what must teachers of your generation do to shape the next century of Bhutanese education?",
     key_points=[("Introduction: from a few schools early in the twentieth century to a nationwide system; the role of education in national development; clear stand", 4),
                 ("Achievements: access (schools, free basic education, high enrolment, literacy), trained Bhutanese teachers and civil servants, higher education (colleges, RUB), girls' education, inclusion, values/ GNH-infused education", 9),
                 ("Remaining challenges: quality and learning outcomes, relevance and graduate unemployment, rural-urban gaps, teacher attrition, technology, wellbeing and values of youth", 7),
                 ("What new teachers must do: lifelong learning, learner-centred and competency-based teaching, using technology wisely, caring for every child, upholding values, serving in remote schools", 6),
                 ("Conclusion", 4)],
     model="""Outline (1000-word essay):
Introduction - Modern, Western-style schooling began in Bhutan early in the twentieth century with a handful of schools; today almost every child can attend school. Education has been the foundation of Bhutan's development, and the next century depends on today's teachers.
Achievements - Access: schools in every dzongkhag, free basic education, community and central schools, near-universal primary enrolment and rising literacy. People: Bhutanese teachers, doctors, engineers and civil servants trained at home and abroad. Higher education: colleges of the Royal University of Bhutan and others. Equity: more girls in school, special educational needs programmes, non-formal education for adults. Values: Dzongkha and culture in the curriculum and GNH-infused education.
Challenges - Learning outcomes are uneven; much learning is still by rote; graduates face unemployment and skills mismatch; rural schools lack facilities and teachers; experienced teachers have left the profession; technology brings both opportunities and distractions; youth face drugs, mental-health problems and loss of values.
What my generation must do - Keep learning and improving our practice; make classrooms learner-centred, practical and focused on competencies and critical thinking; use ICT wisely; care for every child, including the slow, the gifted and those with disabilities; be ready to serve in remote schools; model the values we teach; work with parents and communities.
Conclusion - The first century gave Bhutan schools and an educated people; the next must give every child quality learning, relevant skills and strong values. Teachers will decide whether that happens."""),
blk(0, PASSAGE + "\n\nQuestion I (Questions 1-5). " + MCQ_HEAD + """1. The excerpt given above deals mainly with:
(A) wealth (B) contrasting characters (C) love (D) none of the above
2. The person who just finished his speech is:
(A) a teacher of writing (B) a professor in the university (C) a retired teacher (D) a teacher
3. Professor Granville wished his students:
(A) profitable hours (B) health and wealth (C) fitting emotional utterances (D) a lot of appreciations
4. In the excerpt, the word numbered [1] (bully) means:
(A) useless (B) excellent (C) good (D) average
5. "Professor Granville had on previous occasions been the recipient of similar testimonials..." The extract above informs the readers about:
(A) the Professor's services (B) the Professor's retirement (C) the Professor's abilities (D) previous gifts of appreciation from his students""",
   [("1 (B)", 1), ("2 (A)", 1), ("3 (B)", 1), ("4 (B)", 1), ("5 (D)", 1)],
   "1 (B)  2 (A)  3 (B)  4 (B)  5 (D)\n1: the excerpt sets Halbert (rich, vain, mean) against Robert (poor, frank, liked). 2: Professor Granville teaches the writing (penmanship) class - (D) is true but less exact. 3: he wished them 'an abundant measure of health and prosperity'. 4: 'bully' as an old informal adjective means excellent, first-rate. 5: 'testimonials' here are gifts given as tokens of appreciation; he had received such gifts before."),
blk(1, "Question I (Questions 6-10), on the excerpt from Brave and Bold above. " + MCQ_HEAD + """6. (New question) "... dressed with more pretension than taste." This phrase tells us that Halbert's clothes were:
(A) cheap but neat and clean (B) expensive and showy, but not chosen with good taste (C) simple and elegant (D) old and worn out
7. "... through which the figure of the professor was still visible, with his right arm again extended." In this extract, the professor had his arm extended again because:
(A) he wanted to silence the crowd (B) the dust was disturbing him (C) he was about to speak again (D) he was simply overwhelmed
8. Miss Paine accepted the escort of the poor factory boy because:
(A) she was genuine in her thoughts (B) she loved the factory boy (C) she hated Halbert (D) she had no choice
9. Which of the following statements is true according to the excerpt?
(A) Robert was an aristocrat. (B) Miss Paine was an exceptionally beautiful lady. (C) Halbert was very rich and kind. (D) Professor Granville was very emotional receiving the unexpected gift of appreciation.
10. Which of the following statements is not true according to the excerpt?
(A) Professor Granville was a successful teacher of writing. (B) The applause raised a lot of dust. (C) Miss Paine and Robert were engaged and to be married soon. (D) Halbert belonged to a rich family in Millville.""",
   [("6 (B)", 1), ("7 (C)", 1), ("8 (A)", 1), ("9 (B)", 1), ("10 (C)", 1)],
   "6 (B)  7 (C)  8 (A)  9 (B)  10 (C)\n6: 'pretension' = trying to look more important or elegant than one is; his suit was of the finest material, but showy rather than tasteful. 7: the raised arm is the speaker's gesture - he was about to make his speech of thanks. 8: wealth 'never entered her mind'; she accepted 'frankly, and with real pleasure' - she was sincere. 9: she was 'the reigning belle' (the most admired beauty) among the girls of her age; (D) is wrong because his speech was a set form, not real emotion. 10: 'engaged' only meant she had already accepted Robert's offer to walk her home."),
blk(2, "Question I (Questions 11-15), on the excerpt from Brave and Bold above. " + MCQ_HEAD + """11. In the excerpt, the word numbered [2] (sallow) refers to:
(A) Halbert's character (B) Halbert's look (C) Halbert's pretensions (D) Halbert's social status
12. (New question) Why did Hester refuse Halbert's offer to escort her home?
(A) Her father had forbidden it. (B) She had already accepted Robert's offer and did not wish to change. (C) Halbert had insulted her earlier. (D) She wanted to walk home alone.
13. "This speech was also vociferously applauded." The underlined word (vociferously) means:
(A) appreciated (B) appreciated and acknowledged (C) appreciated thunderously (D) appreciated quietly and meaningfully
14. (New question) According to the excerpt, what was Halbert's father's position in Millville?
(A) He was the village lawyer. (B) He was superintendent and part owner of the great brick factory. (C) He was a teacher of penmanship. (D) He was a worker in the factory.
15. "... after his brief altercation with Edward..." In the above statement taken from the excerpt, the underlined word (altercation) means:
(A) argument (B) anger (C) alternative (D) annoyance""",
   [("11 (B)", 1), ("12 (B)", 1), ("13 (C)", 1), ("14 (B)", 1), ("15 (A)", 1)],
   "11 (B)  12 (B)  13 (C)  14 (B)  15 (A)\n11: 'sallow' describes an unhealthy yellowish complexion - his looks. 12: she had already said yes to Robert and told Halbert she did not want Robert to give way. 13: 'vociferously' = loudly, noisily. 14: 'his father was superintendent, and part owner, of the great brick factory'; the lawyer is Hester's father. 15: an 'altercation' is a noisy argument or quarrel."),
cq(3, "Question II. 1. The author of the excerpt sets up a contrast between two young men - Halbert and Robert. Identify their differences with reference to their physique (appearance), background and character.",
   [("Physique/ appearance: Halbert slender, sallow, mean and insignificant features, showily dressed; Robert bright, attractive face, neat clean clothes of cheap coarse cloth", 1.5),
    ("Background: Halbert the son of the richest man in Millville (father superintendent and part owner of the brick factory); Robert poor, works in the factory to support his mother", 1.5),
    ("Character: Halbert vain, haughty, scornful, jealous and spiteful, idle; Robert frank, earnest, resolute, courteous, generally liked", 2)],
   "Physique: Halbert is slender, with a sallow complexion and mean, unattractive features, though he dresses in the finest, showiest clothes; Robert has a bright, attractive, resolute face and wears neat, clean but cheap, coarse clothes. Background: Halbert is the son of the richest man in Millville, whose father runs and partly owns the brick factory; Robert is poor, and he and his mother live mainly on his wages from the factory. Character: Halbert is vain, haughty, scornful and spiteful (he sneers at Robert's speech and threatens to 'teach the factory boy a lesson'), and is of no use to the community; Robert is frank, earnest, polite and generous (he offers to give way to Halbert) and is a general favourite."),
cq(4, "Question II. 2. By setting up the contrast, what does the author seem to say about wealth?",
   [("Wealth does not make a person admirable or attractive - fine clothes cannot give a fine appearance", 1.5),
    ("Wealth can feed vanity, arrogance and idleness (Halbert), while the poor Robert is hard-working and good", 1.5),
    ("People of good sense (Hester, the class) value character, not money; worth comes from character and conduct", 2)],
   "The author suggests that wealth does not make a person worthy, attractive or respected. Halbert has everything money can buy - the finest suit, kid gloves, a cane, a rich father - yet 'something more than fine clothes is needed to give a fine appearance': his wealth only feeds his vanity, arrogance and idleness, and he is 'neither a useful nor an ornamental member of the community'. Robert is poor and dressed in cheap cloth, but he is honest, hard-working and kind, and everyone likes him. Hester, though rich herself, never thinks of money and prefers Robert. The author's message is that true worth lies in character and conduct, not in wealth or social position."),
cq(5, "Question II. 3. How many speeches did Professor Granville make according to the excerpt? Give instances from the excerpt.",
   [("Two speeches", 1),
    ("First: the speech he had just closed at the start ('as the professor closed his speech') - his parting speech to the writing class, followed by applause", 2),
    ("Second: his speech of thanks on receiving the gold pencil case ('Ladies and gentlemen... I cannot give fitting utterance...'), 'also vociferously applauded'; arm 'again extended' shows it was his second", 2)],
   "Professor Granville made two speeches. The first had just ended when the excerpt begins: 'as the professor closed his speech' there was a thumping of feet and clapping of hands - this was his closing speech to the writing class at the end of the winter. The second was his speech of thanks after Robert Rushton presented the gold pencil case: 'Ladies and gentlemen, I cannot give fitting utterance to the emotions that fill my heart...'. The words 'with his right arm again extended' and 'This speech was also vociferously applauded' show that it was his second speech; it seemed impromptu but was a set form he had used before."),
cq(6, "Question II. 4. (a) What was gifted to Professor Granville and why? (b) The word engaged [4] in the excerpt can have more than one meaning. State two meanings of the word in two sentences of your own. (2 + 3 marks)",
   [("(a) A gold pencil case containing a pencil and pen, from the members of his writing class, to show their appreciation of his services as their teacher of penmanship", 2),
    ("(b) Meaning in the excerpt: already promised/ booked (she had accepted Robert's escort) - with a correct own sentence", 1.5),
    ("(b) Another meaning: having formally agreed to marry, or busy/ occupied (e.g. a telephone line), or involved/ employed - with a correct own sentence", 1.5)],
   "(a) He was given a gold pencil case containing a pencil and a pen. The members of his writing class bought it with their own contributions to show their appreciation of his services as their teacher of penmanship, as the class was ending. (b) 1. Already promised or booked: 'I cannot come to your party on Saturday because I am already engaged for that evening.' (This is Hester's meaning.) 2. Having formally agreed to marry someone: 'Dorji and Pema got engaged last month and will marry in spring.' (Other accepted meanings: busy or occupied - 'The line is engaged'; involved in - 'She is engaged in research'.)"),
mcq("C1-1", "\"Hitler's army marched down the streets of Germany.\" The word 'army' is an example of:", ["abstract noun", "collective noun", "proper noun", "common noun"], "B", "'Army' names a group of soldiers treated as one unit - a collective noun."),
mcq("C1-2", "\"As faithful as a dog...\" In English this is:", ["a metaphor", "an idiom", "a simile", "an exaggeration"], "C", "A comparison using 'as ... as' or 'like' is a simile."),
mcq("C1-3", "\"A dog alive is better than a dead lion\" means:", ["A dog is better as a domestic animal.", "Something is better than nothing.", "A dead lion is useless.", "A live lion would be more useful."], "B", "The proverb (cf. 'a living dog is better than a dead lion') says that being alive, however humble, is better than being great but dead - a small thing you have is worth more than a great thing you have lost; of the options, 'something is better than nothing' is closest."),
mcq("C1-4", "Choose the correct word: \"This is a matter ______ little importance.\"", ["with", "in", "of", "for"], "C", "'A matter of (little/ great) importance' - 'of' introduces the quality."),
mcq("C1-5", "Choose the correct words: \"Now I will not forgive him ______ he were not among those who cheated me.\"", ["even though", "as though", "even if", "if ever"], "C", "'Even if' introduces an imagined condition and takes the subjunctive 'were': even supposing he were not among them, I would not forgive him. 'Even though' introduces a fact and would need 'was'."),
prep("C2-1", "\"He has been waiting ______ 6 o'clock.\"", ["since", "for", "by", "at"], "A", "With the present perfect (continuous), a point in time takes 'since'; 'for' is used with a length of time (for two hours)."),
mcq("CN1", "Choose the preposition that best fills the blank: \"The villagers had no objection ______ the new farm road passing through their fields.\"", ["to", "with", "for", "at"], "A", "The noun 'objection' (and the verb 'object') takes 'to': 'no objection to the new road'.", real=False),
prep("C2-3", "\"Dorji goes to the Lhakhang ______ auspicious days.\"", ["on", "in", "at", "by"], "A", "Days and dates take 'on' (on Sundays, on auspicious days)."),
prep("C2-4", "\"They killed the mad dog ______ a gun.\"", ["with", "by", "from", "through"], "A", "The instrument used to do something takes 'with' (cut with a knife, killed with a gun)."),
prep("C2-5", "\"The rat fell ______ the bath tub.\"", ["into", "at", "with", "since"], "A", "Movement from outside to inside something takes 'into'."),
use("C3-1", "except", ["Everyone came to the picnic except Dorji.", "Please except my apology for being late.", "She excepted the job offer at once.", "We except the guests to arrive by noon."], "A", "'Except' means 'apart from, not including'. (B) and (C) need 'accept/ accepted' (to receive or agree to); (D) needs 'expect'."),
use("C3-2", "accept", ["All the shops accept the bakery were closed.", "I gladly accept your invitation to the wedding.", "Nobody came accept the principal.", "Everyone passed accept Pema."], "B", "'Accept' is a verb meaning to receive or agree to something; the other sentences need 'except' (apart from)."),
use("C3-3", "alter", ["The tailor will alter the sleeves of my gho.", "Butter lamps were lit on the alter.", "The couple stood before the alter.", "The monk bowed before the alter in the lhakhang."], "A", "'Alter' is a verb meaning to change; the other sentences need 'altar' (the raised place for offerings)."),
use("C3-4", "altar", ["Please altar the plan before the meeting.", "Nothing can altar his decision.", "Fresh water bowls were offered on the altar of the lhakhang.", "The tailor will altar my kira."], "C", "An 'altar' is the raised table or shrine for offerings and worship; the others need the verb 'alter' (change)."),
use("C3-5", "alternate", ["The two teams practise on alternate Saturdays.", "We meet alternate on Mondays and Thursdays.", "The new road will alternate the old bridge.", "He alternate between hope and fear yesterday."], "A", "'Alternate' (adjective) = every other one, e.g. every second Saturday. (B) needs the adverb 'alternately'; (C) means 'replace', not 'alternate'; (D) needs the past tense 'alternated'."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Given below is an extract of approximately 235 words. Read it carefully and write a précis in not more than 80 words (about one third of the extract): in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2),
                 ("Teaching others to be good is easy, so preaching far outweighs practice - not from the pulpit but everywhere in daily life", 4),
                 ("Examples: parents forbid children what they themselves do; people who have failed advise others on making fortunes or saving the economy", 4),
                 ("Preaching is easy, practising is hard; the honest preacher preaches to himself; only one who strives knows the difficulty, and he who practises what he preaches preaches more earnestly and effectively", 6),
                 ("One paragraph, own words, within 80 words, correct language", 4)],
     model="""Title: Practise What You Preach
Since teaching others to be good costs nothing, people everywhere preach far more than they practise. Parents forbid children what they themselves do, and people who have failed with money confidently advise others how to grow rich or save the nation. Preaching is easy; living by it is hard. The honest preacher therefore addresses himself first, and only one who strives to practise his own advice knows its difficulty and preaches it sincerely and effectively. (about 75 words)"""),
]
