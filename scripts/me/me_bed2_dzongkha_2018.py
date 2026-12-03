"""ME B.Ed. Paper II (English Language) for DZONGKHA GRADUATES, BCSE 2018 - real paper (PDF from the RCSC past-papers page,
sent for the B.Ed. older-years round, 3 Dec 2026). Exam held 5 October 2018. In 2018 RCSC numbered this paper
"Paper I: English for B.Ed. Dzongkha Graduates"; it is loaded under the latest (2025) numbering and layout and ADDED to the
paper's pattern: A essay any 1 of 3 (30, about 800 words); B comprehension - Q I 15 MCQ (15) + Q II 4 x 5 (20) = 35;
C language and grammar 15 (Q I MCQ, Q II phrasal verbs, Q III homonyms - asked as 4-option MCQs as in 2025); D precis 20.
Passage: Nick Butler, Financial Times, September 2018 (on Tesla and China's electric-vehicle industry).
Re-layout to the 2025 marks:
- B Q II was printed as five questions 2 + 4 + 6 + 4 + 4 = 20. Q1 and Q2 (EV growth in China and its benefits) are joined
  into one 5-mark question, Q3 is re-marked 6 -> 5 and Q4, Q5 4 -> 5, so Q II is 4 x 5 as in 2025.
- D precis: printed limit "120 words or one third of the extract", no title asked; set to the 2025 layout (one paragraph,
  not more than 100 words, short title).
- C Q III asked students to underline the nouns and circle the verbs; asked as 2025-style homonym MCQs (items 2 and 5 name
  the two uses exactly, because 'tear up'/'tears' and 'hunting'/'hunt'/'hunt' would make "first and second time" unclear).
Replaced by new questions of the same kind (marked new):
- A Q3 (the essay was tied to 2018: "2018 marks the ten year anniversary of Bhutan's foray into democracy ... better off now
  than it was a decade ago") -> NE3, the same democracy question without the dated wording. Facts checked: first National
  Assembly elections 24 March 2008; Constitution adopted 18 July 2008 (Wikipedia, "Bhutanese democracy",
  https://en.wikipedia.org/wiki/Bhutanese_democracy ; Constitute Project, "Bhutan 2008",
  https://www.constituteproject.org/constitution/Bhutan_2008?lang=en).
- B Q I 11 ((c) China's lack of political freedom and (d) improvement of living standards are both defensible) -> new item 11.
- B Q I 13 (whether Nio is "performing well" is arguable: its shares jumped 76% but it is loss-making and raised only half
  its target) -> new item 13.
- C Q I-3 ("heading towards the shore" and "heading for the shore" are both correct) -> CN1.
Kept as printed: B Q I 8 spells the word "miniscule" (the passage has "minuscule").
Repeats: none (checked against the live B.Ed. stems and the 2020/2019 papers of this round).
Phrasal-verb items keep the paper's two choices and add two distractors.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2023.py"))

BATCH = "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1"
GROUP_TAG = "beddzo2018"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-dzongkha-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the passage below and answer the questions that follow. (Source: Nick Butler, Financial Times, September 2018.)\n\n" + """Is the future of electric vehicles (EV) damaged by the chaos surrounding Tesla? Absolutely not. Whether the company survives in its present form or not is irrelevant. The future of EVs will not be determined by anything that happens in California but by decisions being taken 6,000 miles away in Beijing.

This has not been a great summer for Tesla chief Elon Musk. Production problems have delayed development of the model S car. This has added to costs and stretched the company's finances. An attempt by Mr Musk to become involved in the rescue of young footballers trapped in caves in Thailand resulted in him heaping unsubstantiated abuse on one of the rescuers.

For a few weeks it seemed Mr Musk was going to take the company private, and for an even shorter period it was suggested that the Saudi Arabian Public Investment Fund would be the unlikely source of cash.

Tesla has survived the season but has as many financial problems as ever and confidence in Mr Musk among investors, and indeed his own board of directors, is much diminished. The shares have fallen more than 20 per cent in the past 12 months.

Meanwhile, the EV business goes from strength to strength - not in the US, but in China.

There are some 3m electric vehicles worldwide, about two-thirds of which are made and used in China. Production of electric and other non-petrol vehicles in China rose to 500,000 in the first half of this year. So far this makes no more than a tiny dent in the global market for cars and light vans of some 1.1bn vehicles.

The next step is crucial. Having created a viable commercial operation with functional and efficient cars, will the Chinese government now mandate their use? Consumer goods have become an important part of the political settlement in China: instead of democracy and freedom of speech, the promise is of ever higher living standards defined by improvements in housing and access to cars and other goods.

As China has become more prosperous, car ownership has boomed and is now within the reach of the growing middle class, with possession rising from barely 20 per 1,000 of the population at the turn of the century to more than 100 per 1,000. New vehicle licences are running at more than 1.5m a month. This has contributed both to pollution and the growing volumes of oil imports, which have risen to almost 9m barrels a day. Demand continues to grow; car ownership per head is still only one quarter of the European average.

EVs offer a practical answer. They are cleaner (although as 80 per cent of China's electricity still comes from coal, that rather reduces their positive impact) and they can reduce oil demand. Even more important, they have the potential to become a new source of employment and export earnings for the country.

The initial public offering of China's Nio, ahead of its New York listing, will have been watched with interest by the hundreds of other EV start-ups in the country. The loss-making group, backed by Tencent, raised just over half its $1.8bn target, but its shares then jumped 76 per cent on the first day of trading.

The key to sustainable rapid growth for EVs lies in compulsion. If, for instance, China insisted that a quarter of new licences be given to EVs over the next five years, some 25m to 30m would be added to the global total. To speed up the pace of change, older vehicles running on internal combustion engines could be taxed or regulated out of existence. And in some cities licences could be restricted to EVs alone.

This is no fantasy. Several big cities across China are experimenting with incentives and restrictions to force EV take-up.

Having created a huge industry, and no doubt reduced unit costs, there would then be no barrier to exports - starting in Asia and perhaps extending into Africa and Latin America, with Chinese companies managing local production.

This industry would be reinforced by the strength of China's battery sector, which supplies the majority of all battery production and is a leader in the technology involved. On current plans, its production will soon outstrip the combined total of the rest of the world by a factor of three. No doubt EVs will be manufactured in the US and a few European countries. Tesla deserves the chance to recover under new management. In Europe, the UK and Germany in particular have the potential to combine the strengths of academic research with those of the car industry. Overall, however, any significant shift to EVs will be led by China, with technology backed by the full power of government.

The impact of all this on the oil market is minuscule, at present. But energy companies should avoid complacency in relying on ever-growing sales of oil and gas to China to sustain the global market. An energy transition with Chinese characteristics is already under way.

The writer is visiting professor and chair of the King's Policy Institute at King's College London"""

PRECIS = """The term "innovative education" has been presented to scientific community by American pedagogue James Botkin about twenty years ago and received numerous and rather controversial response, for it suggested complete and irreversible revision of the principles traditional educational theories consider to be axiomatic.

To begin with, while traditional education considers the main value of educational process to be the knowledge transferred to the student, Botkin's innovative education presents the knowledge as a means rather than an end, at the same time orienting at the development of the student's personality through knowledge. It is less concerned with controlling the educational process, trying to create circumstances in which the student would establish his or her own goals and achieve them, while transforming his or her own self and self-regulating the studying process.

Traditional education represents in itself more or less stable structure, without undergoing dramatic differences in the course of years. The accumulation of knowledge goes on, of course, but only in the subjects where it is impossible to avoid, for example, history and literature, which are being expanded all the time. Curriculum for exact sciences, like physics or mathematics may not change for decades. Botkin offers another decision, which presupposes that educational system is dynamic, ever-changing structure that is being regrouped and renewed constantly, with new programs and educational disciplines appearing all the time.

As opposed to reproductive nature of traditional education (the student perceives information and reproduces it), innovative education is supposed to be only and specifically creative process. It should teach students to create text irrespectively of its subject, understand information even if it has never been perceived by the student yet solve any problems by means of independent thinking rather than applying pre-existing, memorized solutions.

It also cancels the long-lasting tradition of relationship "teacher-student" as "superior-inferior", making both the teacher and the student equal participants of educational process, who work on one and the same task in cooperation, rather than submission. Any kind of outside control is supposed to be harmful for the process and, therefore, abolished, with its place taken by self-control, mutual control and coordination.

Of course, the self-sufficient system of education based on equality of teacher and student may look really alluring, but all the same, it is more of a utopia than reality. Botkin idealizes children and thinks that it is possible to create such system; reality would most likely say "no"."""

G = "me-bed-2-beddzo2018-cp"
C, M = "passage", "mcq"
mcq, pv, hom = _h["mcq"], _h["pv"], _h["hom"]
ESSAY = _h["ESSAY"]

def cq(pos, stem, kp, model, marks=5):
    return dict(key=f"B{pos}", real=True, type=C, marks=marks, topic="Comprehension", group=G, pos=pos + 1, stem=stem + f" ({marks} marks)", key_points=kp, model=model)

HOM_OPTS = ["noun, then verb", "verb, then noun", "noun both times", "verb both times"]

MCQS = """Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. As used in the last paragraph, the word complacency means (A) fear (B) boredom (C) complaining (D) self-satisfaction
2. According to the passage, what is the key to promoting sustainable growth in the electric vehicles market? (A) Government regulation (B) Exports (C) Academic research (D) Higher living standards
3. Why did the shares in Tesla fall recently? (A) Mr. Musk's kindness towards the young footballers trapped in caves in Thailand. (B) Loss of confidence in Mr. Musk by investors. (C) The possible involvement of the Saudi Arabian Public Investment Fund. (D) Increased production of electric vehicles in China.
4. As used in the passage, the word mandate (paragraph 7) means to: (A) estimate time (B) monitor (C) require (D) stop
5. Which of the following statements best summarises the passage? (A) The future of electric vehicles lies in China. (B) Energy companies can continue to sell oil and gas to China. (C) Electric vehicles are cleaner than fossil fuel cars. (D) Tesla had a bad business year.
6. As used in the second paragraph, the word unsubstantiated means (A) not new (B) logical (C) not supported by facts (D) rude
7. A "viable commercial operation" can be best defined as (A) a licensed business. (B) a company that is listed on the stock exchange. (C) a business that is capable of succeeding. (D) a business that has stores in more than one location.
8. The word miniscule means (A) measurable (B) small (C) big (D) non-existent
9. Which year is the phrase "turn of the century" referring to? (A) 1900 (B) 1990 (C) 2018 (D) 2000
10. "Several big cities across China are experimenting with incentives and restrictions to force EV take-up." Based on this statement, a 100% sales tax exemption on electric vehicles would be considered (A) an experiment (B) an incentive (C) a restriction (D) a discouragement
11. (New question) According to the passage, about how many electric vehicles are there worldwide? (A) 500,000 (B) 3 million (C) 25 million (D) 1.1 billion
12. As used in the last paragraph, the word transition means (A) change (B) travel (C) production (D) hope
13. (New question) According to the passage, about what share of China's electricity still comes from coal? (A) 20 per cent (B) 50 per cent (C) 80 per cent (D) 100 per cent
14. Which of the following statements can be reasonably inferred from the passage as a whole? (A) China has a comparative advantage in the electric vehicle market due to the size of its domestic market. (B) China has a comparative advantage in the electric vehicle market because their vehicles are better. (C) China has a comparative advantage in the electric vehicle market because Tesla is failing to meet demand. (D) China has a comparative advantage in the electric vehicle market because they are more environmentally conscious.
15. The word crucial means (A) dangerous (B) important (C) unpredictable (D) likely to be criticised"""
KEY = "1 D, 2 A, 3 B, 4 C, 5 A, 6 C, 7 C, 8 B, 9 D, 10 B, 11 B, 12 A, 13 C, 14 A, 15 B"

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "The rapid growth in telecommunications and access to smartphones and tablets has led to an enormous change in people's lives. One of the biggest changes we see is in children's consumption of entertainment and knowledge through this new medium. Write an essay examining the impact that technology has had on today's youth and whether it is a positive or negative effect on their education.",
     key_points=[("Introduction: spread of smartphones, tablets and mobile internet among young people, and a clear judgement", 4),
                 ("Positive effects on education: instant access to information, educational videos and apps, online learning, research and digital skills, communication with teachers and peers", 9),
                 ("Negative effects: distraction and addiction (games, social media), less reading and concentration, copying and shortcuts, sleep and health problems, harmful content and cyberbullying, digital divide", 9),
                 ("Judgement and suggestions: guided, balanced use by parents and schools", 5),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - With cheap smartphones and mobile data, Bhutanese children now get most of their entertainment and much of their knowledge from screens. The effect on education is mixed: positive when guided, negative when uncontrolled.
Positive - Students can find information instantly, watch lessons and experiments on YouTube, use learning apps and dictionaries, and take part in online classes, as during the COVID-19 closures. They gain digital and research skills needed for the future and can work with classmates and teachers online.
Negative - Games, TikTok and social media take hours from study and sleep; constant scrolling weakens concentration and the habit of reading books; students copy answers and assignments from the internet; long screen time harms eyes, posture and health; children meet harmful content and cyberbullying. Students without devices or internet, often in rural areas, fall behind.
Judgement - Technology itself is neutral; its effect depends on use. Parents should set screen-time limits and keep devices out of bedrooms at night; schools should teach digital literacy and use technology purposefully in lessons; students must learn self-discipline.
Conclusion - Technology can be a powerful aid to education for today's youth, but only with guidance and balance; left unchecked, it does more harm than good."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "It is believed that good interactive lessons require all students to be critical thinkers and the teachers to be effective facilitators. To what extent do you think such interaction is successful in Bhutanese classrooms?",
     key_points=[("Introduction: what interactive, learner-centred lessons mean (critical thinking, teacher as facilitator) and a clear 'extent' stand", 4),
                 ("Where it succeeds: curriculum reforms, group work, projects, discussions, ICT, trained teachers, examples", 8),
                 ("Where it falls short: large classes, exam-oriented and content-heavy syllabus, rote habits, shy students and language barriers, limited resources and time, teacher workload/ training", 10),
                 ("Suggestions: smaller classes, teacher professional development, assessment reform (continuous/ competency-based), questioning techniques, resources", 5),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Interactive lessons need students who question, analyse and discuss, and teachers who guide rather than lecture. In Bhutan such interaction succeeds only to a limited extent.
Success - Curriculum reforms and teacher education now stress learner-centred methods; many teachers use group work, projects, presentations, debates and ICT; some schools show confident, curious students who learn actively.
Shortcomings - Many classes are large, making real discussion hard; the syllabus is heavy and exams reward memorised answers, so teachers rush to 'cover' content; many students are used to rote learning, are shy or not confident in English, and wait for the teacher's answer; resources such as libraries, labs and internet are limited in rural schools; teachers carry heavy workloads and not all are trained as facilitators.
Suggestions - Reduce class sizes; give teachers continuous professional development in questioning and facilitation; shift assessment toward continuous and competency-based tasks that reward thinking; provide resources; encourage a classroom culture where questions and mistakes are welcome.
Conclusion - Interactive teaching is growing in Bhutanese classrooms, but until exams, class sizes and habits change, it will remain only partly successful."""),
dict(key="NE3", real=False, new=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Bhutan held its first National Assembly elections in March 2008 and adopted its Constitution the same year, becoming a democratic constitutional monarchy. What major changes do you observe in the way the government functions and policies are formed since then? In your opinion, is democracy the right system of government for Bhutan? Cite examples to support your argument.",
     key_points=[("Introduction: the transition (gift of democracy from the Throne, 2008 elections, Constitution of 18 July 2008) and a clear stand", 4),
                 ("Changes in how government works: elected government and opposition, Parliament debates and passes laws and budgets, National Council review, independent bodies (ECB, ACC, RAA), local government, media and public participation, peaceful changes of government", 10),
                 ("Problems/ negative experiences: party politics dividing communities, election promises, slow decisions, populism, low trust in some periods", 6),
                 ("Judgement with examples: is democracy right for Bhutan (accountability, participation, stability under the monarchy, GNH)", 7),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Bhutan's democracy was a gift from the Throne: the Fourth King began the change, the first National Council and National Assembly elections were held in 2007-2008, and the Constitution was adopted on 18 July 2008. I believe democracy, under our constitutional monarchy, is the right system for Bhutan.
Changes in governance - Governments are now elected and must answer to voters every five years; an opposition questions the government in Parliament; laws and budgets are debated openly in the National Assembly and reviewed by the National Council; independent constitutional bodies such as the Election Commission, the Anti-Corruption Commission and the Royal Audit Authority check power; local governments plan for their own communities; citizens, media and social media discuss policies publicly. Power has passed peacefully between parties in several elections.
Negative experiences - Party politics has sometimes divided families and villages; parties make costly promises; decisions can be slow; some policies change with each government.
Judgement - Even so, democracy makes leaders accountable, gives every citizen a voice, and allows peaceful correction of mistakes. With the King as a unifying guardian and GNH guiding policy, Bhutan has kept stability while gaining participation.
Conclusion - Democracy has made Bhutan's governance more open and accountable; with active, informed citizens it is the right system for our future."""),
cq(0, PASSAGE + "\n\n" + MCQS, [(x, 1) for x in KEY.split(", ")],
   "Answers: " + KEY + "\n2: 'The key to sustainable rapid growth for EVs lies in compulsion' (government rules). 9: possession rose from about 20 per 1,000 'at the turn of the century' (2000) to over 100 per 1,000. 11: 'There are some 3m electric vehicles worldwide'. 13: '80 per cent of China's electricity still comes from coal'. 14: about two-thirds of the world's EVs are made and used in China.", marks=15),
cq(1, "Question II. 1) Mention a point which shows the EV business has gone from strength to strength in China. 2) According to the passage, what benefits can the electric vehicle industry provide to China? (Questions 1 and 2 are joined.)",
   [("Point of growth: about two-thirds of the world's 3m EVs are made and used in China / production of EVs and non-petrol vehicles reached 500,000 in the first half of the year / hundreds of start-ups, Nio's share jump", 1),
    ("Benefits: cleaner vehicles - less pollution", 1), ("Lower oil demand and oil imports", 1), ("New source of employment", 1), ("Export earnings (exports to Asia, Africa, Latin America; strong battery sector)", 1)],
   "1) About two-thirds of the world's 3 million electric vehicles are made and used in China, and production of electric and other non-petrol vehicles reached 500,000 in just the first half of the year. 2) EVs are cleaner, so they can reduce pollution; they reduce demand for oil and therefore the huge oil imports; and they can become a new source of jobs and of export earnings, with Chinese companies selling to Asia, Africa and Latin America, helped by China's leading battery industry."),
cq(2, "Question II. 3) \"This has not been a great summer for Tesla chief Elon Musk.\" List three possible reasons why. (re-marked from 6 to 5 marks)",
   [("Production problems delayed the model and raised costs, stretching finances", 2), ("Unsubstantiated abuse of a Thai cave rescuer / failed plan to take the company private with Saudi money", 1.5),
    ("Loss of confidence of investors and his own board; shares fell more than 20 per cent", 1.5)],
   "First, production problems delayed development of a model, which increased costs and stretched Tesla's finances. Second, he damaged his reputation by heaping unsubstantiated abuse on one of the rescuers of the young footballers trapped in a cave in Thailand, and his short-lived plan to take the company private (possibly with Saudi money) came to nothing. Third, investors and even his own board lost much confidence in him, and Tesla's shares fell by more than 20 per cent in a year."),
cq(3, "Question II. 4) What have been some negative consequences of China's growth in economic prosperity? (re-marked from 4 to 5 marks)",
   [("Car ownership boomed (from about 20 to over 100 per 1,000 people; over 1.5m new licences a month)", 1.5), ("More pollution", 1.5),
    ("Growing oil imports - almost 9m barrels a day - and still rising demand", 2)],
   "As China became richer, car ownership boomed - from about 20 cars per 1,000 people in 2000 to more than 100, with over 1.5 million new vehicle licences a month. This has increased pollution and pushed up oil imports to almost 9 million barrels a day, and demand keeps growing because car ownership is still only a quarter of the European average."),
cq(4, "Question II. 5) According to the passage, what are some measures the Chinese government can take to promote the growth of electric vehicles? (re-marked from 4 to 5 marks)",
   [("Make EV use compulsory (mandate), e.g. a quarter of new licences for EVs over five years", 2), ("Tax or regulate older internal-combustion vehicles out of existence", 1.5),
    ("Restrict licences in some cities to EVs only; incentives and restrictions as being tried in big cities", 1.5)],
   "The government can mandate EV use, for example by insisting that a quarter of all new vehicle licences go to EVs over the next five years. It can tax or regulate older petrol and diesel vehicles out of existence to speed up the change. In some cities it can restrict new licences to EVs alone, and use incentives and restrictions such as those several big cities are already trying."),
mcq("C1-1", "At least two of the questions ______ be attempted by the examinees.", ["could", "should", "would", "might"], "B", "An instruction or obligation takes 'should' (or 'must')."),
mcq("C1-2", "All that remained of the ancient city ______ by the archaeologists twenty years ago.", ["is uncovered", "uncovered", "were uncovered", "was uncovered"], "D",
    "'All that remained' is singular, the action is in the past and the city was acted on: passive 'was uncovered'."),
mcq("CN1", "She has been living in Thimphu ______ 2015.", ["for", "since", "from", "by"], "B",
    "A point in time with the present perfect (continuous) takes 'since'; 'for' is used with a length of time.", real=False),
mcq("C1-4", "\"I have seldom seen such a disgraceful sight\" has the same meaning as", ["I have often seen such a disgraceful sight.", "I have rarely seen such a disgraceful sight.", "I have never seen such a disgraceful sight.", "I have always seen such a disgraceful sight."], "B",
    "'Seldom' means 'rarely'."),
mcq("C1-5", "Our team would ______ if all the players had been there.", ["win", "won", "have won", "be winning"], "C", "Third conditional (past, unreal): 'if ... had been ..., would have won'."),
pv("C2-1", "They had to cut back production and ______ workers.", "lay off", "lay out", "lay down", "lay up", "A"),
pv("C2-2", "I shall have ______ an appetite with all this heavy work.", "worked out", "worked up", "worked in", "worked over", "B"),
pv("C2-3", "In looks she ______ her father and not her mother.", "takes after", "takes from", "takes up", "takes over", "A"),
pv("C2-4", "The event was going well, however at the last moment we ______ a few problems.", "ran into", "ran over", "ran off", "ran down", "A"),
pv("C2-5", "Anna ______ her sandals and jumped on the sofa.", "took out", "took off", "took up", "took in", "B"),
hom("C3-1", "The wind was too strong to wind the sail.", "wind"),
mcq("C3-2", "\"The lady began to tear up upon seeing tears in the little girl's eyes.\" How are 'tear' (in 'to tear up') and then 'tears' used?", HOM_OPTS, "B",
    "'To tear up' is an action (verb: to start crying); 'tears' names things (noun)."),
hom("C3-3", "Since there was no time like the present, he presented the gift right away.", "present"),
hom("C3-4", "The bandage was wound tightly around the soldier's wound.", "wound", verb_first=True),
mcq("C3-5", "\"The hunting party called off the hunt and decided to hunt the next day.\" How is 'hunt' used in 'the hunt' and then in 'to hunt'?", HOM_OPTS, "A",
    "'The hunt' names an event (noun); 'to hunt' is an action (verb)."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Botkin's 'innovative education' (about twenty years ago) challenged traditional principles; knowledge is a means to develop personality, students set and regulate their own goals", 4),
                 ("Traditional education is stable and reproductive; innovative education is dynamic, constantly renewed and creative - independent thinking instead of memorised solutions", 5),
                 ("Teacher and student as equal partners cooperating, self- and mutual control replacing outside control; attractive but utopian - Botkin idealises children", 5),
                 ("One paragraph, own words, within 100 words, correct language", 4)],
     model="""Title: Innovative versus Traditional Education
About twenty years ago James Botkin proposed 'innovative education', which challenged long-accepted principles. Traditional education values the knowledge passed to students; Botkin treats knowledge as a means of developing the learner's personality, with students setting and managing their own goals. Traditional systems stay stable for decades and expect students to reproduce information, while his system constantly renews itself and makes learning creative, solving problems through independent thinking rather than memorised answers. Teachers and students become equal partners, and outside control gives way to self-control and cooperation. Attractive as it is, the idea is utopian, because Botkin idealises children. (98 words)"""),
]
