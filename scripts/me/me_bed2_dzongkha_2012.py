"""ME B.Ed. Paper II (English Language) for DZONGKHA GRADUATES, BCSE 2012 - real paper (PDF from the RCSC past-papers page,
sent for the B.Ed. older-years round 3, 3 Dec 2026). Exam held 8 January 2013 (BCSE-B.Ed. Graduates Examination 2012; 3 hours
+ 15 minutes reading). In 2012 RCSC numbered this paper "Paper I: English for B.Ed Dzongkha Graduates"; it is loaded under
the latest (2025) numbering and layout and ADDED to the paper's pattern: A essay (30, about 800 words); B comprehension -
Q I 15 MCQ (15) + Q II 4 x 5 (20) = 35; C language and grammar 15 (all asked as 4-option MCQs as in 2025); D precis 20.
All 9 pages present. Checked against the 2011 paper of this round: a different paper (other passage, essays, grammar, precis).
Passage: on urban planners (no author printed in the paper). Precis: Colin Stief, "Globalization" (about 355 words).
Re-layout to the 2025 marks:
- B Q 2 was printed as three questions 8 + 2 + 10 = 20. Q1 is re-marked 8 -> 5; Q2 ('proposed', two meanings in two
  sentences) 2 -> 5 and now also asks which meaning the word has in the passage; Q3 (Thimphu urban planner, 10 marks) is
  split into its two halves - what you would do (5) and how you would justify your role to the public (5) - so Q II is
  4 x 5 as in 2025.
- C was printed as Q 1 five MCQs (5) + Q 2 "find a suitable preposition" (5) + Q 3 "construct a sentence using each word in
  its exact form" (5). Q 2 is asked as 4-option MCQs and Q 3 as "which sentence uses the word correctly?" MCQs (2014
  method), so Section C is 15 one-mark MCQs as in 2025.
- D precis: printed limit "120 words or one third of the extract", no title asked; set to the 2025 layout (one paragraph,
  not more than 100 words, short title).
- A essays: three printed (2025 offers two); one is a repeat and one is replaced (below), so two are loaded.
Replaced by new questions of the same kind (marked new):
- A essay 3 ("Sherig Century has been celebrated with great fervor ... Did you feel you were a part of the celebrations?")
  is tied to the 2012-2013 celebration of 100 years of modern education and asks about the candidate's own part in it ->
  NE3, an essay on a century of modern education in Bhutan (achievements and priorities). Facts: Sherig Century ran
  2 May 2012 - 21 February 2013; first modern school at Haa in 1914 (The Bhutanese, "Sherig Century celebrations launched
  on Teachers' Day", https://thebhutanese.bt/sherig-century-celebrations-launched-on-teachers-day/ ; BBS, "Celebrating
  Sherig Century", https://www.bbs.bt/celebrating-sherig-century-celebrating-100-years-of-nation-building).
- B Q I 4 ("other kinds of infrastructure" includes: (b) public utilities and (c) public expressways are both infrastructure;
  the passage only names roads and bridges) -> new item 4.
- B Q I 15 (what urban planners "are there to" do: (a) protect welfare, (c) adapt to changing needs and (d) implement codes
  are all defensible from the passage) -> new item 15.
- C Q 2-4 ("Teacher asked me ____ where I had bought the books": no preposition is needed before 'where') -> CN1.
- C Q 3 (iv) 'superfluous' is a repeat (below) -> CN2 ('meticulous').
Kept with a note: B Q I 2 key (a) "maximizing use of every available space" - the passage says planners "promote the best
use of land and resources"; (a) is the only option close to it (editor: check).
Repeats (left out; recorded as 2012 appearances of the live questions):
- A essay 2 ("young people in Bhutan these days are not as mindful of our age old culture and traditions as the youth in the
  past") = same theme as the live 2022 essay "Young minds are likely to lose the sense of values that their parents had
  with the change in time."
- C Q 3 (iv) 'superfluous' (construct a sentence) = 2014 C2-2 "Which sentence uses the word 'superfluous' correctly".
Repeat tuples:
('me-bed-2', '%Young minds are likely to lose the sense of values%', 2012, 'B.Ed. English for Dzongkha Graduates 2012, Section A essay 2 (same theme)')
('me-bed-2', '%Which sentence uses the word ''superfluous'' correctly%', 2012, 'B.Ed. English for Dzongkha Graduates 2012, Section C Q3 (iv)')
No other repeats (checked against the live B.Ed. stems, the 2011 paper of this round and the 2012 English for General
Graduates paper - which shares only the Sherig Century essay, replaced here).
Sources for the essay model answer on the rupee crisis: ADB, "Bhutan's Indian Rupee Shortage: Macroeconomic Causes and
Cures" (https://www.adb.org/publications/bhutan-indian-rupee-shortage-macroeconomic-causes-and-cures); The Bhutanese, "How
private consumption and credit caused the Rupee Crisis" (https://thebhutanese.bt/?p=1800); IDSA, "The Rupee Crunch and
India-Bhutan Economic Engagement" (https://idsa.in/publisher/issuebrief/the-rupee-crunch-and-india-bhutan-economic-engagement).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2023.py"))

BATCH = "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2012, batch 1"
GROUP_TAG = "beddzo2012"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-dzongkha-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the passage below and answer the questions that follow. Use your own words as far as possible.\n\n" + """With the inexorable growth of urban and industrial centers, governments have realized that the environment also needs to be preserved. This has given rise to growing demand for urban planners, whose role is to promote the best use of land and resources in a particular area for residential, commercial, institutional, and recreational purposes. Among the major issues they need to address are traffic congestion, air pollution, and the impact of growth and change on a community. They usually have to come up with plans with respect to the construction of new school buildings, public housing, and other kinds of infrastructure[1] like roads and bridges. In some cases, they get involved in environmental issues such as pollution control, wetland preservation, forest conservation, and location of new landfills[2].

They may also be consulted in the drafting of legislation on environmental, social, and economic issues such as sheltering the homeless, constructing a new park, or providing for new correctional facilities. Planners need to ensure that proposed[3] community facilities such as schools can meet the changing demands over the years. They must keep abreast of[4] the economic and legal issues that pertain to zoning codes, building codes, and environmental regulations. It is part of their job to ensure that builders and developers observe these codes and regulations. And they must also deal with land-use issues created by population movements.

For instance, because of suburban[5] growth and economic development, more new jobs are created outside cities, thus creating a need for more public transport vehicles to bring workers to their workplaces. Thus, planners need to develop transportation models[6] for this and justify them to planning boards and the public.

The demand for urban planners has, therefore, greatly increased these days. In 2004, a total of 75 colleges and universities in the United States offered an accredited master's degree program, and 16 offered an accredited bachelor's degree program in urban or regional planning. These programs need to be accredited by the Planning Accreditation Board, which consists of representatives of the American Institute of Certified Planners, the American Planning Association, and the Association of Collegiate Schools of Planning. A minimum of two years of study is required by most graduate programs in planning."""

PRECIS = """Globalization (By Colin Stief)

If you look at the tag on your shirt, chances are you would see that it was made in a country other than the one in which you sit right now. What's more, before it reached your wardrobe, this shirt could have very well been made with Chinese cotton sewed by Thai hands, shipped across the Pacific on a French freighter crewed by Spaniards to a Los Angeles harbor. This international exchange is just one example of globalization, a process that has everything to do with geography.

Globalization and Its Characteristics

Globalization is the process of increased interconnectedness among countries most notably in the areas of economics, politics, and culture. McDonalds in Japan, French films being played in Minneapolis, and the United Nations, are all representations of globalization.

The idea of globalization may be simplified by identifying several key characteristics:

Improved Technology in Transportation and Telecommunications

What makes the rest of this list possible is the ever-increasing capacity for and efficiency of how people and things move and communicate. In years past, people across the globe did not have the ability to communicate and could not interact without difficulty. Nowadays, a phone, instant message, fax, or video conference call can easily be used to connect people. Additionally, anyone with the funds can book a plane flight and show up half way across the world in a matter of hours. In short, the "friction of distance" is lessened, and the world begins to metaphorically shrink.

Movement of People and Capital

A general increase in awareness, opportunity, and transportation technology has allowed for people to move about the world in search of a new home, a new job, or to flee a place of danger. Most migration takes place within or between developing countries, possibly because lower standards of living and lower wages push individuals to places with a greater chance for economic success. Additionally, capital (money) is being moved globally with the ease of electronic transference and a rise in perceived investment opportunities. Developing countries are a popular place for investors to place their capital because of the enormous room for growth."""

G = "me-bed-2-beddzo2012-cp"
C, M = "passage", "mcq"
mcq = _h["mcq"]
ESSAY = _h["ESSAY"]

def cq(pos, stem, kp, model, marks=5):
    return dict(key=f"B{pos}", real=True, type=C, marks=marks, topic="Comprehension", group=G, pos=pos + 1, stem=stem + f" ({marks} marks)", key_points=kp, model=model)

def use(key, w, opts, exp, real=True):
    return mcq(key, f"Which sentence uses the word '{w}' correctly (in a way that shows its meaning)?", opts, "A", exp, real)

def prep(key, stem, opts, ans, exp, real=True):
    return mcq(key, "Choose the suitable preposition to fill in the blank: " + stem, opts, ans, exp, real)

MCQS = """Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. The primary purpose of the above passage is to: (A) argue for preservation of the natural surroundings (B) show the importance of urban planners in society (C) point out the failures of some university curricula (D) communicate the author's preference for urbanization
2. The urban planner primarily deals with: (A) maximizing use of every available space within a particular area (B) avoidance of legal problems when building infrastructures (C) finding for the client, suitable places for business investment (D) designing structures that do least damage to the environment
3. The tone of the above passage can best be described as: (A) Objective (B) Conciliatory (C) Skeptical (D) Apologetic
4. (New question) According to the first paragraph, which of these is given as an example of infrastructure? (A) wetlands (B) roads and bridges (C) landfills (D) zoning codes
5. In the passage, the word "landfills" as numbered [2] means: (A) sites for new city (B) sites for solid waste disposal (C) low land (D) high land
6. In the passage, the word "proposed" as numbered [3] means: (A) implemented (B) suggested (C) developed (D) ask for marriage
7. In paragraph 2, the description about urban planners can be best described as: (A) Argumentative (B) Indifferent (C) Annoying (D) Prescriptive
8. The closest meaning of the line "They must keep abreast of" as numbered [4] in the passage is: (A) keep improving (B) keep close to chest (C) stay up-to-date (D) be outmoded
9. "...builders and developers observe these codes and regulations." This excerpt from paragraph 2 refers to: (A) zoning codes (B) building codes (C) environmental regulations (D) all of the above
10. The word "suburban" as numbered [5] in the passage means: (A) undeveloped area (B) underground portion (C) mountainous area (D) city outskirts
11. Planners need to develop "transportation models" as numbered [6] in the passage means: (A) forecast of supply and demand for travel (B) forecast of metro network (C) forecast of commuter bus network (D) forecast use of human models to advertise transportation system
12. With reference to paragraph 3 of the above passage, what is the consequence when the suburban areas become more developed? (A) the standard of living in the city goes down significantly (B) more jobs are created outside the city area (C) neighbourhoods within the city become more congested (D) the need for public transport decreases considerably
13. Recognizing the demand for urban planners, colleges and universities offered courses in: (A) Transportation models planning (B) Urban or regional planning (C) Zoning and building codes planning (D) Public housing planning
14. In the above passage, the author portrays urban planners in society as: (A) handsome (B) useless (C) optional (D) important
15. (New question) According to the passage, why has the demand for urban planners grown? (A) Cities and industries keep growing while the environment must also be preserved. (B) Universities in the United States began offering more courses. (C) Builders and developers refuse to follow building codes. (D) Fewer people now live in suburban areas."""
KEY = "1 B, 2 A, 3 A, 4 B, 5 B, 6 B, 7 D, 8 C, 9 D, 10 D, 11 A, 12 B, 13 B, 14 D, 15 A"

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "The 2012 rupee crisis in Bhutan has been described by many as \"serious\". In your opinion what are the main causes of this crisis and as a teacher, how would you share some solutions with your students to overcome the problem as an individual citizen?",
     key_points=[("Introduction: what the rupee crisis was (Bhutan ran short of Indian rupees to pay for imports from India; the ngultrum is pegged to the rupee) and why it was serious", 4),
                 ("Causes: heavy imports from India (vehicles, fuel, construction materials, consumer goods), rapid growth of bank credit for housing, vehicles and consumption, government spending, trade deficit with India, hydropower construction-related imports and delays", 9),
                 ("Effects: RMA restrictions on rupee and loans, import ban on vehicles, slowdown in construction and business, hardship for traders and people", 4),
                 ("As a teacher: lessons and activities on saving, needs versus wants, buying local products, avoiding unnecessary loans and luxury imports, saving fuel, entrepreneurship, self-reliance", 7),
                 ("Personal view and conclusion: each citizen's habits add up to the national economy", 6)],
     model="""Outline (800-word essay):
Introduction - In 2012 Bhutan ran short of Indian rupees. Because almost all our imports come from India and the ngultrum is pegged to the rupee, banks could not meet the demand for rupees, and the Royal Monetary Authority had to limit rupee exchange and loans. Many called the situation serious because it touched every business and household.
Main causes - Bhutan imports far more from India than it exports to India: vehicles, fuel, construction materials, food and consumer goods. Bank credit grew very fast in the years before 2012, much of it for houses, vehicles and personal consumption, and every loan spent on imports drained rupees. Government spending also rose. The building of hydropower projects brought in rupees but also created large demand for imported materials and services, and delays meant the export earnings came later. Hydropower exports could not yet pay for all imports.
Effects - The RMA restricted loans for housing and vehicles and the government banned the import of some vehicles; construction slowed, businesses struggled and people could not easily get rupees for travel, study or medical treatment in India.
As a teacher - I would explain to students, in simple terms, how imports, loans and the rupee are linked, using everyday examples. Through lessons and projects I would teach the difference between needs and wants, the habit of saving, buying local products, avoiding unnecessary loans and luxury goods, saving fuel and electricity, and supporting local farmers and small businesses. School clubs could run savings schemes and "buy Bhutanese" campaigns, and students could interview shopkeepers about the crisis.
Personal view - The crisis was not only a problem for the government; the spending habits of thousands of individuals added up to it.
Conclusion - If each citizen lives within means, saves and supports local production, Bhutan can be more self-reliant and avoid such crises in future."""),
dict(key="NE3", real=False, new=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Modern education in Bhutan has completed more than a hundred years. In your opinion, what have been its greatest achievements, and what should be its priorities in the years ahead?",
     key_points=[("Introduction: beginnings of modern education (first modern school at Haa in 1914; growth under the Third King, the Father of Modern Education) and a clear stand", 4),
                 ("Achievements: schools across the country, free basic education, high enrolment and literacy, Bhutanese teachers, doctors, engineers and civil servants, Dzongkha and values in the curriculum, colleges and a university", 10),
                 ("Priorities: quality over quantity, relevant skills and jobs, technology, teacher development, values and culture, inclusive and equitable education (remote areas, special needs)", 10),
                 ("Personal view/ role of teachers", 3),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Modern education in Bhutan began with a small school at Haa in 1914 and grew quickly after the 1960s under His Majesty the Third Druk Gyalpo, the Father of Modern Education. More than a century later its achievements are great, but new challenges call for new priorities.
Achievements - Schools now reach almost every gewog; basic education is free; enrolment and literacy have risen from very low levels; boys and girls attend school in nearly equal numbers. Education has produced the Bhutanese teachers, doctors, engineers, civil servants and leaders who run the country. Dzongkha, history and values are part of the curriculum, and the country has its own colleges and university.
Priorities - The focus must move from numbers to quality: strong reading, mathematics and thinking skills. Education must prepare young people for real jobs through vocational and technical skills and entrepreneurship, reducing youth unemployment. Teachers need continuous training and support. Technology should be used well in every school, and the gap between urban and remote schools, and for children with disabilities, must be closed. Our language, culture and GNH values must stay at the heart of schooling.
Personal view - As a Dzongkha teacher I see my role in making students proud of our language while helping them think critically and creatively.
Conclusion - The first century of modern education built the nation; the next must build quality, skills and values together."""),
dict(cq(0, PASSAGE + "\n\n" + MCQS, [(x, 1) for x in KEY.split(", ")],
        "Answers: " + KEY + "\n1: the passage explains why urban planners are needed and in demand. 2: planners 'promote the best use of land and resources' - (a) is the only option close to this. 4: 'other kinds of infrastructure like roads and bridges'. 7: the paragraph lists what planners 'need to' and 'must' do - it prescribes. 9: 'these codes and regulations' = zoning codes, building codes and environmental regulations. 11: transportation models forecast how many people will travel and what transport is needed. 15: growth of urban and industrial centres plus the need to preserve the environment 'has given rise to growing demand for urban planners'.", marks=15),
     issues=["Q I 2: key (a) 'maximizing use of every available space' is the closest option to 'promote the best use of land and resources' - editor please confirm."]),
cq(1, "Question II. 1) By portraying the growing demand for urban planners in society, what does the author say about their role in urban and suburban areas? (re-marked from 8 to 5 marks)",
   [("Plan the best use of land and resources for residential, commercial, institutional and recreational purposes", 1.5),
    ("Deal with traffic congestion, air pollution and the impact of growth; plan schools, housing, roads and bridges; environmental issues (pollution, wetlands, forests, landfills)", 1.5),
    ("Advise on laws; make sure facilities meet changing needs and that builders follow zoning, building and environmental codes", 1),
    ("In suburban areas: growth creates jobs outside cities, so planners develop transport models and justify them to boards and the public", 1)],
   "The author shows urban planners as essential. In cities they plan the best use of land and resources for homes, business, institutions and recreation; they tackle traffic congestion, air pollution and the effects of growth; they plan schools, public housing, roads and bridges, and they help with environmental issues such as pollution control, wetlands, forests and the location of landfills. They advise on laws, make sure community facilities can meet changing needs, and see that builders follow zoning, building and environmental codes. In suburban areas, where growth creates new jobs outside the city, they plan public transport through transportation models and justify them to planning boards and the public."),
cq(2, "Question II. 2) The word \"proposed\" [3] in the excerpt can have more than one meaning. State two meanings of the word in two sentences of your own, and say which meaning it has in the passage. (re-marked from 2 to 5 marks; the last part is added)",
   [("Meaning 1: suggested/ put forward (a plan or idea) - with a correct sentence of the candidate's own", 2),
    ("Meaning 2: asked someone to marry (or: intended/ planned) - with a correct sentence of the candidate's own", 2),
    ("In the passage: suggested or planned (community facilities that are planned but not yet built)", 1)],
   "1. Proposed = suggested or put forward for consideration: The principal proposed a new timetable at the staff meeting.\n2. Proposed = asked someone to marry: Dorji proposed to Pema on her birthday.\n(Another accepted meaning: intended or planned - We proposed to leave early.)\nIn the passage 'proposed community facilities such as schools' means facilities that have been suggested or planned but not yet built."),
cq(3, "Question II. 3) If you were the urban planner for Thimphu city, what would you do? Describe the main plans you would make for the city. (first half of the printed 10-mark question, now 5 marks)",
   [("Land-use plan/ zoning: residential, commercial, institutional and green areas; control of building on unsafe land", 1.5),
    ("Traffic and transport: better public buses, parking, footpaths, cycling, bypass roads", 1.5),
    ("Environment and services: waste management and landfill, water and sewerage, protecting rivers and forests, parks", 1),
    ("Social facilities: schools, affordable housing, recreation; planning for population growth from migration", 1)],
   "As Thimphu's urban planner I would prepare a land-use plan with clear zones for housing, business, institutions and green spaces, and stop building on river banks and unsafe slopes. To ease traffic I would improve the city bus service, build parking, safe footpaths and cycle lanes, and plan bypass roads. I would plan proper waste collection and a safe landfill, reliable water and sewerage, and protect the Wang Chhu and the forests around the city with parks and open spaces. Because people keep moving into Thimphu, I would plan new schools, affordable housing and playgrounds for the growing population."),
cq(4, "Question II. 4) As the urban planner for Thimphu city, how would you justify your role and your plans to the public? (second half of the printed 10-mark question, now 5 marks)",
   [("Explain the problems the plans solve (traffic, pollution, unplanned growth, housing shortage) with facts and data", 1.5),
    ("Consult the public: meetings, surveys, media; listen to residents and change plans where needed", 1.5),
    ("Show benefits: safety, health, convenience, environment, economy, GNH; show results of earlier plans", 1),
    ("Transparency and following the law/ codes; working with the Thromde and planning board", 1)],
   "I would justify my role by showing people clearly what problems planning solves: traffic jams, air and river pollution, unsafe buildings and housing shortages, using data, maps and examples. I would hold public meetings, run surveys and use the media and social media to explain the plans, listen to residents' concerns and change plans where they are right. I would show the benefits - safer roads, cleaner air, better services, more green space and a city that supports Gross National Happiness - and point to results already achieved. By being open, following the law and working with the Thromde and planning board, I would earn public trust."),
mcq("C1-1", "\"I really have to go now. I have _________ the doctor.\"", ["a appointment to", "an appointment to", "a appointment with", "an appointment with"], "D",
    "'Appointment' begins with a vowel sound, so 'an'; we have an appointment 'with' a person."),
mcq("C1-2", "Pema's mother gave me ______ advice.", ["a", "an", "some", "many"], "C", "'Advice' is uncountable: it takes 'some', not 'a/an' or 'many'."),
mcq("C1-3", "\"Will you have some tea and biscuits?\" From the following phrases, choose what the speaker is doing.", ["making a suggestion", "asking permission", "offering to help", "offering food"], "D",
    "'Will you have ...?' is a polite way of offering something to eat or drink."),
mcq("C1-4", "Dorji: It is cold here. Sonam: I know. ______ place is very cold.", ["These", "This", "That", "Those"], "B", "'Place' is singular and near the speakers ('here'), so 'this'."),
mcq("C1-5", "\"I think that is _______ thing to say about your friend.\"", ["awful", "awfull", "a awful", "an awful"], "D", "A singular countable noun ('thing') needs an article; 'awful' begins with a vowel sound, so 'an awful'."),
prep("C2-1", "The bicycles at the shop are available ________ hire at Nu.50 an hour.", ["for", "on", "at", "by"], "A", "The fixed phrase is 'for hire'."),
prep("C2-2", "I have heard ________ that temple before.", ["of", "at", "on", "with"], "A", "'Hear of' something = know that it exists."),
prep("C2-3", "Winter reading programme is available _______ those above 8 years of age.", ["to", "at", "by", "on"], "A", "Something is 'available to' people who may use it."),
prep("CN1", "The students were waiting ______ the bus stop when it began to rain.", ["at", "in", "on", "into"], "A",
     "'At' is used for a point or place such as a bus stop.", real=False),
prep("C2-5", "The girl ________ jeans and brown jacket seems happy.", ["in", "on", "at", "by"], "A", "'In' + clothes describes what someone is wearing."),
use("C3-1", "naive", ["The naive boy believed every story the stranger told him.", "The mountain was so naive that nobody could climb it.", "She naive the letter before posting it.", "We need a naive knife to cut the meat."],
    "'Naive' means too ready to believe others; lacking experience of life."),
use("C3-2", "misconstrue", ["Please do not misconstrue my silence as agreement.", "The misconstrue of the bridge took two years.", "He was very misconstrue at the party.", "They misconstrue happily all evening in the garden."],
    "'Misconstrue' (verb) means to understand someone's words or actions wrongly."),
use("C3-3", "evolution", ["The evolution of the mobile phone over twenty years has been remarkable.", "She evolution her homework before dinner.", "The evolution teacher evolutioned the class.", "He felt very evolution after the long walk."],
    "'Evolution' (noun) means gradual development over time."),
dict(use("CN2", "meticulous", ["She keeps meticulous records of every student's attendance and marks.", "The meticulous storm destroyed many houses.", "He meticulous the floor every morning.", "The river was too meticulous to cross."],
         "'Meticulous' means very careful and paying attention to every detail.", real=False), new=True),
use("C3-5", "amorous", ["The amorous young man wrote love poems to his girlfriend every day.", "The amorous rock rolled down the hill.", "She was amorous at the loss of her money and wept.", "The amorous rain flooded the fields."],
    "'Amorous' means showing or feeling romantic love."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Read the extract given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Globalization: growing interconnection of countries in economics, politics and culture (e.g. a shirt made of materials and labour from many countries)", 5),
                 ("Better transport and telecommunication make it possible: people communicate and travel easily, the 'friction of distance' falls and the world shrinks", 5),
                 ("People move for homes, jobs or safety (mostly within/ between developing countries); capital moves electronically, especially to developing countries with room for growth", 4),
                 ("One paragraph, own words, within 100 words, correct language", 4)],
     model="""Title: A Shrinking World
Globalization is the growing interconnection of countries in economics, politics and culture; a single shirt may combine cotton, labour, ships and crews from several nations. Its key feature is better transport and telecommunication: phones, the internet and video calls link people instantly, and air travel crosses the world in hours, so distance matters less and the world seems to shrink. It also brings movement of people and money. Better awareness and transport let people migrate for homes, jobs or safety, mostly within or between developing countries, while capital moves electronically, often to developing countries that offer great room for growth."""),
]
