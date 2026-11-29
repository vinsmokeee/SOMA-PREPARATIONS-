"""ME Dzongkha category Paper II (English Language and Current Affairs), BCSE 2022 - real paper (PDF sent by the founder,
29 Nov 2026). Same marks as the latest (2025) paper, so it is ADDED to the paper's pattern: Section I essay (25),
Section II letter (20), Section III comprehension (Question A 5 x 1 multiple choice written as letters, B/C/D 5 each = 20),
Section IV translation Dzongkha -> English (25), Section V current affairs 10 MCQ x 1.
Exam held 7 October 2022. Section I offered 3 essays and Section II 3 letters (any one each) - all are loaded; marks
match the latest paper. Current affairs left out and replaced (V11-V13): Q3 (year Bhutan first hosted the WHO Regional
Committee), Q7 (organisation behind the 200-250 million climate-migrants estimate), Q8 (why Pongchula, Mongar was found
unsuitable for an airport) - answers could not be confirmed. The Dzongkha translation passage came out of the PDF intact.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_dzongkha2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
E, L, C, T, M = "essay", "long_answer", "passage", "translation", "mcq"

BATCH = "ME Paper II (Dzongkha category): BCSE 2022, batch 1"
GROUP_TAG = "2022b1"
PAPER = "me-dzongkha-2"
SUBJECT = "english-language-current-affairs"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}
DZ_ISSUE = "Dzongkha text: please have a fluent Dzongkha reader check it before publishing."
GRP = "me-dzongkha-2-2022b1-s3-cp"

TRANSLATION = """མི་དབང་མཆོག་གིས་ རྒྱལ་གཞུང་འཛིན་སྐྱོང་སློབ་ཁང་ལས་ མཐར་འཁྱོལ་མི་ཚུ་དང་ མཇལ་ཕྲད་གནང་ཡོདཔ།

༉ ད་རིས་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་ རྒྱལ་གཞུང་འཛིན་སྐྱོང་སློབ་ཁང་ནང་ལས་ སྤྱི་ལོ་༢༠༡༩-༢༠༢༢ ལུ་ སློབ་སྦྱོང་མཐར་འཁྱོལ་མི་ སྡེ་ཚན་ཚུ་དང་ མཇལ་ཕྲད་མཛད་གནང་ཡོདཔ་ཨིན་པས། དེ་ཡང་ སློབ་སྦྱོང་མཐར་འཁྱོལ་མི་༧༤༦ དང་རྒྱལ་གཞུང་འཛིན་སྐྱོང་སློབ་ཁང་གི་ ལས་བྱེདཔ་ཚུ་དང་ གཞུང་འབྲེལ་མིན་པའི་ཐོག་ལས་ གསུངས་གནངམ་དང་འབྲེལ་ མི་དབང་མངའ་ཞབས་མཆོག་གིས་ རྒྱལ་ཁབ་ཀྱི་ གདོང་ལེན་ཚུ་དང་ ད་རེས་ ང་བཅས་ལུ་ བྱུང་མི་ཚ་གྱང་ དེ་ལས་ འབྲུག་གི་མ་འོངས་པའི་གནས་སྟངས་ལེགས་ཤོམ་དང་ ཉེན་སྲུང་དང་ལྡནམ་སྦེ་ བཟོ་དགོ་པ་ཅིན་ མདུན་སྐྱོད་ཀྱི་ ཐབས་ལམ་ཚུ་ལུ་ གཙོ་བོར་བཏོན་དགོ་པའི་སྐོར་ གསུངས་གནང་ནུག།

གནད་དོན་དེ་ཚུ་གི་སྐོར་ལས་ གསལ་བཤད་མ་གནང་པའི་ཧེ་མར་ མི་དབང་མཆོག་གིས་ ད་ལས་ཕར་ རང་མདུན་ལམ་བཟང་སྟེ་འགྱོ་ནིའི་དོན་ལུ་ རང་སོའི་མི་ཚེ་སྐྱོང་ནི་དང་ ལཱ་གཡོག་འབད་ཚུགས་པའི་ ལྕོགས་གྲུབ་ཡོད་མི་ དམིགས་བསལ་དུ་ ན་གཞོན་སློབ་སྦྱོང་མཐར་འཁྱོལ་མི་ཚུ་ལུ་ བཀའ་སློབ་གནང་ནུག།

མི་དབང་མཆོག་གིས་ གསུངས་མིའི་ནང་ ང་བཅས་རའི་ དམིགས་དོན་དང་ རེ་འདུན་ཚུ་ འགྲུབ་ནིའི་དོན་ལུ་ ལཱ་ཚུ་ བརྩོན་འགྲུས་བསྐྱེད་དེ་ འགྱུར་བ་མེད་པར་ བརྟན་ཏོག་ཏོ་དང་ སྒྲིག་ལྡན་གྱི་སྒོ་ལས་ འབད་དགོཔ་དེ་ ག་ནི་་བ་ གལ་ཆེ་མི་དེ་ཡང་ ང་བཅས་ཀྱིས་ཉིན་བསྟར་བཞིན་དུ་ བརྩོན་ཤུགས་དུམ་གྲ་ཅིག་བསྐྱེད་དེ་ འབད་མི་དེ་གིས་ གྲུབ་འབྲས་སྦོམ་འཐོན་ནི་ལུ་ ལྷན་ཐབས་འབྱུང་ཚུགས་ཟེར་ཨིན་པས།

མི་དབང་མཆོག་གི་ ཐུགས་ཚ་གྱང་ཆེ་ཤོས་ར་ དཔལ་འབྱོར་གནས་སྟངས་ལུ་ཨིན་མི་དེ་ཡང་ རྒྱལ་ཁབ་ཀྱི་ ཚོང་ཁྲོམ་ཆུང་དྲགས་པའི་ཁར་ རྒྱུ་དངོས་དང་ ཞབས་ཏོག་ཚུ་ རྒྱ་ཆེ་དྲགས་སྦེ་ ཕྱིར་ཚོང་འཐབ་ས་མེད་མི་ལུ་བརྟེན་ཨིན་པས། མ་གཞི་ མ་འོངས་གནས་སྟངས་ སྒྲིང་སྒྲི་བཟོ་ནིའི་དོན་ལུ་ གཞི་རྟེན་མཁོ་ཆས་དང་ ཤེས་རིག་དེ་ གཞི་འགྱམ་ངོ་མ་ཨིན་རུང་ ད་རེས་དེ་ཚུ་ སྐྱོ་བས་སྦེ་ཡོད་ཟེར་ མི་དབང་མཆོག་གིས་ གསུངས་པའི་ཁར་ དཔལ་འབྱོར་ནུས་ལྡན་བཟོ་ནིའི་ འཆར་གཞི་མ་བརྩམ་པའི་ཧེ་མར་ གཞི་རྟེན་མཐུན་རྐྱེན་དང་ ཁྲིམས་ལུགས་གནས་སྟངས་ ལེགས་བཅོས་འབད་ནིའི་དོན་ལུ་ ཕྱག་ལཱ་གནང་དགོཔ་ ལེ་ཤ་འདུག་ཟེར་གསུངས་ནུག།

ང་བཅས་རའི་ མ་འོངས་གནས་སྟངས་ བསྒྱུར་བཅོས་འབད་དགོ་པ་ཅིན་ གོང་གི་གདོང་ལེན་ཚུ་ སེལ་ཐབས་འབད་དགོཔ་ཨིན་རུང་ཞི་གཡོག་དང་ གཞུང་སྐྱོང་གི་ འགན་འཁྲི་འབག་མི་གིས་ གོ་སྐབས་ལེན་ཐོག་ལས་ འབྲུག་འདི་ མཐར་འཁྱོལ་ཅན་གྱི་ རྒྱལ་ཁབ་སྦེ་བཟོ་ནི་གི་ འོས་ལྡན་ཐབས་ལམ་ཚུ་ བཏོན་ཚུགས་པའི་ ཡིད་ཆེས་ཡོད་ལུགས་ གསུངས་གནང་ནུག།"""

PASSAGE = """Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Head, hand and heart

David Goodhart [retrieved from https://engelsbergideas.com/essays/head-hand-and-heart/

[A] Human aptitude is divided into three: Head (cognitive work), hand (manual work) and heart (caring work). A good society is one with a proper balance between the aptitudes of 'head', 'hand' and 'heart'. The modern knowledge economy, however, has produced higher and higher returns to the highly qualified and reduced the relative pay and status of manual and caring jobs. An economic system that once had a place for those of middling and even lower cognitive abilities - in the semi-skilled jobs of the industrial era, on the land, in the military - now favours the cognitive elites and the educationally blessed. Other institutions that have stressed aptitudes other than cognitive ability have been in sharp decline across most of the West and especially in Europe. The decline of religion, family life, the military and traditional industrial employment, along with the increased demand for analytical and numerical skills in the computer and then digital age, has elevated cognitive ability above more traditional virtues and aptitudes.

[B] Sixty or 70 years ago, when we lived in somewhat less complex societies, the people who ran government and business were generally brighter and more ambitious than the average - as they still are today - but it was a time when skills and qualities other than analytical intelligence were held in higher esteem. Today the 'brightest and the best' trump the 'decent and hardworking'. Those other qualities like character, integrity, experience and willingness to toil hard, are not irrelevant but they command less respect. But there is one overarching explanation that encompasses most of the others: cognitive ability - the analytical intelligence that helps people to pass exams when young and process data efficiently in their professional lives - has become the gold standard of human esteem, and cognitive elites have come to shape society too much in their own interests. To put it more bluntly: smart people have become too powerful.

[C] The pleasure of mastering a task and performing it well is available to people of all levels of ability. It is inevitably the case that more complex and difficult tasks, such as designing a building or helping to invent a new drug, will receive, and deserve to receive, more esteem and reward than being a postal worker or an office cleaner (albeit, a significant proportion of high qualification jobs appear less useful and productive than many low qualification jobs). We are encouraged to live increasingly 'heads' lives, reinforced by most advances in technology that reduce opportunities for craft, and the need for human contact or attachment to specific places. By contrast, it is the relatively undervalued skills of hand and heart that promote belonging and attachment. Along the way, we have devalued both technical, practical abilities (hand), and social and empathetic skills (heart), while alienating and demoralising the people who do the jobs that require them.

[D] All across the developed world, the one quality-of-life indicator that is going down is mental health. Mental well-being depends on a sense of meaning and purpose. We create meaning and purpose through attachment, belonging, stories, and love. And through transcending a narrow sense of ourselves - the most powerful route to meaning is through self-sacrifice: giving to others. There is nothing more spiritually rewarding than caring for others, or making things with your hands. It is the pleasure of belonging, of attachment, the pleasure of being embodied, in this place and time, the pleasure of being much more than a disembodied intellect, a brain in a jar.

[E] Yet abstraction and detachment dominate our culture. Consider the ethos of the digital giants like Google and Facebook. And joining the world of cognitive achievers generally means detaching yourself from your roots. Society needs the cognitive skills of the knowledge economy but we also need the craft skills of artisans and tradesmen, and the emotional intelligence of those in caring jobs. Hand and heart skills have become chronically undervalued in the modern world. Head work is not destined to become less important in our knowledge-based economies, but there are signs that the hand and the heart will be restored to positions of greater respect."""


E_INSTR = """Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)"""
L_INSTR = "Write a letter of at least 150 words on the following situation."


def ca(key, topic, stem, opts, ans, exp, new=False):
    return dict(key=key, real=not new, new=new, type=M, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp)


def essay(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=E, marks=25, topic=topic, stem=E_INSTR + "\n\n" + stem + " (25 marks)", key_points=kp, model=model)


def letter(key, stem, kp, model):
    return dict(key=key, real=True, type=L, marks=20, topic="Letter writing: formal letters", stem=L_INSTR + "\n\n" + stem + " (20 marks)", key_points=kp, model=model)


Q = [
essay("E1", "Essay: children and the internet", """"In a digital world, our dual challenge is how to mitigate the harms while maximizing the benefits of the internet for every child". (UNICEF Executive Director Anthony Lake, 2010-2017)
Discuss how we can maximize the benefits of the internet and make the digital world safer for young people.""",
      [("Benefits to maximise: access to learning, information and e-learning, skills and creativity, communication, opportunities for youth (online work, entrepreneurship); ways to maximise (connectivity, devices, digital literacy, local content)", 8),
       ("Harms to mitigate and how: cyberbullying, exploitation and abuse, harmful content, addiction, privacy and fraud - through parental guidance, school digital citizenship, safety settings, laws and reporting (ICM Act, BICMA, police), platform responsibility", 8),
       ("Bhutanese examples and balanced conclusion", 5),
       ("Organisation and language accuracy within 300-350 words", 4)],
      """Model outline:

Introduction: the internet is now part of every child's life in Bhutan, from online classes during the pandemic to social media. As Anthony Lake said, the challenge is to keep its benefits while reducing its harms.

Maximising benefits:
1. Extend affordable connectivity and devices to rural schools so that all children, not only urban ones, can learn online.
2. Build digital literacy and coding skills in the curriculum so that children create, not only consume.
3. Develop good local content in Dzongkha and English - e-libraries, lessons, educational videos.
4. Use the internet for opportunities: online courses, freelancing, small businesses and connecting with mentors.

Making it safer:
1. Parents should guide children, agree on screen time and use parental controls.
2. Schools should teach digital citizenship: privacy, respect online, recognising scams and false news.
3. Strong laws and enforcement against cyberbullying, online sexual exploitation and fraud, with easy reporting to the police, BICMA and child protection services.
4. Platforms and telecom companies should filter harmful content and respond quickly to complaints.
5. Counselling for children affected by bullying or addiction.

Conclusion: the internet is neither good nor bad in itself. With access, skills and protection working together, Bhutan can make the digital world a safe space where every child benefits."""),
essay("E2", "Essay: books and reading", """Before the emergence of technological advancements, books were the sole source of information and people thronged libraries to quench their thirst for knowledge. However, today, books are losing importance as a source of information and entertainment.
To what extent do you agree?""",
      [("Agreement: internet, smartphones, videos and social media provide quick information and entertainment; fewer library visits; reading habits declining among youth", 8),
       ("Disagreement/ limits: books still valued for depth, reliability and focus; e-books and audiobooks are still books; reading campaigns (Bhutan's reading year, libraries, literature festivals) and exams rely on books", 8),
       ("Clear judgement on the extent and suggestions", 5),
       ("Organisation and language accuracy within 300-350 words", 4)],
      """Model outline:

Introduction: libraries were once the only gateway to knowledge; today a phone answers questions in seconds.

To a large extent I agree:
1. Search engines, websites, YouTube and social media give quick, free information, so many people no longer visit libraries.
2. For entertainment, films, games and short videos compete with novels and stories, and young people spend more time on screens than with books.
3. Surveys and teachers note declining reading habits and attention spans among students.

But books have not lost their value:
1. Books provide depth, structure and reliable knowledge that short online content cannot; serious study, research and examinations still depend on them.
2. Books are changing form rather than disappearing - e-books, audiobooks and online libraries are still reading.
3. Reading builds imagination, vocabulary, concentration and empathy; in Bhutan, reading campaigns, school and community libraries and literature festivals such as Bhutan Echoes keep the culture alive.

Conclusion: books are losing their place as the only and quickest source of information, but not their importance. Parents, schools and libraries should encourage a daily reading habit, combining printed and digital books, so that technology supports reading rather than replacing it."""),
essay("E3", "Essay: migration and youth", """Australia, Canada, and United States have become a preferred destination for most Bhutanese. Looked up to as the 'door to the future', the number of Bhutanese applying for visas has risen over the years. However, the exodus of young Bhutanese leaving the country in their prime age is unhealthy for Bhutan, a country that always aspired to make the most of its smallness and uniqueness.
Argue for or against the statement.""",
      [("Clear stand (for or against) stated", 3),
       ("Arguments supporting the stand: e.g. brain drain and loss of skilled civil servants, teachers, doctors; ageing and gungtong; small population; social costs (families separated) - or for the other side: remittances, skills and exposure, return migration, individual freedom", 9),
       ("Recognition of the other side and Bhutanese evidence/ examples", 5),
       ("Solutions/ conclusion; organisation and language", 8)],
      """Model outline (arguing FOR the statement):

Introduction: thousands of young Bhutanese have left for Australia, Canada and the USA in recent years, many of them skilled civil servants and graduates. For a country of under 800,000 people, this exodus is unhealthy.

Arguments:
1. Brain drain: teachers, nurses, doctors, engineers and ICT professionals are leaving; schools and hospitals face shortages and services suffer.
2. Demographic loss: young people in their most productive years leave, so the workforce shrinks, villages face gungtong, and the population ages.
3. Small nation, big impact: Bhutan's strength lies in a small, united population serving the Tsawa Sum; every capable citizen who leaves is a significant loss.
4. Social costs: families are separated, children are left with grandparents, and some migrants face debt and hardship abroad.
5. Culture and identity weaken among children growing up abroad.

The other side: migrants send remittances, gain skills and exposure, and some may return to contribute; people also have the right to seek opportunities.

Way forward: create better jobs, pay and career growth at home; improve the work environment; support entrepreneurship; engage the diaspora; and attract returnees through programmes and recognition.

Conclusion: migration cannot be stopped, but the large-scale departure of young talent is unhealthy; Bhutan must make staying home a door to the future too."""),
letter("L1", """You are Dorji, the village headman of Lamgong gewog in Paro. You are concerned about the increasing number of youths getting in conflict with law in your locality. Write a letter to the Superintendent of Police, Paro, highlighting your concern and provide some suggestions on how to curb such issues.""",
       [("Correct formal letter format: sender's address and date, recipient (Superintendent of Police, Paro), subject, salutation, closing, signature", 5),
        ("Concern described with examples (drug and alcohol abuse, fights, theft, vandalism, reckless driving) and effects", 5),
        ("Practical suggestions (police patrols, awareness, counselling, youth activities and skills, parent engagement, community policing)", 6),
        ("Polite tone, correct language, at least 150 words", 4)],
       """Dorji
Gup, Lamgong Gewog
Paro
(Date)

The Superintendent of Police
Royal Bhutan Police
Paro

Subject: Concern over youth getting in conflict with the law in Lamgong gewog

Respected Sir/Madam,

As the gup of Lamgong gewog, I wish to bring to your attention the increasing number of young people in our gewog who are getting into conflict with the law. In recent months there have been cases of drug and alcohol abuse, fights at night, petty theft and reckless driving. Most of those involved are school dropouts and unemployed youth. Parents are worried and the safety of our community is affected.

I would like to suggest the following measures:
1. More frequent police patrols, especially at night and on weekends, near shops and bars.
2. Awareness programmes in schools and villages on the dangers of drugs and alcohol and on the law.
3. Community policing through the gewog office, village tshogpas and De-suups.
4. Counselling and referral of affected youth to rehabilitation services.
5. Working with the gewog and dzongkhag to provide sports, skills training and job opportunities for youth.

Our gewog administration is ready to cooperate fully. I hope you will kindly consider these suggestions.

Thank you.

Yours sincerely,
(Signature)
Dorji
Gup, Lamgong Gewog"""),
letter("L2", """You are Pema, the school captain of Samtse Higher Secondary School, Samtse. Your school will be conducting a science exhibition on 28th December 2022. Write a letter to Dasho Dzongda, Samtse requesting him/her to grace the occasion. Include the date, time, venue and the program of the day.""",
       [("Correct formal letter format: sender's address and date, recipient (Dasho Dzongda, Samtse Dzongkhag Administration), subject, salutation, closing, signature", 5),
        ("Purpose and invitation as chief guest; date (28 December 2022), time and venue clearly given", 5),
        ("Programme of the day in order (arrival, marchang/ welcome, opening, address, visit to stalls, prize giving, vote of thanks)", 6),
        ("Polite tone, correct language, at least 150 words", 4)],
       """Pema
School Captain
Samtse Higher Secondary School
Samtse
(Date)

Dasho Dzongda
Samtse Dzongkhag Administration
Samtse

Subject: Invitation to grace our science exhibition as chief guest

Respected Dasho,

On behalf of the students and teachers of Samtse Higher Secondary School, I have the honour to invite you to grace our annual science exhibition as the chief guest. The exhibition aims to encourage creativity and scientific thinking among students and to show projects on renewable energy, waste management, health and agriculture.

Date: 28 December 2022
Time: 9:30 a.m. to 1:00 p.m.
Venue: School multipurpose hall, Samtse Higher Secondary School

Programme:
9:30 a.m. Arrival of the chief guest and marchang ceremony
9:45 a.m. Welcome address by the Principal
10:00 a.m. Opening of the exhibition by Dasho Dzongda
10:15 a.m. Visit to the project stalls and interaction with students
11:30 a.m. Cultural programme
12:00 noon Address by the chief guest and prize distribution
12:30 p.m. Vote of thanks, followed by lunch

Your presence will greatly inspire our students. We would be grateful if you could kindly accept our invitation.

Yours faithfully,
(Signature)
Pema
School Captain"""),
letter("L3", """You are Sangay, Principal of Mongar Higher Secondary School, Mongar. Write a letter to Education Minister, requesting him to introduce vocational stream in the school providing facility of teaching subjects such as technology, hospitality, automobile, design etc, so as to help students gain practical experience in their chosen career path before they graduate.""",
       [("Correct formal letter format: sender's address and date, recipient (Hon'ble Minister, Ministry of Education and Skills Development, Thimphu), subject, salutation, closing, signature", 5),
        ("Request clearly stated with reasons (youth unemployment, skills mismatch, students' interests, TVET reform, practical experience)", 6),
        ("Details of what is needed (subjects, workshops, equipment, trained teachers, links with industry) and the school's readiness", 5),
        ("Polite tone, correct language, at least 150 words", 4)],
       """Sangay
Principal
Mongar Higher Secondary School
Mongar
(Date)

Hon'ble Minister
Ministry of Education and Skills Development
Thimphu

Subject: Request to introduce a vocational stream at Mongar Higher Secondary School

Respected Hon'ble Lyonpo,

I am writing to request your kind support for introducing a vocational stream at our school, offering subjects such as technology, hospitality, automobile engineering and design.

Many of our students have interest and talent in practical fields, but our school offers only the academic streams. Each year, many graduates remain unemployed because they lack practical skills, while jobs in construction, tourism, mechanics and design go to foreign workers. A vocational stream would allow students to gain hands-on experience in their chosen careers before they graduate, in line with the government's reforms in technical and vocational education.

To start the stream, we would require:
1. Approval of the subjects and curriculum.
2. Workshops and equipment for automobile, technology and hospitality classes.
3. Trained instructors, or support from technical training institutes.
4. Links with local businesses and hotels for internships.

The school has space for workshops, and our teachers and parents fully support the idea. I humbly request you to kindly consider our proposal.

Thank you.

Yours faithfully,
(Signature)
Sangay
Principal"""),
dict(key="S3A", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=1, stem=PASSAGE + """

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).

1. According to the author, the society today is dominated by
a) hard-working people.  b) skilled personnel.  c) cognitive elite.  d) virtuous people.

2. Which of the following reasons is NOT the cause for the decline in traditional virtues and aptitudes?
a) mounting demand for analytical skills  b) waning religion and family life  c) advancement in technology  d) deteriorating mental health

3. What point does the writer make in paragraph C?
a) Low qualification jobs though considered insignificant can enhance attachment  b) Highly qualified jobs are deemed less significant than lowly qualified jobs  c) Lowly qualified jobs are significant but cannot add much values  d) High qualification jobs are crucial in promoting sense of belonging

4. "...there are signs that the hand and the heart will be restored to positions of greater respect." Which word best express the meaning of 'restored'?
a) replaced  b) reinstated  c) reimposed  d) redesigned

5. What is the tone of the following context: "Head work is not destined to become less important in our knowledge-based economies, but there are signs that the hand and the heart will be restored to positions of greater respect."
a) humorous  b) expectant  c) solemn  d) alarming""",
     key_points=[("1 (c)", 1), ("2 (d)", 1), ("3 (a)", 1), ("4 (b)", 1), ("5 (b)", 1)],
     model="""1 (c)  2 (d)  3 (a)  4 (b)  5 (b)

1: "cognitive elites have come to shape society too much in their own interests ... smart people have become too powerful".
2: paragraph A lists the decline of religion and family life, demand for analytical skills and the digital age; declining mental health (paragraph D) is a result, not a cause.
3: paragraph C: "it is the relatively undervalued skills of hand and heart that promote belonging and attachment".
4: 'restored' means brought back to a former position - reinstated.
5: the writer looks forward hopefully to greater respect for hand and heart - an expectant tone."""),
dict(key="S3B", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=2, stem="""Question B (5 marks)
Bring out the main issues highlighted by the writer in this passage.""",
     key_points=[("Imbalance: the knowledge economy rewards 'head' (cognitive) work and has reduced the pay and status of 'hand' (manual) and 'heart' (caring) work; cognitive elites dominate society", 3),
                 ("Consequences and hope: decline of traditional virtues and institutions, alienation of manual/ care workers, falling mental health, loss of belonging and roots; need for balance and signs that hand and heart will regain respect", 2)],
     model="""The writer raises these main issues:
1. Society needs a balance of head (cognitive), hand (manual) and heart (caring) work, but the modern knowledge economy rewards head work far more and lowers the pay and status of manual and caring jobs.
2. Cognitive ability has become "the gold standard of human esteem"; cognitive elites shape society in their own interests, while qualities like character, integrity and hard work command less respect.
3. Institutions that valued other aptitudes - religion, family, the military, industrial work - have declined.
4. People doing hand and heart jobs feel alienated and demoralised, and belonging and attachment are weakened.
5. Mental health is declining, because meaning comes from belonging, caring and making things.
6. Society needs all three; there are signs that hand and heart may regain respect."""),
dict(key="S3C", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=3, stem="""Question C (5 marks)
In your opinion, who should be held more valuable, the person who work with head or who work with heart and hand?""",
     key_points=[("Clear, reasoned opinion (a balanced view that all are equally valuable is acceptable if argued)", 2),
                 ("Reasons and examples, e.g. farmers, builders, nurses, caregivers vs. engineers, doctors, planners; interdependence; link to the passage and to Bhutan (dignity of labour, GNH)", 3)],
     model="""In my opinion, neither should be held more valuable than the other; a society needs all three, and the hand and heart workers deserve far more respect than they now receive.
Head workers - engineers, doctors, planners, scientists - design solutions and drive progress. But a building designed by an architect needs masons and carpenters to stand; a doctor's treatment needs nurses and caregivers to heal a patient; and food on our tables comes from farmers. During the COVID-19 pandemic in Bhutan, health workers, De-suups, drivers and farmers kept the country going.
As the passage notes, hand and heart work also gives belonging and meaning. In Bhutan, where many young people prefer office jobs and look down on manual work, we must promote the dignity of labour, fair pay and recognition for skilled and caring work. Value should be measured by contribution to society, not by the type of intelligence used."""),
dict(key="S3D", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=4, stem="""Question D (5 marks)
The writer laments on the fact that hand and heart skills have become chronically undervalued in the modern world. What are some suggestions you can offer to the government to make such skills valuable?""",
     key_points=[("At least three practical suggestions, e.g. better pay and career paths for skilled and care workers, quality TVET with recognised qualifications, national awards/ recognition, safe working conditions and social security, awareness on dignity of labour, replacing foreign workers with trained Bhutanese, support for entrepreneurs and artisans", 3),
                 ("Brief explanation linked to Bhutan", 2)],
     model="""Suggestions to the government:
1. Better wages, allowances and career progression for skilled trades, nurses, caregivers and farmers, so that these jobs become attractive.
2. Strengthen TVET: modern institutes, recognised national qualifications and pathways to higher studies, so that technical education is not seen as second-class.
3. Recognise excellence through national awards and public honour for artisans, skilled workers and caregivers, and promote the dignity of labour in schools and media.
4. Ensure safe working conditions, insurance and pension coverage for workers in construction, agriculture and the private sector.
5. Gradually replace foreign workers with trained Bhutanese through apprenticeships and incentives.
6. Support artisans and small businesses (zorig chusum, crafts, agro-processing) with finance and markets."""),
dict(key="T1", real=True, type=T, marks=25, topic="Translation: Dzongkha to English", issues=[DZ_ISSUE], stem="""Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

""" + TRANSLATION,
     key_points=[("Accuracy: the meaning of every sentence kept, with no additions or omissions; correct honorific register for His Majesty", 10),
                 ("Completeness: all points translated (audience with 2019-2022 RIM graduates, 746 graduates, informal address, challenges and anxieties, advice to young graduates, hard work and consistency, economy - small market and limited exports, infrastructure and education, laws and systems, confidence in civil servants and leaders)", 6),
                 ("Clarity and natural English expression", 5),
                 ("Correct spelling, grammar and punctuation", 4)],
     model="""His Majesty grants an audience to graduates of the Royal Institute of Management

Today, His Majesty The King granted an audience to the groups of graduates of the Royal Institute of Management from 2019 to 2022. In an informal address to the 746 graduates and the staff of the institute, His Majesty spoke about the challenges facing the nation and our present anxieties, and about the ways forward that we must prioritise if Bhutan's future is to be prosperous and secure.

Before speaking on these matters, His Majesty advised the graduates, especially the young ones, that from now on they must be able to support their own lives and be capable of working in order to build a good future for themselves.

His Majesty said that to achieve our goals and aspirations, it is very important to work diligently, consistently and with discipline; even a small effort made every day can help bring about great results.

His Majesty said that his greatest concern is the economy, because the country's market is very small and it has few opportunities to export goods and services on a large scale.

Although infrastructure and education are the true foundations for a strong future, His Majesty said they are currently weak, and that a great deal of work must be done to improve infrastructure and the legal system before plans to strengthen the economy are launched.

His Majesty said that although we must overcome these challenges if we are to transform our future, he is confident that civil servants and those responsible for governance can seize the opportunity and find the right ways to make Bhutan a successful nation."""),
ca("V1", "Current affairs: Bhutan", "Who, among the following personalities is the recipient of 2022 Blue Planet Prize along with His Majesty the fourth Druk Gyalpo?", ["Professor VeeraBhadran Ramanathan", "Professor Stephen Carpenter", "Professor Jeffrey D. Sachs", "Professor Tilman"], "a", "The 2022 Blue Planet Prize went to His Majesty the Fourth Druk Gyalpo and climate scientist Professor Veerabhadran Ramanathan."),
ca("V2", "Current affairs: literature", "Who wrote the famous line, 'A thing of beauty is a joy forever?'", ["William Shakespeare", "Charles Dickens", "George Orwell", "John Keats"], "d", "It is the first line of John Keats's poem 'Endymion' (1818)."),
ca("V4", "Current affairs: world", "International Day of Happiness is observed on", ["1 March", "18 March", "20 March", "24 March"], "c", "The UN International Day of Happiness is 20 March."),
ca("V5", "Current affairs: Constitution of Bhutan", "Article 19 of the Constitution of the kingdom of Bhutan talks about", ["Interim Government.", "Fundamental Rights.", "Spiritual Heritage.", "Political Parties."], "a", "Article 19 is 'Interim Government'; Fundamental Rights are Article 7, Spiritual Heritage Article 3 and Political Parties Article 15."),
ca("V6", "Current affairs: world", "World Water Day is celebrated every year on March 22. The theme line of World Water Day 2022 is", ["Groundwater: Making the invisible visible", "The World's Water: Is there enough?", "Water and Climate Change", "Valuing Water"], "a", "The 2022 theme was 'Groundwater: Making the invisible visible' (2021: 'Valuing Water'; 2020: 'Water and Climate Change')."),
ca("V9", "Current affairs: education", "Which of the learning philosophies focus on the collaborative aspect of learning?", ["Social constructivism", "Radical constructivism", "Cognitive constructivism", "Behaviorist constructivism"], "a", "Social constructivism (Vygotsky) stresses that learning is built through social interaction and collaboration."),
ca("V10", "Current affairs: world", "How many member states abstained from voting in an emergency session of the United Nation's General Assembly, condemning Russia's invasion of Ukraine?", ["5", "35", "141", "193"], "b", "On 2 March 2022 the resolution passed with 141 votes in favour, 5 against and 35 abstentions."),
# ---- new questions of the same kinds, replacing Q3, Q7 and Q8 (written by Claude; check before publishing)
ca("V11", "Current affairs: Bhutan", "Bhutan reopened its borders to international tourists after the COVID-19 pandemic, with a new Sustainable Development Fee, on", ["1 January 2022", "23 September 2022", "1 January 2023", "1 June 2023"], "b", "Bhutan reopened to tourists on 23 September 2022 with an SDF of USD 200 per night.", new=True),
ca("V12", "Current affairs: world", "Which country hosted the FIFA World Cup in November-December 2022?", ["Qatar", "Saudi Arabia", "United Arab Emirates", "Russia"], "a", "The 2022 FIFA World Cup was held in Qatar; Argentina won.", new=True),
ca("V13", "Current affairs: world", "The 27th Conference of the Parties to the UN Framework Convention on Climate Change (COP27) was held in November 2022 in", ["Glasgow, United Kingdom", "Sharm el-Sheikh, Egypt", "Dubai, United Arab Emirates", "Paris, France"], "b", "COP27 took place in Sharm el-Sheikh, Egypt, and agreed to set up a loss and damage fund.", new=True),
]
