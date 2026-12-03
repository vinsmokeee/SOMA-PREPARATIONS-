"""ME B.Ed. Paper II (English Language) for GENERAL GRADUATES (B.Ed. General / Primary and B.Ed. Secondary), BCSE 2015 -
real paper (PDF from the RCSC past-papers page, all 9 pages present). In 2015 RCSC numbered it "Paper I: English for B.Ed
General Graduates"; it is loaded under the latest (2025) numbering and layout and ADDED to the paper's pattern: A essay
(30, about 1000 words); B comprehension - Q I 5 MCQ (5) + Q II 6 x 5 (30) = 35; C grammar and language 15; D precis 20
(150 words). Exam held 11 January 2016 (BCSE 2015; 3 hours + 15 minutes reading). Passage: extract from Malcolm Gladwell,
The Tipping Point (Paul Revere's ride). Precis: extract from Bill Bryson, A Short History of Nearly Everything (about 500
words; the discovery of Pluto's moon).
Layout change to follow 2025: the 2015 Section B Q 2 had nine questions (3, 4, 3, 3, 3, 2, 2+3, 2, 5 = 30). They are
re-grouped into 6 x 5 as in 2025 (same method as the 2018/2021 modules):
  B1 = Q2-1 ("hell to pay", 3 -> 5, now asks for the meaning and what it tells about the British plan);
  B2 = Q2-2 (what Revere did that night, 4 -> 5);
  B3 = Q2-3 + Q2-5 (results of the ride + why it became a legend, 3 + 3 -> 2 + 3);
  B4 = Q2-4 + Q2-6 (word-of-mouth epidemic + most successful form of marketing, 3 + 2 = 5);
  B5 = Q2-7 ("tip", 2 + 3 = 5, unchanged);
  B6 = Q2-8 + Q2-9 (title + 100-word summary of the chief idea, 2 + 5 -> 1 + 4).
Section A offered three topics (2025: two) - all three loaded (none is a repeat). Section C is asked as 4-option MCQs, as in
the 2018-2023 modules: Q 1 (choose the right word of a pair) and Q 3 (pronoun in parentheses) keep the paper's two choices
and add two wrong forms; Q 2 is loaded as printed.
No repeats: no stem, essay theme, passage or precis matches a live B.Ed. English item (bedstems.json) or the 2014 paper
(me_bed2_general_2014.py). Nothing replaced.
Keys checked on the web (editor please confirm):
- B Q I-1 livery stable: a stable where owners pay to have their horses kept (boarded), or where horses are let for hire -
  key (b); (c) "people keep their horses" describes any stable (Wikipedia "Livery yard" https://en.wikipedia.org/wiki/Livery_yard ;
  Merriam-Webster "livery stable" https://www.merriam-webster.com/dictionary/livery%20stable).
- B Q I-4 "spirited across" = taken away secretly/quietly - key (b) (Dictionary.com "spirit away"
  https://www.dictionary.com/browse/spirit-away ; Oxford Learner's "spirit" https://www.oxfordlearnersdictionaries.com/definition/english/spirit_2).
- B Q I-5 antonym of "foray" (a sudden raid, or a venture into something new) - key (c) abstention (refraining): (a)
  pillage is a near-synonym, (d) entry is close in meaning, (b) "away" is not a noun of the same kind (Merriam-Webster
  "foray" https://www.merriam-webster.com/dictionary/foray ; Dictionary.com "foray" https://www.dictionary.com/browse/foray).
  FLAG for the editor: the item is weak (no true antonym offered) but (c) is the only defensible key.
Text repairs (printing slips): "HMS Hoyne" -> "HMS Boyne" (Gladwell's text, quoted at https://www.sheilaomalley.com/?p=3097),
"Mcdford" -> "Medford", "word of-mouth" -> "word-of-mouth", "celling my friends" -> "telling my friends", full stop after
"American Revolution"; Q2-3 "Revere's midnight run" -> "midnight ride"; Section C "chose the word" -> "choose the word".
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2023.py"))

BATCH = "ME B.Ed. Paper II (General Graduates, English): BCSE 2015, batch 1"
GROUP_TAG = "bedgen2015"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-general-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the extract from Malcolm Gladwell's The Tipping Point - How Little Things Can Make a Big Difference and answer the questions that follow.\n\n" + """On the afternoon of April 18, 1775, a young boy who worked at a livery stable in Boston overheard one British army officer say to another something about "hell to pay tomorrow." The stable boy ran with the news to Boston's North End, to the home of a silversmith named Paul Revere. Revere listened gravely; this was not the first rumor to come his way that day. Earlier, he had been told of an unusual number of British officers gathered on Boston's Long Wharf, talking in low tones. British crewmen had been spotted scurrying about in the boats tethered beneath the HMS Somerset and the HMS Boyne in Boston Harbor. Several other sailors were seen on shore that morning, running what appeared to be last-minute errands. As the afternoon wore on, Revere and his close friend Joseph Warren became more and more convinced that the British were about to make the major move that had long been rumored - to march to the town of Lexington, northwest of Boston, to arrest the colonial leaders John Hancock and Samuel Adams, and then on to the town of Concord to seize the stores of guns and ammunition that some of the local colonial militia had stored there.

What happened next has become part of historical legend, a tale told to every American schoolchild. At ten o'clock that night, Warren and Revere met. They decided they had to warn the communities surrounding Boston that the British were on their way, so that local militia could be roused to meet them. Revere was spirited across Boston Harbor to the ferry landing at Charlestown. He jumped on a horse and began his "midnight ride" to Lexington. In two hours, he covered thirteen miles. In every town he passed through along the way - Charlestown, Medford, North Cambridge, Menotomy - he knocked on doors and spread the word, telling local colonial leaders of the oncoming British, and telling them to spread the word to others. Church bells started ringing. Drums started beating. The news spread like a virus, as those informed by Paul Revere sent out riders of their own, until alarms were going off throughout the entire region. The word was in Lincoln, Massachusetts, by one A.M., in Sudbury by three, in Andover, forty miles northwest of Boston, by five A.M., and by nine in the morning had reached as far west as Ashby, near Worcester. When the British finally began their march toward Lexington on the morning of the nineteenth, their foray into the countryside was met - to their utter astonishment - with organized and fierce resistance. In Concord that day, the British were confronted and soundly beaten by the colonial militia, and from that exchange came the war known as the American Revolution.

Paul Revere's ride is perhaps the most famous historical example of a word-of-mouth epidemic. A piece of extraordinary news traveled a long distance in a very short time, mobilizing an entire region to arms. Not all word-of-mouth epidemics are this sensational, of course. But it is safe to say that word of mouth is - even in this age of mass communications and multimillion-dollar advertising campaigns - still the most important form of human communication. Think, for a moment, about the last expensive restaurant you went to, the last expensive piece of clothing you bought, and the last movie you saw. In how many of those cases was your decision about where to spend your money heavily influenced by the recommendation of a friend? There are plenty of advertising executives who think that precisely because of the sheer ubiquity of marketing efforts these days, word-of-mouth appeals have become the only kind of persuasion that most of us respond to anymore.

But for all that, word of mouth remains very mysterious. People pass on all kinds of information to each other all the time. But it's only in the rare instance that such an exchange ignites a word-of-mouth epidemic. There is a small restaurant in my neighborhood that I love and that I've been telling my friends about for six months. But it's still half empty. My endorsement clearly isn't enough to start a word-of-mouth epidemic, yet there are restaurants that to my mind aren't any better than the one in my neighborhood that open and within a matter of weeks are turning customers away. Why is it that some ideas and trends and messages "tip" and others don't?"""

PRECIS = """Astronomers these days can do the most amazing things. If someone struck a match on the Moon, they could spot the flare. From the tiniest throbs and wobbles of distant stars they can infer the size and character and even potential habitability of planets much too remote to be seen - planets so distant that it would take us half a million years in a spaceship to get there. With their radio telescopes they can capture wisps of radiation so preposterously faint that the total amount of energy collected from outside the solar system by all of them together since collecting began (in 1951) is "less than the energy of a single snowflake striking the ground," in the words of Carl Sagan.

In short, there isn't a great deal that goes on in the universe that astronomers can't find when they have a mind to. Which is why it is all the more remarkable to reflect that until 1978 no one had ever noticed that Pluto has a moon. In the summer of that year, a young astronomer named James Christy at the U.S. Naval Observatory in Flagstaff, Arizona, was making a routine examination of photographic images of Pluto when he saw that there was something there - something blurry and uncertain but definitely other than Pluto. Consulting a colleague named Robert Harrington, he concluded that what he was looking at was a moon. And it wasn't just any moon. Relative to the planet, it was the biggest moon in the solar system.

This was actually something of a blow to Pluto's status as a planet, which had never been terribly robust anyway. Since previously the space occupied by the moon and the space occupied by Pluto were thought to be one and the same, it meant that Pluto was much smaller than anyone had supposed - smaller even than Mercury. Indeed, seven moons in the solar system, including our own, are larger.

Now a natural question is why it took so long for anyone to find a moon in our own solar system. The answer is that it is partly a matter of where astronomers point their instruments and partly a matter of what their instruments are designed to detect, and partly it's just Pluto. Mostly it's where they point their instruments. In the words of the astronomer Clark Chapman: "Most people think that astronomers get out at night in observatories and scan the skies. That's not true. Almost all the telescopes we have in the world are designed to peer at very tiny little pieces of the sky, way off in the distance to see a quasar or hunt for black holes or look at a distant galaxy. The only real network of telescopes that scans the skies has been designed and built by the military."

We have been spoiled by artists' renderings into imagining a clarity of resolution that doesn't exist in actual astronomy. Pluto in Christy's photograph is faint and fuzzy - a piece of cosmic lint - and its moon is not the romantically backlit, crisply delineated companion orb you would get in a National Geographic painting, but rather just a tiny and extremely indistinct hint of additional fuzziness. Such was the fuzziness, in fact, that it took seven years for anyone to spot the moon again and thus independently confirm its existence."""

G = "me-bed-2-bedgen2015-cp"
C, M = "passage", "mcq"
mcq, pair = _h["mcq"], _h["pair"]

def cq(pos, stem, kp, model):
    return dict(key=f"B{pos}", real=True, type=C, marks=5, topic="Comprehension", group=G, pos=pos + 1, stem=stem + " (5 marks)", key_points=kp, model=model)

def fill(key, stem, opts, ans, exp):
    return mcq(key, "Choose the most suitable answer to complete the sentence: " + stem, opts, ans, exp)

def pron(key, sent, opts, ans, exp):
    return mcq(key, "Choose the correct form of the pronoun: " + sent, opts, ans, exp)

ESSAY = _h["ESSAY"]

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "What is plagiarism? Make sure to define it and explain what the consequences should be if a student is caught cheating.",
     key_points=[("Definition: presenting another person's words, ideas or work as one's own without acknowledgement; forms (copy-paste, paraphrase without citation, buying/ outsourcing work, self-plagiarism, AI-written work passed off as own)", 6),
                 ("Why students plagiarise (pressure for marks, poor time management, weak writing and referencing skills, easy internet access) and why it is wrong (dishonesty, unfair to others, no learning)", 6),
                 ("Consequences that should follow: graded and fair - warning and counselling and a redo for a first, minor case; zero for the work; for repeated/ serious cases suspension, loss of the qualification; recorded and consistent", 9),
                 ("Prevention: teaching citation and academic integrity, honour codes, assessment design, plagiarism-detection tools, teachers as role models", 5),
                 ("Conclusion", 4)],
     model="""Outline (1000-word essay):
Introduction and definition - Plagiarism is using another person's words, ideas, data or creative work and presenting them as one's own without acknowledging the source. It includes copying and pasting from the internet, paraphrasing without citing, copying a friend's assignment, buying or outsourcing work, re-submitting one's own old work as new, and handing in machine-written text as one's own. It is a form of cheating and academic dishonesty.
Why it happens - Pressure for marks and jobs, last-minute work, weak writing and referencing skills, and the ease of copying from the internet; some students do not even know how to cite.
Why it is serious - It is theft of intellectual property and lying about one's ability; it is unfair to honest students; the cheater learns nothing; and a society whose graduates cheat cannot trust its doctors, engineers or teachers.
What the consequences should be - They should be fair, consistent and proportionate. A first, minor case (often from ignorance) should bring a warning, counselling and the chance to redo the work, with teaching on how to cite. Deliberate copying should earn zero for the work and a record in the student's file. Repeated or serious cheating (in examinations, theses, buying work) should lead to suspension or expulsion, and a degree obtained by fraud can be withdrawn. Parents should be informed and rules published in advance so that everyone knows them.
Prevention - Teach referencing and academic integrity from school level; honour codes; assignments that require personal reflection and drafts; similarity-checking software; teachers who themselves acknowledge sources.
Conclusion - Punishment alone will not end plagiarism; clear rules, firm and fair consequences and a culture of honesty together make students value their own original work."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Abraham Lincoln said, \"I do not think much of a man who is not wiser today than he was yesterday.\" Lifelong learning hinges on the premise that learning does not stop when school stops. As young teacher graduates it is important to make a commitment to learn something new every day; you may not enjoy what you discover but you may be able to apply that knowledge. How does this apply to your own learning philosophy?",
     key_points=[("Introduction: meaning of the quotation and of lifelong learning", 4),
                 ("Own learning philosophy stated clearly (learning as daily, self-directed, reflective, never finished)", 6),
                 ("Why lifelong learning matters for a teacher: changing knowledge, curriculum and technology, new learners' needs, role model for students", 7),
                 ("How I will keep learning: reading, professional development, peers and PLCs, action research, reflection, learning from students and from mistakes, even unpleasant discoveries", 8),
                 ("Conclusion", 5)],
     model="""Outline (1000-word essay):
Introduction - Lincoln's words mean that a person should grow a little wiser each day; standing still is falling behind. Lifelong learning is the idea that learning continues long after the last examination.
My learning philosophy - I see learning as a daily habit rather than a stage of life: curious, self-directed and reflective. Every experience, pleasant or not, can teach something - a failed lesson teaches as much as a successful one.
Why it matters for a teacher - Knowledge, curricula and technology change fast; today's learners differ from those of ten years ago; a teacher who stops learning soon teaches outdated content in outdated ways. Students copy what we do, so a teacher who keeps learning shows them how to learn.
How I will practise it - Read widely (books, journals, news); join professional development and professional learning communities; observe and learn from colleagues; carry out small action research in my class; reflect in a journal after lessons; learn from my students' questions and feedback; learn new skills such as ICT tools, a musical instrument or another language. Some discoveries will be uncomfortable - finding that a favourite method does not work - but I will apply the lesson.
Conclusion - Graduation is a beginning, not an end. If I am wiser each day than the day before, my students will benefit, and I will model the lifelong learning I hope to inspire in them."""),
dict(key="E3", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Education is recognized as vital to the development of any country, yet discussions around the world center on how school and university education does not cater to the social and economic needs of society. Discuss.",
     key_points=[("Introduction: role of education in national development; the criticism stated", 4),
                 ("Ways education falls short: exam- and theory-heavy, weak skills (practical, technical, soft skills), mismatch with the job market, graduate unemployment, weak values and civic preparation", 9),
                 ("Bhutan's context: youth/ graduate unemployment, preference for white-collar jobs, TVET image, rural-urban issues; reforms (GNH-infused education, TVET, curriculum reform, Bhutan Baccalaureate)", 7),
                 ("Ways forward: relevant curriculum, TVET and entrepreneurship, industry links and internships, career guidance, values and life skills, teacher quality", 6),
                 ("Balanced conclusion", 4)],
     model="""Outline (1000-word essay):
Introduction - Education builds the knowledge, skills and values a nation needs to grow. Yet around the world employers, parents and governments complain that schools and universities do not prepare young people for the real needs of society and the economy.
Where education falls short - Too much theory and rote memorisation for examinations; little practical, technical and problem-solving work; weak soft skills (communication, teamwork, initiative); courses that do not match the job market, so graduates are unemployed while industries lack skilled workers; too little preparation for civic life, values and wellbeing.
Bhutan - Rising youth and graduate unemployment; many graduates prefer civil-service jobs; vocational training has had a low image; skilled work in construction and hydropower has often been done by foreign workers. Reforms are responding: GNH-infused education, strengthened TVET, curriculum reform and new approaches in schools.
The other side - Education is not only for jobs: it also builds citizens, culture and character; the economy itself must create jobs; and rapid change makes exact matching impossible, so general, flexible skills matter.
Ways forward - Update curricula with employers; expand and respect TVET and entrepreneurship education; internships and apprenticeships; career guidance from school; teach life skills, values and digital skills; invest in teacher quality.
Conclusion - The criticism is largely justified, but the answer is to make education more relevant, practical and value-based rather than to doubt its importance."""),
cq(0, PASSAGE + """

Question I (5 x 1 = 5 marks). Write the letter of the correct answer, e.g. 6 (c).
1. A livery stable is a place where
(a) uniforms are kept (b) owners pay to keep their horses (c) people keep their horses (d) war horses are trained
2. HMS Somerset and HMS Boyne are examples of
(a) boats (b) submarines (c) galleons (d) ships
3. "He knocked on doors and spread the word, telling local colonial leaders of the oncoming British, and telling them to spread the word to others." This is an example of
(a) word of mouth communication (b) communication (c) gossip (d) recommendation
4. "Revere was spirited across Boston Harbor to the ferry landing at Charlestown." Choose the most likely synonym for the word spirited.
(a) rowed slowly (b) taken away quietly (c) rowed quickly (d) moved quickly
5. Choose the most apt antonym for the word foray.
(a) pillage (b) away (c) abstention (d) entry""",
   [("1 (b)", 1), ("2 (d)", 1), ("3 (a)", 1), ("4 (b)", 1), ("5 (c)", 1)],
   "1 (b)  2 (d)  3 (a)  4 (b)  5 (c)\n1: a livery stable keeps (boards) horses for their owners for a fee, or lets horses for hire. 2: HMS ('His Majesty's Ship') - warships, distinct from the small boats tethered beneath them. 3: news passed from person to person - word-of-mouth communication (the passage's own term). 4: 'spirit away/ across' = take somewhere quietly and secretly. 5: a foray is a sudden raid or venture into something; abstention (holding back from acting) is the opposite."),
cq(1, "Question II. 1. A young boy who worked at a livery stable in Boston overheard one British army officer say to another something about \"hell to pay tomorrow.\" What do you think the quoted phrase means, and what did it suggest to Revere about the British plans?",
   [("Meaning: there would be serious trouble/ severe punishment or fighting the next day", 2.5),
    ("What it suggested: the British were about to make a major move - march to Lexington to arrest Hancock and Adams and on to Concord to seize the militia's guns and ammunition (it confirmed the other rumours)", 2.5)],
   "\"Hell to pay\" means there will be serious trouble - severe punishment, anger or violence. Said by a British officer, it meant that something harsh would happen the next day. To Revere it confirmed the other signs he had seen that day (officers talking in low tones, crewmen busy in the boats, sailors running errands): the British were about to march to Lexington to arrest the colonial leaders Hancock and Adams and then to Concord to seize the militia's guns and ammunition."),
cq(2, "Question II. 2. Explain what Revere did at night to mobilise the entire region to arms.",
   [("Met Warren at ten and decided to warn the towns so that the militia could be roused", 1),
    ("Crossed the harbour to Charlestown and rode thirteen miles to Lexington in two hours", 1.5),
    ("In every town knocked on doors, told local colonial leaders the British were coming and asked them to pass the word on", 1.5),
    ("Result: others sent their own riders, bells and drums sounded, and the alarm spread across the region", 1)],
   "At ten o'clock that night Revere met Joseph Warren and they decided to warn the towns around Boston so that the local militia could be ready. Revere was secretly taken across Boston Harbor to Charlestown, got on a horse and rode thirteen miles to Lexington in two hours. In every town on the way - Charlestown, Medford, North Cambridge, Menotomy - he knocked on doors and told the local leaders that the British were coming, and asked them to spread the news. They sent out riders of their own, church bells rang and drums beat, so that the alarm reached the whole region by morning."),
cq(3, "Question II. 3. (a) What did Revere's midnight ride and the events that followed result in? (b) Why has the story of Paul Revere become a historical legend in America?",
   [("(a) The British met organised, fierce resistance; they were beaten at Concord, and this began the American Revolution (War of Independence)", 2),
    ("(b) His ride roused a whole region in a few hours and led to the first victory and the birth of the nation; it is a dramatic, heroic tale of courage taught to every schoolchild", 3)],
   "(a) When the British marched on Lexington the next morning they were astonished to meet organised and fierce resistance; at Concord the colonial militia beat them, and this clash started the American Revolution. (b) The story became a legend because one man's brave night ride spread the alarm across a whole region in a few hours and made possible the first victory of the war that created the United States. It is dramatic and heroic - a lone rider warning the people of danger - so it is told to every American schoolchild as part of the nation's founding story."),
cq(4, "Question II. 4. (a) Explain in your own words what a word-of-mouth epidemic is. (b) What is the most successful form of marketing according to the narrator?",
   [("(a) Information/ an idea passed from person to person that spreads very quickly and widely, like a contagious disease, reaching many people in a short time (e.g. Revere's news)", 3),
    ("(b) Word of mouth - recommendation by a friend or someone we know; many advertisers think it is the only persuasion people still respond to", 2)],
   "(a) A word-of-mouth epidemic happens when a piece of news, an idea or a product is passed on by people talking to each other, and each person tells others, so that it spreads very fast and very far, like an infectious disease - as Revere's warning spread through the whole region in one night. (b) According to the narrator, the most successful form of marketing is word of mouth: the personal recommendation of a friend. Because people are surrounded by advertising, many advertising executives think recommendations are the only kind of persuasion most people still respond to."),
cq(5, "Question II. 5. \"Why is it that some ideas and trends and messages \"tip\" and others don't?\" What does the word \"tip\" mean? Explain the point the author is trying to make in the last paragraph. (2 + 3 marks)",
   [("Meaning of 'tip': to reach the point where something suddenly spreads widely/ becomes very popular (passes a 'tipping point')", 2),
    ("Point: word of mouth is mysterious - people share information all the time but only rarely does it spark an epidemic", 1.5),
    ("Example: his praise of a good restaurant did not fill it, while no better restaurants became crowded within weeks; he asks what makes the difference", 1.5)],
   "To \"tip\" means to cross a critical point after which something suddenly spreads very widely and quickly, like an epidemic - the 'tipping point'. In the last paragraph the author says that although people pass on information all the time, only rarely does it start a word-of-mouth epidemic, and nobody quite knows why. His own example shows this: he has praised a small restaurant to his friends for six months and it is still half empty, while other restaurants that are no better become so popular within weeks that they turn customers away. He raises the question his book sets out to answer: what makes some ideas and trends spread while others do not."),
cq(6, "Question II. 6. Suggest a suitable title for the extract and summarise its chief idea in about 100 words. (1 + 4 marks)",
   [("A suitable, short title (e.g. 'The Power of Word of Mouth', 'How News Tips')", 1),
    ("Revere's ride as an example: news spread person to person through a whole region overnight and roused the militia", 1.5),
    ("Word of mouth is still the most important and persuasive form of communication, even in an age of advertising", 1),
    ("But it is mysterious: only some messages 'tip' into epidemics; within about 100 words, own words", 0.5),
    ("Clear, connected summary in own words", 1)],
   "Title: The Mystery of Word of Mouth\nSummary: In 1775 Paul Revere learned that British troops were about to march on Lexington and Concord. Riding through the night, he warned leaders in every town, who passed the news on, so that by morning the whole region was alarmed and the militia defeated the British, starting the American Revolution. The author calls this the most famous example of a word-of-mouth epidemic. Even today, in an age of mass advertising, recommendations from people we know remain the most powerful form of communication. Yet word of mouth is mysterious: most information we pass on goes nowhere, and only rarely does a message 'tip' and spread widely. (about 110 words)"),
pair("C1-1", "\"My summer (cloths, clothes) are loose and light.\"", ["cloths", "clothes", "clothings", "clothe"], "B", "'Clothes' are garments we wear; 'cloths' are pieces of fabric (e.g. cleaning cloths); 'clothing' has no plural and 'clothe' is a verb."),
pair("C1-2", "\"Each of the newcomers (was, were) welcomed to the city.\"", ["was", "were", "are", "have been"], "A", "'Each' is the subject and is singular ('of the newcomers' does not change it), and the sentence is in the past: 'was'."),
pair("C1-3", "\"Most of the essays (was, were) graded.\"", ["was", "were", "is", "has been"], "B", "With 'most of' the verb agrees with the noun after 'of': 'the essays' is plural, so 'were'."),
pair("C1-4", "\"Sonam was happy to (accept, except) his invitation to the party.\"", ["accept", "except", "excepted", "acception"], "A", "'Accept' means to agree to take; 'except' means apart from."),
pair("C1-5", "\"Does anybody on the bus (speak, speaks) Chinese?\"", ["speak", "speaks", "spoke", "speaking"], "A", "After the auxiliary 'does' the main verb takes its base form: 'Does anybody speak ...?'"),
fill("C2-1", "A remarkably ______ plant, the soybean yields not only dairy-like products, but also flour, cooking oil, and sprouts.", ["imperishable", "resistant", "incessant", "versatile"], "D", "'Versatile' means having many different uses - matching the list of products."),
fill("C2-2", "Often, politics along communal lines prove to be ______ and in the long term ______ to the unity of the country.", ["divisive ... detrimental", "diverse ... dangerous", "interesting ... positive", "effective ... strengthening"], "A", "Communal politics splits people (divisive) and harms (is detrimental to) national unity; both words must be negative and 'detrimental to' fits the preposition."),
fill("C2-3", "Because King Philip's desire to make Spain the dominant power in sixteenth-century Europe ran counter to Queen Elizabeth's insistence on autonomy for England, ______ was ______.", ["reconciliation ... assured", "warfare ... avoidable", "ruination ... impossible", "conflict ... inevitable"], "D", "Two opposed ambitions ('ran counter to') make conflict certain: 'conflict was inevitable'."),
fill("C2-4", "Sita's radical ideas were frowned on by most of her co-workers, who found them too ______ for their conservative tastes.", ["unorthodox", "meticulous", "precise", "incoherent"], "A", "'Radical' ideas that offend conservative tastes are unorthodox (not following accepted beliefs)."),
fill("C2-5", "______ helps separate the chaff from the grain.", ["Whistling", "Fanning", "Winnowing", "Whipping"], "C", "Winnowing is the process of separating grain from chaff by letting the wind or a current of air blow the light chaff away."),
pron("C3-1", "\"Don't worry; my stepmother will take you and (I, me) home.\"", ["I", "me", "myself", "mine"], "B", "'You and me' is the object of 'take', so the object pronoun 'me' is needed (test: 'take me home')."),
pron("C3-2", "\"It's a shame that the boys hurt (themselves, theirselves) last night.\"", ["themselves", "theirselves", "theirself", "themself"], "A", "The reflexive pronoun for 'the boys' is 'themselves'; 'theirselves' and 'theirself' are not standard English."),
pron("C3-3", "\"Sonam asked my mother and (she, her) to help.\"", ["she", "her", "hers", "herself"], "B", "'My mother and her' is the object of 'asked', so the object pronoun 'her' is used (test: 'asked her to help')."),
pron("C3-4", "\"Peggy the dog will bring the ball to (him, he).\"", ["him", "he", "his", "himself"], "A", "After a preposition ('to') the object pronoun is used: 'to him'."),
pron("C3-5", "\"To (who, whom) is the letter addressed?\"", ["who", "whom", "whose", "which"], "B", "After a preposition ('to') the object form 'whom' is used."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Given below is an extract from Bill Bryson's A Short History of Nearly Everything (approximately 500 words). Read it carefully and write a précis in not more than 150 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Astronomers' amazing abilities: they can detect a match struck on the Moon, infer distant planets and capture extremely faint radiation", 4),
                 ("Yet Pluto's moon was found only in 1978 (James Christy); relative to its planet it is the largest moon, and its discovery showed Pluto is far smaller than thought (smaller than Mercury)", 5),
                 ("Reasons for the delay: telescopes look at tiny distant patches of sky, not scanning nearby space; real images are faint and fuzzy (confirmation took seven years)", 5),
                 ("One paragraph, own words, within 150 words, correct language", 4)],
     model="""Title: The Moon Nobody Noticed
Modern astronomers can achieve astonishing things: they could see a match struck on the Moon, work out the nature of planets too distant to see, and collect radiation so faint that all of it together holds less energy than a falling snowflake. It is therefore surprising that nobody knew Pluto had a moon until 1978, when James Christy noticed a blurred shape beside the planet in routine photographs. Compared with the size of its planet, it is the largest moon in the solar system, and its discovery showed that Pluto is much smaller than believed - smaller than Mercury - weakening its claim to be a planet. The moon was missed mainly because most telescopes study tiny, distant patches of sky rather than scanning nearby space, and because real astronomical images are faint and fuzzy, unlike artists' pictures; even confirming it took seven years. (about 145 words)"""),
]
