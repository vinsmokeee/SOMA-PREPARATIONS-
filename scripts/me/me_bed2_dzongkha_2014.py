"""ME B.Ed. Paper II (English Language) for DZONGKHA GRADUATES, BCSE 2014 - real paper (PDF from the RCSC past-papers page,
sent for the B.Ed. older-years round 2, 3 Dec 2026). Exam held 5 January 2015 (BCSE-B.Ed. Graduates Examination 2014).
In 2014 RCSC numbered this paper "Paper I: English for B.Ed Dzongkha Graduates"; it is loaded under the latest (2025)
numbering and layout and ADDED to the paper's pattern: A essay any 1 of 3 (30, about 800 words); B comprehension - Q I
15 MCQ (15) + Q II 4 x 5 (20) = 35; C language and grammar 15 (all asked as 4-option MCQs as in 2025); D precis 20.
All 10 numbered pages present (the PDF has 12 pages: a cover page whose text is printed over an older cover, then pages 1-10).
Passage: "Google" (no author printed in the paper).
Re-layout to the 2025 marks:
- B Q II was printed as four questions 6 + 6 + 5 + 3 = 20; re-marked to 5 + 5 + 5 + 5 as in 2025.
- C was printed as Q I 10 sentence-completion MCQs (10) + Q II "use the following words in sentences which illustrate their
  meaning" (lenient, superfluous, tedious, moribund, conspicuous; 5). Q II is asked as five 4-option MCQs ("which sentence
  uses the word correctly?"), so Section C is 15 one-mark MCQs as in 2025.
- D precis: limit already 100 words; a short title is added (2025 layout).
Replaced by new questions of the same kind (marked new):
- B Q I 11 ('cluttered': "not pleasant" and "not clear" are both arguable; no option says crowded/ untidy) -> new item 11.
- B Q I 12 (what attracted people: (b) its new design and (c) its usefulness - "great search results" - are both in the
  passage) -> new item 12.
- C Q I 9 ("If you ____ get a move on, we'll miss our connection": (a) don't is the intended key but (b) can't also makes a
  grammatical, sensible sentence) -> CN1.
Corrected: C Q I 10 printed "Scarcely ____ taken off, than the plane ..."; the correct pair is "scarcely ... when", so the
stem reads "when" (the key, "had we", is unchanged).
Kept as printed: the precis extract (adapted from John Ruskin, "The Crown of Wild Olive") keeps RCSC's wording, including
"the principal object of his health".
Repeats: none (checked against the live B.Ed. stems, the 2015 paper of this round and the 2014 English for General
Graduates paper).
Answer keys and model answers were written by Claude: please check before publishing.
Sources for the essay model answers: Domestic Violence Prevention Act of Bhutan 2013 (Judiciary of Bhutan,
https://judiciary.gov.bt/storage/files/1/Domestic_Violence_Prevention_Act_of_Bhutan_2013eng10th.pdf); NCWC as competent
authority for the DVPA and the Child Care and Protection Act (NCWC, https://ncwc.gov.bt/notifications/94); Narcotic Drugs,
Psychotropic Substances and Substance Abuse Act of Bhutan 2015 and the Bhutan Narcotic Control Authority (Office of the
Attorney General, https://oag.gov.bt/language/en/resources/narcotic-drugspsychotropic-substance-substance-abuse-act-of-bhutande/ ;
WHO MiNDbank, https://extranet.who.int/mindbank/collection/country/bhutan/substance_abuse_legislation).
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2023.py"))

BATCH = "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1"
GROUP_TAG = "beddzo2014"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-dzongkha-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the passage below and answer the questions that follow.\n\n" + """You know that you're doing something big when your company name becomes a verb. Ask Xerox. In 1959 they created the first plain paper copy machine. It was one of the most successful products ever. The company name Xerox grew into a verb that means "to copy," as in "Bob, can you Xerox this for me?" Around 50 years later, the same thing happened to Google. Their company name grew into a verb that means "to do an internet search." Now everyone and their grandma knows what it means to Google it.

Unlike Xerox, Google wasn't the first company to invent their product, not by a long shot. Lycos released their search engine in 1993. Yahoo! came out in 1994. AltaVista began serving results in 1995. Google did not come out until years later, in 1998. Though a few years difference may not seem like much, this is a major head start in the fast moving world of tech. So how did Google do it? How did they overtake their competitors who had such huge leads in time and money? Maybe one good idea made all the difference.

There are millions and millions of sites on the internet. How does a search engine know which ones are relevant to your search? This is a question that great minds have been working on for decades. To understand how Google changed the game, you need to know how search engines worked in 1998. Back then most websites looked at the words in your query. They counted how many times those words appeared on each page. Then they might return pages where the words in your query appeared the most. This system did not work well and people often had to click through pages and pages of results to find what they wanted.

Google was the first search engine that began considering links. Links are those blue underlined words that take you to other pages when you click on them. Larry Page, cofounder of Google, believed that meaningful data could be drawn from how those links connect. Page figured that websites with many links pointing at them were more important than those that had few. He was right. Google's search results were much better than their rivals. They would soon become the world's most used search engine.

It wasn't just the great search results that led to Google becoming so well liked. It also had to do with the way that they presented their product. Most of the other search engines were cluttered. Their home pages were filled with everything from news stories to stock quotes. But Google's homepage was, and still is, clean. There's nothing on it but the logo, the search box, and a few links. It almost appears empty. In fact, when they were first testing it, users would wait at the home page and not do anything. When asked why, they said that they were, "waiting for the rest of the page to load." People couldn't imagine such a clean and open page as being complete. But the fresh design grew on people once they got used to it.

These days Google has its hands in everything from self-driving cars to helping humans live longer. Though they have many other popular products, they will always be best known for their search engine. The Google search engine has changed our lives and our language. Not only is it a fantastic product, it is a standing example that one good idea (and a lot of hard work) can change the world."""

PRECIS = """It is physically impossible for a well-educated, intellectual, or brave man to make money the chief object of his thoughts just as it is for him to make his dinner the principal object of his health. All healthy people like their dinners, but their dinner is not the main object of their lives. So all healthy minded people who like making money ought to like it and enjoy the sensation of winning it; it is something better than money.

A good soldier, for instance, mainly wishes to do his fighting well. He is glad of his pay - very properly so and justly grumbles when you keep him ten years without it - still, his main mission of life is to win battles, not to be paid for winning them. So of clergymen. The clergyman's object is essentially religion and preaching not to be paid for preaching. So of doctors. They like fees no doubt - ought to like them; yet if they are dedicated and well-educated the entire object to their lives is not fees. They on the other hand, desire to cure the sick; and if they are good doctors and the choice were fairly left to them, would rather cure their patient and lose their fee than kill him and get it. And so with all the other brave and rightly trained men: their work is first, their fee second - very important always; but still second.

A good clergyman is more interested in the moral welfare of his people than his returns. A doctor (good) values the care of his patient far more than his fees. Thus with all the well-educated, intellectual persons, their work is first, money next."""

G = "me-bed-2-beddzo2014-cp"
C, M = "passage", "mcq"
mcq = _h["mcq"]
ESSAY = _h["ESSAY"]

def cq(pos, stem, kp, model, marks=5):
    return dict(key=f"B{pos}", real=True, type=C, marks=marks, topic="Comprehension", group=G, pos=pos + 1, stem=stem + f" ({marks} marks)", key_points=kp, model=model)

def use(key, w, opts, exp):
    return mcq(key, f"Which sentence uses the word '{w}' correctly (in a way that shows its meaning)?", opts, "A", exp)

MCQS = """Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. Which event happened last? (A) Lycos released their search engine. (B) Yahoo! released their search engine. (C) Google released their search engine. (D) Xerox released their copy machine.
2. Which statement would the author of this text most likely disagree with? (A) Part of Google's success is due to the design of their homepage. (B) Google succeeded by following examples of others in their field. (C) Google wasn't the first search engine, but it was the best. (D) Google's success may not have been possible without Larry Page.
3. Which best expresses the main idea of the third paragraph? (A) There are lots and lots of websites connected to the internet. (B) Google created a better way to organize search results. (C) Many smart people have worked on search engines over the years. (D) Older search engines used unreliable methods to order results.
4. What is the author's main purpose in writing this article? (A) To explain how Google overtook its rivals (B) To compare and contrast Google and Xerox (C) To persuade readers to use Google for internet searches (D) To discuss how companies can influence language over time
5. Which statement would the author most likely agree with? (A) Google became successful because its founders were well-connected. (B) Google was the world's first and best search engine. (C) Google changed the world by solving an old problem in a new way. (D) Google's other products are now more important to its success than search.
6. Which best expresses the main idea of the fourth paragraph? (A) Links allow people to surf from one website to the next. (B) Larry Page's ideas about links helped Google get to the top. (C) Larry Page contributed to the internet by inventing the link. (D) Google is a website that serves important links to users.
7. Which best explains why the author discusses Xerox in this text? (A) He is discussing big companies that came before Google. (B) He is explaining how companies must change with the times. (C) He is showing how companies can affect our language. (D) He is comparing and contrasting Google and Xerox.
8. How did Google improve search quality in 1998? (A) They counted how many times queries appeared on each page. (B) They looked more closely at the words in search queries. (C) They linked to more pages. (D) They studied the relationships of links.
9. Which was cited as a reason why Google became so popular? (A) Google's homepage was clean. (B) Google provided catchy news stories on their homepage. (C) Google homepage loaded quickly. (D) Google provided useful stock quotes on their homepage.
10. Which title best expresses the author's main purpose in writing this text? (A) Xerox Vs. Google: Battle of the Titans (B) Search Engines: How They Work and Why They're Important (C) A Better Way: How Google Rose to the Top (D) Search Engines: A Short History of Important Tools
11. (New question) "Most of the other search engines were cluttered." As used here, 'cluttered' most nearly means: (A) colourful (B) slow to load (C) crowded with too many things (D) almost empty
12. (New question) What happened when users first tested Google's homepage? (A) They complained that it had no stock quotes. (B) They waited, thinking the rest of the page was still loading. (C) They could not find the search box. (D) They clicked on the news stories.
13. What advantage does Google have over other search engines? (A) Better search results and product presentation (B) Better products than other search engines (C) Empty web page (D) Colourful web page and box
14. "Though a few years difference may not seem like much, this is a major head start in the fast moving world of tech." The words 'head start' in the sentence refer to: (A) The early start by the other search engines (B) Google's ability to overcome other search engines (C) Google's early beginnings (D) The ability of other search engines to compete with Google.
15. "These days Google has its hands in everything ..." What does this idiomatic expression mean? (A) Google is into various businesses (B) Google bothers every other website (C) Google tries to compete with almost any company (D) Google is successful in competing with other companies"""
KEY = "1 C, 2 B, 3 D, 4 A, 5 C, 6 B, 7 C, 8 D, 9 A, 10 C, 11 C, 12 B, 13 A, 14 A, 15 A"

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Violence against women and children is a topic of much discussion in many countries including Bhutan. What in your opinion is the situation of women and children in Bhutan? Is enough being done in this regard?",
     key_points=[("Introduction: the issue (domestic, sexual, physical and emotional violence; child abuse) and a clear stand", 4),
                 ("Situation in Bhutan: generally good status of women and children (no strong gender barriers in law, education access) but real problems - domestic violence, alcohol-related abuse, under-reporting, child abuse and neglect, attitudes that accept violence", 9),
                 ("What is being done: laws (Domestic Violence Prevention Act 2013, Child Care and Protection Act), NCWC, police women and child protection units, NGOs such as RENEW, shelters, helplines, awareness", 8),
                 ("Is it enough? gaps (reporting, rural reach, shelters, funding, attitudes) and suggestions (education, community/ school role, counselling, alcohol control)", 6),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Violence against women and children - beating, sexual abuse, emotional cruelty, neglect - harms families and society. In Bhutan the situation is better than in many countries, but much remains to be done.
Situation - Bhutanese women and children enjoy legal equality and wide access to schooling and health care, and there is no dowry system. Yet domestic violence exists, often linked to alcohol; many victims stay silent because of shame, economic dependence or fear of breaking the family; child abuse and neglect, including in some boarding and broken homes, are reported in the media; some people still see wife-beating as a private matter.
What is being done - The Domestic Violence Prevention Act 2013 defines physical, sexual, emotional and economic abuse and lets courts issue protection orders; the Child Care and Protection Act protects children; the National Commission for Women and Children (NCWC) oversees these laws; police have women and child protection units; NGOs such as RENEW run shelters and counselling; schools have counsellors; awareness campaigns run on media.
Is it enough? - Not yet. Services are concentrated in towns; shelters and counsellors are few and underfunded; many cases are never reported; attitudes change slowly. More community awareness, training for local leaders, alcohol control, counselling in every school and economic support for victims are needed.
Conclusion - Bhutan has laws and institutions in place; real change will come when every citizen refuses to tolerate violence."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "What are the challenges and opportunities of being a teacher in Bhutan?",
     key_points=[("Introduction: the role and status of teachers in Bhutan (nation building, GNH values) and the balance of challenges and opportunities", 4),
                 ("Challenges: heavy workload, large classes, remote postings with poor facilities, limited resources, changing curricula, student discipline and wellbeing issues, parental expectations", 10),
                 ("Opportunities: respected profession serving the nation, shaping values and Dzongkha/ culture, professional development and further study, scholarships, career progression, job security, ICT and new methods", 10),
                 ("Personal view/ how to overcome challenges", 3),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Teachers have built modern Bhutan: almost every leader was once taught by a Bhutanese or expatriate teacher. Being a teacher today brings real challenges but also great opportunities.
Challenges - Teachers carry heavy workloads: many periods, large classes, marking, reports and extra duties in clubs, games and boarding. Many are posted to remote schools far from family, with limited electricity, internet, housing and teaching materials. Curricula and assessment keep changing, needing constant learning. Teachers must deal with indiscipline, substance abuse, mobile phones and mental-health problems among students, and with high expectations from parents and society, often without enough support.
Opportunities - Teaching is a respected and secure profession that lets one serve the King, country and people directly. A Dzongkha teacher in particular helps keep our national language and culture alive. Teachers shape the values of young people in line with GNH. There are chances for professional development, in-service courses, scholarships for further study, promotion to leadership posts, and new teaching methods and ICT to explore.
Personal view - Challenges can be met with good planning, teamwork with colleagues, use of local materials, patience and a sense of service.
Conclusion - Despite its difficulties, teaching in Bhutan offers a rewarding life of service; the joy of seeing students grow outweighs the hardships."""),
dict(key="E3", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Substance abuse and problems associated with the young people in the country has been on the rise, what in your opinion are the main causes and what do you think should be done to mitigate them?",
     key_points=[("Introduction: the problem (alcohol, tobacco, cannabis, prescription and other drugs among youth) and its effects", 4),
                 ("Main causes: peer pressure, curiosity, unemployment and idleness, family problems/ broken homes, easy availability (border towns, wild cannabis), stress and mental-health problems, lack of guidance, social acceptance of alcohol", 10),
                 ("Measures: family role, schools (counselling, life-skills, clubs), youth employment and activities, law enforcement (Narcotic Drugs, Psychotropic Substances and Substance Abuse Act 2015, BNCA), treatment and rehabilitation, community and religious leaders, media awareness", 10),
                 ("Personal view/ priority", 3),
                 ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - More young Bhutanese are abusing alcohol, tobacco, cannabis and pharmaceutical drugs. This leads to school dropout, crime, violence, accidents, ill-health and broken families, and wastes the energy of the nation's future.
Causes - Peer pressure and curiosity draw many in; unemployment and idle time after school leave youth bored and frustrated; family problems - divorce, neglect, parents who drink - remove guidance; drugs are easily available through border towns, and cannabis grows wild; stress about exams and jobs and untreated mental-health problems push some to escape; alcohol is widely accepted at social and religious occasions.
Measures - Parents must spend time with children and set an example; schools should have counsellors, life-skills and drug education, and active clubs, games and scouts; government and private sector should create jobs, skills training and youth centres; the law - the Narcotic Drugs, Psychotropic Substances and Substance Abuse Act 2015, enforced with the Bhutan Narcotic Control Authority and police - should punish traffickers strictly while treating users as patients; treatment and rehabilitation centres and follow-up support help recovery; community and religious leaders and the media can spread awareness.
Personal view - Prevention through family, school and employment matters most; punishment alone does not work.
Conclusion - Substance abuse is a shared problem; with families, schools, government and communities working together, its rise among our youth can be reversed."""),
cq(0, PASSAGE + "\n\n" + MCQS, [(x, 1) for x in KEY.split(", ")],
   "Answers: " + KEY + "\n1: Xerox 1959, Lycos 1993, Yahoo! 1994, Google 1998. 3: the third paragraph explains that search engines in 1998 counted query words, which 'did not work well'. 8: Google 'began considering links' and how they connect. 11: their home pages 'were filled with everything from news stories to stock quotes'. 12: users said they were 'waiting for the rest of the page to load'. 14: Lycos, Yahoo! and AltaVista started years before Google - a head start.", marks=15),
cq(1, "Question II. 1) What can readers learn about Google's approach to doing business based on reading this article? Use information from the text to support your response. (re-marked from 6 to 5 marks)",
   [("Innovation: one good new idea (using links to rank pages) rather than copying rivals", 1.5), ("Focus on quality for users - better search results", 1),
    ("Simple, clean, user-friendly design even when users were surprised at first", 1), ("Hard work and persistence despite a late start; growth into many new areas (self-driving cars, longer life)", 1.5)],
   "Google's approach is to win through innovation rather than by being first: it entered the market years after Lycos, Yahoo! and AltaVista, but its new idea - ranking pages by the links that point to them - gave much better results. It focused on what users need, quality results, and dared to keep a clean, simple homepage when rivals were cluttered, even though testers at first thought the page had not finished loading. The article also stresses hard work and a willingness to expand into new fields such as self-driving cars and helping people live longer."),
cq(2, "Question II. 2) Explain how Google was able to overcome its competitors. Cite information from the text to support your response. (re-marked from 6 to 5 marks)",
   [("Rivals ranked pages by counting query words, which gave poor results", 1), ("Google was the first to consider links: pages with many links pointing at them are more important (Larry Page)", 2),
    ("Its results were much better, so it became the most used search engine", 1), ("Its clean, uncluttered homepage, which people grew to like", 1)],
   "In 1998 other search engines simply counted how often the words of a query appeared on a page, so users had to click through page after page of poor results. Google, following Larry Page's idea, was the first to study links: a website with many links pointing to it was judged more important. Its results were therefore far better, and it soon became the world's most used search engine. Its clean homepage - only the logo, the search box and a few links - also won users over once they got used to it, while rivals were cluttered with news and stock quotes."),
cq(3, "Question II. 3) What do Google and Xerox have in common? Support your answer with information from the text.",
   [("Both company names became verbs", 2), ("Xerox = 'to copy' (first plain paper copy machine, 1959); Google = 'to do an internet search'", 1.5),
    ("Both made hugely successful products that changed daily life and language", 1.5)],
   "Both companies made products so successful that their names turned into verbs. Xerox created the first plain paper copy machine in 1959, and 'to Xerox' came to mean 'to copy'. About fifty years later, 'to Google' came to mean 'to search the internet'. In both cases one outstanding product changed how people work and even the language they speak."),
cq(4, "Question II. 4) \"Now everyone and their grandma knows what it means to Google it.\" Explain this sentence in your own words. (re-marked from 3 to 5 marks)",
   [("'Google it' means to search for something on the internet", 1.5), ("'Everyone and their grandma' is an informal way of saying absolutely everybody, even older people who know little about technology", 2),
    ("So the sentence shows how widely known and used Google and the verb have become", 1.5)],
   "To 'Google it' means to look something up on the internet. The phrase 'everyone and their grandma' is a humorous, informal way of saying 'absolutely everybody' - even elderly people, who are usually the last to learn new technology. The sentence therefore means that Google has become so famous and so much a part of daily life that practically everyone understands its name as an ordinary verb."),
mcq("C1-1", "The police are ______ an investigation into the robbery.", ["working out", "carrying out", "searching out", "making out"], "B", "We 'carry out' (conduct) an investigation."),
mcq("C1-2", "Did you have any problems ______ our house?", ["to find", "finding", "for finding", "find"], "B", "'Have problems/ difficulty' is followed by the -ing form."),
mcq("C1-3", "When Sam was a small child, he ______ spend hours every day playing with stones in the garden.", ["would", "was", "used", "should"], "A",
    "'Would' + verb describes repeated past habits; 'used' would need 'to' (used to spend)."),
mcq("C1-4", "Please don't forget to ring me when you ______ home.", ["get", "are going to get", "are getting", "will get"], "A", "After 'when' in a time clause about the future we use the present simple."),
mcq("C1-5", "You should read this novel - it's been ______ recommended by all the critics.", ["highly", "truly", "fully", "deeply"], "A", "The fixed collocation is 'highly recommended'."),
mcq("C1-6", "Supposing ______ injured. What would I have done then?", ["you have", "you had", "you have been", "you had been"], "D",
    "An imagined past situation (would have done) needs the past perfect: supposing you had been injured."),
mcq("C1-7", "I'd rather you ______ ask her round.", ["could", "might have to", "didn't", "should"], "C", "'I'd rather you' + past simple expresses a preference about someone else's action: I'd rather you didn't."),
mcq("C1-8", "If only you ______ me earlier, I could have helped you out.", ["had told", "have told", "were telling", "would have told"], "A", "A regret about the past: 'if only' + past perfect."),
dict(mcq("CN1", "Neither the teacher nor the students ______ aware of the change in the timetable.", ["was", "were", "is", "has"], "B",
         "With 'neither ... nor', the verb agrees with the nearer subject ('the students', plural), and the past setting needs 'were'."), real=False, new=True),
mcq("C1-10", "Scarcely ______ taken off when the plane was forced to make an emergency landing.", ["we had", "have we", "had we", "we have"], "C",
    "After 'scarcely' at the start of a sentence the subject and auxiliary are inverted (had we), with the past perfect, followed by 'when'."),
use("C2-1", "lenient", ["The judge was lenient and let the young offender go with only a warning.", "The lenient rope snapped under the heavy load.", "She was lenient to finish the race first.", "The soup tasted lenient after we added salt."],
    "'Lenient' means not strict; merciful in punishing."),
use("C2-2", "superfluous", ["Cut out the superfluous words so that your essay stays within the word limit.", "She speaks superfluous Dzongkha after years of practice.", "The superfluous mountain was too steep to climb.", "He was superfluous at the news and could not stop smiling."],
    "'Superfluous' means more than is needed; unnecessary."),
use("C2-3", "tedious", ["Copying the long list of names by hand was a tedious job.", "The tedious child finished the test in five minutes.", "We need a tedious knife to cut the bread.", "The news was so tedious that everyone cheered and danced."],
    "'Tedious' means long, dull and tiring."),
use("C2-4", "moribund", ["With no new members joining, the old village club was moribund and closed a year later.", "The athlete felt moribund and celebrated his gold medal all night.", "Her moribund smile made everyone in the room happy.", "Please moribund the papers before the meeting starts."],
    "'Moribund' means dying or close to coming to an end; without life or energy."),
use("C2-5", "conspicuous", ["Her bright red jacket made her conspicuous in the crowd of dark coats.", "The thief was so conspicuous that nobody saw him enter.", "He spoke in a conspicuous whisper that no one could hear.", "Conspicuous the door before you leave the house."],
    "'Conspicuous' means easily seen; standing out."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("An educated, intelligent or brave person cannot make money the chief aim of life, just as a healthy person does not live for dinner; money is enjoyed but something is better", 5),
                 ("Examples: the soldier wants to win battles, the clergyman to preach and serve, the doctor to cure - though each rightly expects pay", 5),
                 ("Conclusion: for all well-educated, rightly trained people, work comes first and money second", 4),
                 ("One paragraph, own words, within 100 words, correct language", 4)],
     model="""Title: Work Before Money
An educated, thoughtful or brave person cannot make money the main aim of life, just as a healthy person enjoys dinner without living for it; they may enjoy earning, but value something higher. A good soldier is glad of his pay, yet his real aim is to win battles. A clergyman's purpose is religion and the moral good of his people, not his income, and a good doctor would rather cure a patient and lose his fee than harm him and earn it. For all such well-trained people, work comes first and money, though important, second."""),
]
