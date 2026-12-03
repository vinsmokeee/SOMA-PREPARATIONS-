"""ME B.Ed. Paper II (English Language) for GENERAL GRADUATES (B.Ed. General / Primary and B.Ed. Secondary), BCSE 2019 -
real paper (PDF from the RCSC past-papers page, all 9 pages present). In 2019 RCSC numbered it "Paper I: English for B.Ed.
General Graduates"; it is loaded under the latest (2025) numbering and layout and ADDED to the paper's pattern: A essay
(30, about 1000 words); B comprehension - Q I 5 MCQ (5) + Q II 6 x 5 (30) = 35; C grammar and language 15; D precis 20
(150 words). Exam held 11 October 2019 (3 hours + 15 minutes reading). Passage: "Seven Global Challenges for 21st
Century Education" (internationalschoolparent.com). Precis: extract from Yuval Noah Harari, Sapiens.
Layout: the 2019 marks already match 2025 (Section B Q II is 6 x 5). Section A offered three topics (2025: two); the two
that are not repeats are loaded. Section C is asked as 4-option MCQs, as in the 2021/2023 modules: Q I (choose the right
word of a pair) keeps the paper's pair and adds two wrong forms; Q III (verb forms) keeps the paper's two choices and adds
two wrong ones; Q II is loaded as printed.
Repeat (not loaded, recorded as a 2019 appearance of the newer question): Section A essay 3 (how parents and teachers
in Bhutan can collaborate for students' success) = same theme as the 2023 essay "... Discuss how parents and teachers
in Bhutan can collaborate to significantly impact students' wholesome development."
Replaced by new questions of the same kind (marked new):
- B Q II-4 ("According to the author, content should be taught less and focus should be more on skills development. Do
  you agree with the author?") - the premise is wrong: the author argues the opposite (knowledge is "more necessary than
  ever"; skills-over-knowledge discourses "tend to be misguided"). New B Q II-4 asks the same thing with the author's
  real position.
- C Q I-1 "If we drive any (farther, further) tonight" - both words are accepted for physical distance by major
  dictionaries (Merriam-Webster: "Is it further or farther?" https://www.merriam-webster.com/grammar/is-it-further-or-farther-usage-how-to-use ;
  LanguageTool "Further vs Farther" https://languagetool.org/insights/post/word-choice-furthest-or-farthest/), so two keys
  -> new pair item CN1 (dessert/desert).
Text repairs (printing slips): Section A essay 2 "21st learning century education" -> "21st century learning"; passage
"even if the behavior continues to suggest that biological extinction. It is a distant ..." -> "... that biological
extinction is a distant ..."; precis "on the verge becoming" -> "on the verge of becoming", "far-trade networks" ->
"far-flung trade networks" (Harari's wording), "stream ships" -> "steam ships", closing "?" added.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2023.py"))

BATCH = "ME B.Ed. Paper II (General Graduates, English): BCSE 2019, batch 1"
GROUP_TAG = "bedgen2019"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-general-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the passage below and answer the questions that follow.\n\n" + """Seven Global Challenges for 21st Century Education

The world population has quadrupled since World War II (from two to nearly eight billion). Artificial intelligence now effectively has the computing power of a human brain. We are exhausting over 150% of the planet's biocapacity. Globalization and social media have made the world far more accessible than ever before, while at the same time growth in income disparity and new forms of terrorism have further created separate enclaves in the planet's population.

The world of today is one of "VUCA" (volatility, uncertainty, complexity and ambiguity). Society would appear unrecognizable (at least technically) to our great-grandparents. And the intuitive response is that the education we are providing for young people should, therefore, change radically.

As we approach the first quarter of the 21st Century, schools, universities, industries and society at large are asking fundamental questions about education. Whether you like it or not, we are in a paradigm-shifting age where technological, demographic, social, environmental, economic and political shifts are forcing us to redefine what our educational structure should be.

The discussion has also widened from the inner circles of curriculum experts and researchers in education to the broader public: discourses run amok from academics, neuroscientists, Ted Talk spin doctors to sound bites from politicians, celebrities and CEOs.

What it means to be an educator

At the centre of this whirlwind is the young person looking into the midst of the future. In each child, there is the promise of the powerful, ethical, creative, critical and engaged adult she or he will become.

What a privilege to educate but what a responsibility too. The decisions we take as instructors can help shape not only learners' confidence but the way they act for the future of humanity. Just as the educator nurtures knowledge, skills and dispositions in the learner and helps her along the path to maturity, so should the educator open her mind to the world with the fresh perspectives of youth. We could dynamically reconceptualize so much of the world's present and future in game-changing ways if adults could embrace the vibrancy, curiosity, hope and thirst for opportunity that characterizes growth mindsets as opposed to the fixed mindset of closure and judgement that, unfortunately, distinguish so much of the adult world.

A thread that runs through this book is a series of snapshots and stories of young people that I've worked with in my career as a teacher and a head of school. These voices, anonymized, remind us that discussions about the future of education must involve those it implies, those who will carry the present into the future, those with dreams for the future. I say this because many forecast studies are all doom and gloom and come from generations that will not be on the planet to live through the countless catastrophes that loom on the horizon. We need to think about the future with wonder and appetite, not fear and regret.

Seven challenges

Education challenge one: Mindfulness

In many so-called developed countries and most schools, human beings are complaining about high levels of stress as they carry out hyperactive lifestyles that can become unhealthy and compulsive. This has led to some responses, especially in schools, in the area of Mindfulness. What are schools doing and should they be doing to promote happy, focused calm and appreciative people and how well does the Mindfulness movement stand up to this challenge?

Part of this chapter looks, critically, at new-age attempts to spiritualize life through meditative practice while avenues that can lead to an equally and possibly far more mindful lifestyle are relatively simple and have been embedded in school programs for years.

The areas of sports and arts can very well have the effect of allowing the mind to gain focus and stress levels to drop. We must sensibly mediate the interference of new technologies in the average person's life.

Education challenge two: Singularity

The machines that humans have built and the algorithms that drive them are challenging the uniqueness of some of the essential constituents of human intelligence. Human beings, including young people, appear increasingly attached to devices and dependent on them. What are the implications for education?

The chapter grapples with definitions of intelligence, both human and artificial, and explores how human beings are operating socially and cognitively alongside algorithms and how this might happen in the future. Artificial intelligence implies that some areas of human activity can be outsourced by machines whereas others cannot. This leaves a space for schooling to develop those facets of humanity that are uniquely human and cannot be taken over by artificial intelligence.

Education challenge three: Terrorism

International terrorism has become a global problem. Few societies feel entirely sheltered from the risk of an attack whilst a climate of fear, mistrust and xenophobia grows in response to these attacks. How can schools work with young people to face the problem of terrorism and, hopefully, reduce it?

An educational approach to terrorism must incorporate not only awareness of what terrorism is and why it exists, but the more subtle underpinning areas of identity and faith that are ultimately determining factors in the conversion of moderate people into terrorists. I argue that the spiritual vacuum created by a secular Western approach to life if left unattended can be colonized quite easily by fundamentalists.

On the side of victims or potential victims of terrorism, the chapter discusses steps that institutions can take to enhance security and support the community with coping mechanisms in the aftermath of an attack.

Education challenge four: Sustainability

We are depleting the planet's biocapacity at an exponential rate. If current behaviors do not stop soon, we will quickly exhaust our planet's resources, and human beings will face a level of resource scarcity that will make life intolerable if not impossible. What can schools do to slow down this time bomb?

Such a situation, probably the most urgent for our planet, even if the behavior continues to suggest that biological extinction is a distant and abstract possibility, requires a deep-seated emotional and intellectual approach to ensure that sustainable action is rooted in a long-term, lifelong attitude to profound change.

I argue that we have to design learning experiences that ensure that young people love and respect nature while further understanding the valuable, erstwhile neglected knowledge and appreciation of life that we can learn from indigenous cultures. An additional facet of a sustainable education is making students aware of the local parameters of environmentalism so that they do not fall into the trap of seeing planetary causes as generalized, distant needs while disregarding their immediate surroundings.

Education challenge five: Post-truth politics

Political developments in the middle of the first quarter of the 21st Century have led some to argue that truth does not mean what it used to, that we are entering a type of post-truth era where communications strategies supersede the verity of what is being discussed. I argue that while it is true that 21st Century democratic politics seems to be saturated in some areas, at the core of it, things have not changed that much since rhetoric, oversimplification and deception have been standard tools for political gain as far back as we can think.

We should, nonetheless, be careful about how we grapple with information in the 21st Century: there are approaches to knowledge construction that are essential in an age of sound bites and alternative, often false positions broadcast on social media.

Education challenge six: Knowledge in the 21st century

Because of new technologies and the way that knowledge is made available and distributed in the 21st Century, some believe that we need to rethink what is taught in school entirely and perhaps teach less content, opening more time and opportunities for skills development. This debate is more and more acute, and I grapple with it by pointing out some essential features of knowledge that cannot be glossed over. I argue that knowledge in the 21st Century is more necessary than ever and that, on the contrary, skills over knowledge discourses, depending of course on how they are construed, tend to be misguided.

The chapter goes further than this by pointing out where knowledge could be salient for the needs of our times in the humanities and literature. I grapple with the ideologically sensitive issue of a canon and how to situate non-Western experiences and cultural representations in a world canon that transcends WASP, DWEM and Western archetypes without discarding them or attempting to belittle their centrality, for central they are.

Education challenge seven: Character

At the core of any response to the global challenges that face us is the age-old question of a person's character: the moral fiber that will determine the scope and style of their response to any given situation. Today's world is fast changing and uncertain and therefore requires a particularly developed level of resolve and sturdiness.

You can determine character through three core concepts: discipline, ethics and emotional intelligence. I flesh these out in this chapter as I address questions related to mastery and determination.

(Source: www.internationalschoolparent.com)"""

PRECIS = """Seventy thousand years ago, Homo sapiens was still an insignificant animal minding its own business in a corner of Africa. In the following millennia it transformed itself into the master of the entire planet and the terror of the ecosystem. Today it stands on the verge of becoming a god, poised to acquire not only eternal youth, but also the divine abilities of creation and destruction.

Unfortunately, the Sapiens regime on earth has so far produced little that we can be proud of. We have mastered our surroundings, increased food production, built cities, established empires and created far-flung trade networks. But did we decrease the amount of suffering in the world? Time and again, massive increases in human power did not necessarily improve the well-being of individual Sapiens, and usually caused immense misery to other animals.

In the last few decades we have at last made some real progress as far as the human condition is concerned, with the reduction of famine, plague and war. Yet the situation of other animals is deteriorating more rapidly than ever before, and the improvement in the lot of humanity is too recent and fragile to be certain of.

Moreover, despite the astonishing things that humans are capable of doing, we remain unsure of our goals and we seem to be as discontented as ever. We have advanced from canoes to galleys to steam ships to space shuttles - but nobody knows where we're going. We are more powerful than ever before but have very little idea what to do with all that power. Worse still, humans seem to be more irresponsible than ever. Self-made gods with only the laws of physics to keep us company, we are accountable to no one. We are consequently wreaking havoc on our fellow animals and on the surrounding ecosystem, seeking little more than our own comfort and amusement, yet never finding satisfaction.

Is there anything more dangerous than dissatisfied and irresponsible gods who don't know what they want?"""

G = "me-bed-2-bedgen2019-cp"
C, M = "passage", "mcq"
mcq, pair, verb = _h["mcq"], _h["pair"], _h["verb"]

def cq(pos, stem, kp, model, real=True):
    return dict(key=f"B{pos}", real=real, new=not real, type=C, marks=5, topic="Comprehension", group=G, pos=pos + 1, stem=stem + " (5 marks)", key_points=kp, model=model)

def fill(key, stem, opts, ans, exp):
    return mcq(key, "Choose the most suitable word to complete the sentence: " + stem, opts, ans, exp)

ESSAY = _h["ESSAY"]

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "In the past moral values and self-discipline were the norm, but they are now scarce in today's generation which is indeed a huge concern. So, what can be done to prevent the already worsening situation from getting any further out of hand?",
     key_points=[("Introduction: what moral values and self-discipline are, and signs of their decline (disrespect, substance abuse, dishonesty, indiscipline in schools, misuse of social media)", 4),
                 ("Causes: weaker family time and supervision, materialism, media and online influences, urbanisation, peer pressure, exam-only focus in schools", 6),
                 ("Role of families: time with children, role-modelling, clear rules and consequences, passing on Bhutanese values", 6),
                 ("Role of schools and teachers: values education, GNH-infused teaching, driglam namzha, counselling, positive discipline, co-curricular activities and scouting; community, religious bodies, media and government", 8),
                 ("Personal responsibility of youth (mindfulness, goals, good company) and conclusion", 6)],
     model="""Outline (1000-word essay):
Introduction - Moral values (honesty, respect, compassion, responsibility) and self-discipline (controlling one's impulses to do what is right) once held Bhutanese families and communities together. Today we hear more of disrespect for elders, substance abuse, gang fights, cheating, vandalism and misuse of social media, which worries parents, teachers and the nation.
Causes - Busy parents spend less time with children; nuclear families and urban migration weaken the guidance of elders; materialism and online and media influences glamorise quick pleasure; peer pressure; and schools often focus on marks rather than character.
What families can do - Spend quality time, talk and listen; be role models (children copy what adults do, not what they say); set clear rules with fair, consistent consequences; teach values through daily life, stories and religious practice.
What schools and teachers can do - Integrate values in every subject (GNH-infused education); teach and practise driglam namzha; use positive discipline instead of humiliation; provide guidance and counselling; engage students in scouting, sports, clubs, community service and mindfulness practice; recognise good conduct.
Community and state - Monastic bodies, local leaders, media and youth organisations can spread positive messages; enforce laws on drugs and alcohol; create youth-friendly spaces and employment.
Youth themselves - Set goals, choose good friends, practise mindfulness and self-control, and take responsibility for their actions.
Conclusion - The decline can be reversed only if home, school, community and the young work together; values are caught more than taught, so adults must lead by example."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Teachers often assume that if they are using interactive whiteboards, projectors or electronic tablets in their classroom, then they are practicing 21st century learning education. While these technologies can certainly be included in the 21st century learning, hardware and software have very little to do with best practices. As an aspiring teacher, what according to you are some of the best educational practices to prepare young people to fulfil their potential in a rapidly changing world?",
     key_points=[("Introduction: technology is a tool, not the method; 21st century learning means skills, values and attitudes for a changing world", 4),
                 ("Learner-centred, inquiry and project-based learning; real-life problems; critical thinking and creativity", 7),
                 ("Collaboration and communication; differentiated teaching for varied learners; formative assessment and feedback", 7),
                 ("Values, character, wellbeing and mindfulness; growth mindset; learning how to learn; digital literacy used purposefully", 6),
                 ("Teacher as facilitator and lifelong learner; conclusion", 6)],
     model="""Outline (1000-word essay):
Introduction - Interactive whiteboards and tablets do not by themselves make teaching modern; a teacher can use a projector to lecture just as in the past. 21st century learning is about what students learn to do: think critically, create, collaborate, communicate and keep learning in a world that changes fast.
Learner-centred and inquiry learning - Students ask questions, investigate and construct knowledge; project-based and problem-based learning linked to real life (e.g. a waste survey in the village) make learning meaningful.
Critical thinking and creativity - Open questions, debates, analysing sources and designing solutions rather than memorising answers.
Collaboration and communication - Group work with clear roles, presentations and peer feedback.
Differentiation and assessment - Teach to different abilities and learning styles; use continuous formative assessment and timely feedback rather than relying only on final exams.
Values and wellbeing - Character education, GNH values, mindfulness, empathy and a growth mindset so learners persevere.
Purposeful use of technology - Digital literacy, research skills and online safety, using technology where it adds value.
Teacher's role - A facilitator, mentor and role model who reflects and keeps learning.
Conclusion - Best practice lies in pedagogy and relationships, not hardware; such practices prepare young people to fulfil their potential in an uncertain future."""),
cq(0, PASSAGE + """

Question I (5 x 1 = 5 marks). Write the letter of the correct answer, e.g. 6 (A).
1. The word enclaves in the first paragraph is used as
(A) a noun (B) a verb (C) an adverb (D) an adjective
2. "A thread that runs through this book..." This phrase means
(A) the gist of his book. (B) the topic of his book. (C) the common theme of his book. (D) the explanation of his book.
3. What is the meaning of the word "xenophobia"?
(A) Fear of god. (B) Fear of jealousy. (C) Fear of foreigners. (D) Fear of technology.
4. Why has the world become far more accessible than before?
(A) Due to globalization. (B) Due to social media. (C) Due to artificial intelligence. (D) Due to both globalization and social media.
5. Being careful about how we grapple with information in the 21st century means...
(A) ignoring media. (B) taking news as it is reported. (C) not believing what is reported in media. (D) looking at approaches to knowledge construction.""",
   [("1 (A)", 1), ("2 (C)", 1), ("3 (C)", 1), ("4 (D)", 1), ("5 (D)", 1)],
   "1 (A)  2 (C)  3 (C)  4 (D)  5 (D)\n1: 'separate enclaves' - a thing, the object of 'created'. 4: 'Globalization and social media have made the world far more accessible'. 5: the passage says there are approaches to knowledge construction that are essential in an age of sound bites and false positions."),
cq(1, "Question II. 1. In what ways is it a privilege as well as a responsibility for teachers to educate the youth?",
   [("Privilege: each child holds the promise of a powerful, ethical, creative adult; teachers help shape that future and can learn from young people's fresh perspectives", 2.5),
    ("Responsibility: teachers' decisions shape learners' confidence and how they act for the future of humanity; they must nurture knowledge, skills and dispositions towards maturity", 2.5)],
   "It is a privilege because in every child there is the promise of the ethical, creative and engaged adult he or she will become, and the teacher has the chance to help that promise grow; teachers can also gain fresh, hopeful perspectives from the young. It is a responsibility because the decisions teachers make shape learners' confidence and the way they will act for the future of humanity, so teachers must carefully nurture knowledge, skills and good dispositions and guide each learner to maturity."),
cq(2, "Question II. 2. Mindfulness seems to be helpful in most schools of the so-called developed countries. Why should mindfulness be promoted and in addition what can be done to have a similar outcome?",
   [("Why: people (students too) suffer high stress from hyperactive, compulsive lifestyles; mindfulness helps them be calm, focused, happy and appreciative", 2.5),
    ("Similar outcome: sports and arts (long part of school programmes) help the mind focus and lower stress; sensibly limit the interference of new technologies", 2.5)],
   "Mindfulness should be promoted because many people, including students, live hurried, hyperactive lives that cause high stress and can become unhealthy and compulsive; mindfulness helps them become calm, focused, happy and appreciative. A similar outcome can come from simple activities that schools have offered for years: sports and the arts (music, painting, dance) let the mind gain focus and lower stress. Schools should also sensibly limit how much new technologies and devices interfere in students' lives."),
cq(3, "Question II. 3. How can learning experiences be designed to prevent our planet's resources from getting exhausted?",
   [("Experiences that make young people love and respect nature (outdoor learning, nature clubs, gardening, tree planting)", 2),
    ("Learning from indigenous/ traditional cultures' knowledge and respect for life", 1.5),
    ("Local focus: action on immediate surroundings (school waste, water, energy) rather than only distant global causes; lifelong attitude change", 1.5)],
   "Learning should build a deep emotional as well as intellectual bond with nature: outdoor lessons, nature clubs, school gardens and tree planting help young people love and respect the environment. Students can learn from indigenous and traditional cultures - in Bhutan, our respect for forests, rivers and all sentient beings. Lessons should also be local: auditing the school's waste, water and electricity use and acting on it, so students do not see sustainability as a distant global cause while ignoring their own surroundings. Such experiences build a lifelong habit of using resources wisely."),
cq(4, "Question II. 4. (New question - the 2019 question wrongly said the author favours teaching less content.) The author argues that knowledge in the 21st century is \"more necessary than ever\" and that discourses putting skills over knowledge tend to be misguided. Do you agree with the author? Elucidate.",
   [("States the author's position correctly and gives a clear stand (agree, disagree or partly)", 1),
    ("Reason 1 with explanation/ example (e.g. skills such as critical thinking need knowledge to work on; information online must be judged with knowledge)", 2),
    ("Reason 2 with explanation/ example (e.g. knowledge and skills must be taught together; or the counter-view that some content can be reduced to make time for skills)", 2)],
   "I agree with the author. Some people say that, because information is available on the internet, schools should teach less content and more skills. But skills cannot work in a vacuum: one cannot think critically about climate change or judge whether an online claim is false without knowing some science and history. In an age of sound bites and fake news, solid knowledge is what lets us check and question information. At the same time, knowledge should not be taught as facts to memorise; the best teaching builds knowledge and skills together, for example through projects in which students research, analyse and present. So knowledge remains essential, and skills grow out of it."),
cq(5, "Question II. 5. What are the three core concepts through which a person's character can be determined? Based on your experience, elaborate at least one core concept to show how this particular concept is necessary in determining a person's character.",
   [("The three concepts: discipline, ethics and emotional intelligence", 2),
    ("One concept elaborated with a personal example showing why it shapes character", 3)],
   "According to the author, character can be determined through discipline, ethics and emotional intelligence. Discipline, for example, is essential: during my teaching practice, the students who kept a routine, completed homework on time and controlled the urge to play on their phones were the ones who kept improving and could be trusted with responsibilities. Discipline shows a person's resolve and makes them reliable in a fast-changing, uncertain world; without it even talent and good intentions come to little."),
cq(6, "Question II. 6. From the seven global challenges for 21st century, which according to you is the most difficult to achieve and why?",
   [("Names one of the seven challenges (mindfulness, singularity, terrorism, sustainability, post-truth politics, knowledge, character)", 1),
    ("Reasons why it is the most difficult, explained", 3), ("Relevant example (Bhutan or global)", 1)],
   "In my view sustainability is the most difficult challenge. We are already using more than 150% of the planet's biocapacity, and fixing this needs every person and every country to change deep-rooted habits of consumption over a lifetime, not just to learn a few facts. Its effects feel distant and abstract, so people delay action, and one country cannot solve it alone. Even in carbon-negative Bhutan, growing waste, vehicles and imported goods show how hard it is to change behaviour."),
mcq("CN1", "Choose the word that makes the sentence correct: \"After the main course, the children were served ice cream for ______.\"", ["dessert", "desert", "deserts", "deserted"], "A", "A 'dessert' is the sweet course after a meal; a 'desert' is a dry, sandy region (or, as a verb, to abandon).", real=False),
pair("C1-2", "\"The wine (complemented, complimented) the fish perfectly.\"", ["complemented", "complimented", "complementary", "complimentary"], "A", "'Complement' means to go well with or complete; 'compliment' means to praise."),
pair("C1-3", "\"The judge and the jury are personally (uninterested, disinterested) in the outcome of the case.\"", ["uninterested", "disinterested", "uninteresting", "disinterest"], "B", "'Disinterested' means impartial, having no personal stake; 'uninterested' means not interested."),
pair("C1-4", "\"I tried to (illicit, elicit) information from my interviewees.\"", ["illicit", "elicit", "illicitly", "elicitation"], "B", "'Elicit' means to draw out (information); 'illicit' means illegal."),
pair("C1-5", "\"From what he said, I was able to (infer, imply) that he did not understand the situation.\"", ["infer", "imply", "inference", "implication"], "A", "The listener infers (draws a conclusion); the speaker implies (suggests)."),
fill("C2-1", "Whether we understand it, like it or ______ it, it now conditions virtually every aspect of our lives.", ["loath", "loathe", "accept", "stick to"], "B", "'Loathe' (verb) means to hate, the opposite of 'like it'; 'loath' is an adjective meaning unwilling."),
fill("C2-2", "My students have never shown an interest in music, much to my ______.", ["chagrin", "delight", "happiness", "contentment"], "A", "'Chagrin' means annoyance or disappointment; 'much to my chagrin' fits a teacher whose students show no interest."),
fill("C2-3", "These days many Bhutanese tend to ______ toward Australia due to better remuneration.", ["steer", "cascade", "gravitate", "plummet"], "C", "'Gravitate toward' means to be drawn or attracted to something."),
fill("C2-4", "The make-up reflects light and gives the skin a ______ glow.", ["inky", "leaden", "stimulating", "scintillating"], "D", "'Scintillating' means sparkling or shining brightly."),
fill("C2-5", "Its bright scarlet fruits are ______ in late autumn.", ["meticulous", "contiguous", "conspicuous", "promiscuous"], "C", "'Conspicuous' means easily seen, standing out."),
verb("C3-1", "\"A theory of Physics (ascertain/ ascertains) that a body in motion stays in motion.\"", ["ascertain", "ascertains", "ascertaining", "have ascertained"], "B", "The subject is 'a theory' (singular), so the verb is singular: 'ascertains'."),
verb("C3-2", "\"Either Pema or one of the children (is/ are) too loud.\"", ["is", "are", "were", "be"], "A", "With 'either ... or' the verb agrees with the nearer subject, 'one' (singular): 'is'."),
verb("C3-3", "\"Interviews are one way to collect data and (allows/ allow) researchers to gain an in-depth understanding of participants.\"", ["allows", "allow", "allowing", "has allowed"], "B", "The subject is 'interviews' (plural), shared by both verbs: 'are ... and allow'."),
verb("C3-4", "\"Neither the bears nor the lion (have/ has) escaped the zoo.\"", ["have", "has", "having", "were"], "B", "With 'neither ... nor' the verb agrees with the nearer subject, 'the lion' (singular): 'has'."),
verb("C3-5", "\"Every man and woman in the lobby (is/ are) requested to proceed to the conference room.\"", ["is", "are", "were", "be"], "A", "'Every' before nouns joined by 'and' takes a singular verb: 'is'."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Given below is an extract from Sapiens: A Brief History of Humankind by Yuval Noah Harari. Read it carefully and write a précis in not more than 150 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Rise of Homo sapiens from an insignificant animal to master of the planet, now close to god-like powers", 4),
                 ("Little to be proud of: power and achievements did not reduce suffering; misery to other animals; recent progress (famine, plague, war) is fragile", 5),
                 ("Humans unsure of goals, discontented, powerful but irresponsible and accountable to no one, damaging animals and ecosystem; dangerous 'dissatisfied gods'", 5),
                 ("One paragraph, own words, within 150 words, correct language", 4)],
     model="""Title: Powerful but Purposeless
Seventy thousand years ago humans were an unimportant animal in Africa; since then they have become masters of the planet and now stand close to god-like powers of creation and destruction. Yet humanity has achieved little to be proud of. Cities, empires and trade have not clearly reduced suffering, and human power has usually brought great misery to other animals. Recent progress against famine, disease and war is real but too new and fragile to rely on, while the condition of animals keeps getting worse. Despite their astonishing abilities, humans remain unsure of their goals and as dissatisfied as ever. Ever more powerful but irresponsible and answerable to no one, they damage other creatures and the environment in search of comfort and pleasure, never finding contentment. Such dissatisfied, irresponsible 'gods' who do not know what they want are a grave danger. (about 141 words)"""),
]
