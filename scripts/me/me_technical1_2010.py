"""ME Technical Paper I, BCSE 2010 (real questions + new replacements), older years round 2. Two PDFs sent by the founder:
Part A English Language & General Knowledge (8 pages, 70 marks) and the Dzongkha part (3 pages, 30 marks, a SCAN with
no text layer). Exam held 22 November 2010 (both covers; Dzongkha cover ༢༢/༡༡/༢༠༡༠). Checked: this is the 2010
paper, not a copy of another year. Questions join the 2025 bank (pattern from me_technical1_2025.py).
2010 layout: case study 3 x 10 (30), THREE topical questions (any two, 10 each), 20 MCQs, Dzongkha comprehension
2+2+2+4+5 = 15, translation 15. Re-laid to the LATEST (2025) layout: comprehension 20 (here 5 x 4, see below); the rest
matches.

Dzongkha part (scan, about 100 dpi): the comprehension passage (the custom of the 'བྱིས་པའི་དཔའ་བོ' in a ཆིབས་གྲལ,
the ceremonial procession) has many words that could not be read with certainty from the scan, so - founder's rule -
the whole comprehension is REPLACED by a NEW one of the same kind on the same theme (ཆིབས་གྲལ: the reception
procession), with five questions of the same kinds as the original (when it is held, purpose, what happens, two
opinion questions), 5 x 4 = 20, written by Claude in simple Dzongkha and flagged for a fluent Dzongkha reader.
Translation (real): the English 'Appeal Announcement' of the Ministry of Home and Cultural Affairs after the 2009
earthquake is printed (readable). Its Dzongkha instruction line is typed from the scan. The private mobile number of
the named official is replaced by "[mobile number]" (personal data; it adds nothing to the task).

Items replaced by NEW ones of the same kind (marked new):
- MCQ 5 (winner of the 2010 Tour of the Dragon - old current affairs, not confirmable) -> N1 (archery, national sport
  since 1971).
- MCQ 8 (the Speaker of the National Assembly "is" Jigme Tshultrim - current office-holder, out of date) -> N2 (how the
  Speaker is chosen under the Constitution).
- MCQ 10 (ambassador who presented credentials on 28 Sept 2010 - old current affairs) -> N3 (Bhutan-India diplomatic
  relations, 1968).
- MCQ 14 (epicentre of the 21 Sept 2009 earthquake - sources disagree: USGS '11 km W of Trashigang', others near
  Drametsi or Narang) -> N4 (Disaster Management Act 2013: NDMA chaired by the Prime Minister).
Kept with a note: MCQ 13 (the Richter scale measures magnitude, not 'intensity', but it is the only defensible option);
MCQ 18 (2012 Olympics 'scheduled' - London hosted them).

Repeats left out (the newer copy keeps it; year 2010 recorded as an appearance). Topical Q1 (causes of and measures
against drug trafficking and abuse) has the same theme as the live UNICEF youth drug-abuse question (strategies to curb
it); Topical Q2 (a strong, independent media and good governance) the same theme as the live 'role of media in building
a successful democratic state'. Topical Q3 (Thimphu litter and garbage) is KEPT: the live 2022 question asks whether
higher waste fines work, a different task.
('me-technical-1', 'According to a UNICEF report (2001-2010), adolescents and youth in Bhutan%', 2010, 'Technical Paper I 2010 Topical Q1')
('me-technical-1', 'Ever since Donald Trump became the president of America, he has been%', 2010, 'Technical Paper I 2010 Topical Q2')
('me-technical-1', '%Circle of Karma%the first novel in English by a Bhutanese woman%', 2010, 'Technical Paper I 2010 MCQ 17')
('me-technical-1', 'Lumbini, the birthplace of Gautama Buddha, is in', 2010, 'Technical Paper I 2010 MCQ 20')

Sources: Order of the Druk Gyalpo first conferred on 2008 (Ashi Kesang Choden Wangchuck, Je Thrizur Tenzin Dendup),
Embassy of India Thimphu, https://indembthimphu.gov.in/listarchview/MjIw ; 2009 earthquake location, USGS,
https://earthquake.usgs.gov/earthquakes/eventpage/iscgem13788745 ; Disaster Management Act of Bhutan 2013 (UNEP LEAP),
https://leap.unep.org/en/countries/bt/national-legislation/disaster-management-act-bhutan-2013 ; India-Bhutan relations
(January 1968), Royal Bhutanese Embassy New Delhi, https://www.mfa.gov.bt/rbedelhi/about-us/about-the-embassy/ ;
archery as national sport (1971), Bhutan Olympic Committee, https://bhutanolympiccommittee.org/?p=42 ; Dzongkha words:
DDC Dzongkha-English Dictionary (2013), ཆིབས་གྲལ p. 249, ཕེབས་བསུ p. 568, སྐུ་མགྲོན p. 32, བཀབ་ནེ p. 14, རྒྱ་གླིང p. 168,
བགེགས p. 145, སྤོས p. 541, ཉམས་སྲུང p. 286.
Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_technical1_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, M, C, T = "analytical", "long_answer", "mcq", "passage", "translation"

BATCH = "ME Paper I (Technical): BCSE 2010, older years round 2"
GROUP_TAG = "2010r2"
PAPER = "me-technical-1"
SUBJECT = "language-general-knowledge"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010,
          "url": "https://rcsc.gov.bt/technical-paper-1/"}
DZ = "Dzongkha: please have a fluent Dzongkha reader check it before publishing."
SCAN = "Typed from a scan - compare with the RCSC PDF."
G1, D1 = "me-technical-1-2010r2-cs", "me-technical-1-2010r2-dz"

CASE = """Read the following passage and answer ALL THREE questions.

For almost a generation, psychologists around the world have been engaged in a spirited debate over a question that most of us would consider to have been settled years ago. The question is this: is there such a thing as innate talent? The obvious answer is yes. Not every aspiring sportsman ends up playing at the professional level. Only some do-the innately talented ones. Achievement is talent plus preparation. The closer psychologists look at careers of the gifted, the smaller the role innate talent seems to play and the bigger the role preparation seems to play.

Exhibit A in the talent argument is a study done in the early 1990s by psychologist K. Anders Ericson and two colleagues at Berlin's elite Academy of Music. With the help of the Academy's professors, they divided the school's violinists into three groups. In the first group were the stars, the students with the potential to become world-class soloists. In the second were those judged to be merely "good." In the third were students who were unlikely to ever play professionally and who intended to be music teachers in the public school system. All of the violinists were then asked the same question: over the course of your entire career, ever since you first picked up the violin, how many hours have you practiced?

Everyone from all three groups started playing at roughly the same age, around five years old. In those first few years, everyone practiced roughly the same amount, about two or three hours a week. But when the students were around the age of eight, real differences started to emerge. The students who would end up the best in their class began to practice more than everyone else: six hours a week by age nine, eight hours a week by age twelve, sixteen hours a week by age fourteen, and up and up, until by the age of twenty they were practicing-that is, purposefully and single-mindedly playing their instruments with the intent to get better-well over thirty hours a week. In fact, by the age of twenty, the elite performers had each totaled ten thousand hours of practice. By contrast, the merely good students had totaled eight thousand hours, and the future music teachers had totaled just over four thousand hours.

Ericsson and his colleagues then compared amateur pianists with professional pianists. The same pattern emerged. The amateurs never practiced more than about three hours a week over the course of their childhood, and by the age of twenty they had totaled two thousand hours of practice. The professionals, on the other hand, steadily increased their practice time every year, until by the age of twenty they, like the violinists, had reached ten thousand hours.

The striking thing about Ericsson's study is that he and his colleagues couldn't find any "naturals," musicians who floated effortlessly to the top while practicing a fraction of the time their peers did. Nor could they find any "grinds," people who worked harder than everyone else, yet just didn't have what it takes to break the top ranks. Their research suggests that once a musician has enough ability to get into a top music school, the thing that distinguishes one performer from another is how hard he or she works. That's it. And what's more, the people at the very top don't work just harder or even much harder than everyone else. They work much, much harder.

"The emerging picture from such studies is that ten thousand hours of practice is required to achieve the level of mastery associated with being a world-class expert-in anything," writes the neurologist Daniel Levitin. "In study after study, of composers, basketball players, fiction writers, ice skaters, concert pianists, chess players, master criminals, and what have you, this number comes up again and again. Of course, this does not address why some people get more out of their practice sessions than others do. But no one has yet found a case in which true world-class expertise was accomplished in less time. It seems that it takes the brain this long to assimilate all that it needs to know to achieve true mastery."

(The Outliers: The Story of Success, by Malcolm Gladwell)"""

DZP = """༉ ཆིབས་གྲལ་འདི་ འབྲུག་གི་ལམ་སྲོལ་ནང་ མི་ཆེ་མཐོ་དང་ སྐུ་མགྲོན་གལ་ཅན་ཚུ་ལུ་ ཕེབས་བསུ་ཞུ་ནིའི་དོན་ལུ་ འབད་སྲོལ་ཡོད་པའི་ ལམ་སྲོལ་ལོ་རྒྱུས་རིང་ཡོད་པའི་ མཛད་སྒོ་ཅིག་ཨིན། ད་རེས་ནངས་པ་ཡང་ འབྲུག་གི་རྫོང་ཁག་ག་ར་ནང་ ལམ་སྲོལ་འདི་ ཉམས་སྲུང་འབད་དེ་ཡོད།

ཆིབས་གྲལ་འདི་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་དང་ རྗེ་མཁན་པོ་ དེ་ལས་ རྒྱལ་ཁབ་གཞན་ལས་ཕེབས་པའི་ སྐུ་མགྲོན་གལ་ཅན་ཚུ་ རྫོང་ ཡང་ན་ མཛད་སྒོའི་ས་ཁོངས་ནང་ ཕེབས་པའི་སྐབས་ལུ་ འབདཝ་ཨིན། རབ་གནས་དང་ མཛད་སྒོ་ཆེ་ཤོས་ཚུ་གི་སྐབས་ལུ་ཡང་ འབད་སྲོལ་ཡོད།

ཆིབས་གྲལ་གྱི་འགོ་ལུ་ སྤོས་ཐོགས་མི་ཚུ་ཡོདཔ་ཨིན། དེ་གི་ཤུལ་ལས་ རྒྱ་གླིང་དང་ དུང་གི་སྒྲ་ ལེགས་ཤོམ་སྦེ་ སྒྲོག་དོ་ཡོདཔ་ཨིན། ཆིབས་གྲལ་ནང་ཞུགས་མི་ཚུ་གིས་ གོ་དང་དཀྲ་ ལེགས་ཤོམ་སྦེ་གྱོན་ཏེ་ བཀབ་ནེ་ བཀབ་སྟེ་ གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ འགྱོཝ་ཨིན། སྤོས་ཀྱི་དྲི་མ་དང་ རོལ་མོའི་སྒྲ་གིས་ གདོན་བགེགས་ཚུ་བསལ་ཏེ་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ཨིན་ཟེར་ ཡིད་ཆེས་ཡོད།

དེ་མ་ཚད་ ཆིབས་གྲལ་འདི་གིས་ མི་ཆེ་མཐོ་ལུ་ གུས་ཞབས་དང་ དགའ་བསུ་ སྟོན་ཚུགསཔ་མ་ཚད་ ང་བཅས་རའི་ ངོས་འཛིན་དང་ ལམ་སྲོལ་ཁྱད་པར་ཅན་འདི་ རྒྱལ་ཁབ་གཞན་གྱི་མི་ཚུ་ལུ་ ངོ་སྤྲོད་འབད་ཚུགས། ད་རེས་ནངས་པ་ ཆིབས་གྲལ་ནང་ཞུགས་མི་ ན་གཞོན་ཚུ་གིས་ ལམ་སྲོལ་འདི་གི་ དོན་དག་ ཧ་གོ་སྟེ་ ཉམས་སྲུང་འབད་དགོཔ་ཨིན།"""

TR = """MINISTRY OF HOME AND CULTURAL AFFAIRS
Appeal Announcement

An earthquake measuring 6.3 on the Richter scale hit Bhutan at 2.55 pm on 21st September 2009, causing extensive damages to life and property.

Upon Royal Command, the Hon'ble Prime Minister and high-level government team left for the affected dzongkhags on 23rd September, to assess the damage and also console and condole the victims. The team comprises the Home Minister, Gyalpoi Zimpon and Cabinet Secretary.

Relief works are being carried out aggressively by Dzongkhag administrations and local governments assisted by the Royal Bhutan Army and Regional Offices of the Gyalpoi Zimpon who were deployed immediately after the disaster by His Majesty to construct temporary shelters, repair infrastructure and provide essentials to the affected.

Citizens of all walks of life have expressed their solidarity with the victims. Many have shown desire to make contributions to assist in the relief work.

For contributions in kind or cash to People's Welfare Fund (kidu fund) please contact zimpon wogma Pema Chewang at mobile number [mobile number]. The office of the Gyalpoi Zimpon will ensure timely and effective distribution of such contributions in consultation with the relevant agencies.

The Royal Government would like to convey our heartfelt gratitude to all who have expressed their concern and have come to our aid in this hour of need.

(Bhutan Today)"""


def mcq(key, stem, opts, ans, exp, issues=None):
    d = dict(key=key, real=True, type=M, topic="General knowledge", stem=stem, opts=opts, ans=ans, exp=exp)
    if issues:
        d["issues"] = issues
    return d


def new(key, stem, opts, ans, exp, issues=None):
    d = dict(key=key, new=True, type=M, topic="General knowledge", stem=stem, opts=opts, ans=ans, exp=exp)
    if issues:
        d["issues"] = issues
    return d


def dz(key, pos, stem, kp, model, issues=()):
    return dict(key=key, new=True, type=C, marks=4, topic="Dzongkha comprehension", issues=[DZ, *issues], group=D1,
                pos=pos, stem=stem, key_points=kp, model=model)


Q = [
dict(key="A1", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=1, stem=CASE + """

Question 1 (10 marks)
If you were asked to give an appropriate title for the above extract from Malcolm Gladwell's book "The Outliers," what would it be and why?""",
     key_points=[("An apt, short title that captures the central idea (e.g. 'The 10,000-Hour Rule', 'Practice, Not Talent, Makes the Expert', 'Is There Such a Thing as Innate Talent?')", 3),
                 ("Reason 1: the passage questions innate talent and shows that preparation/ practice explains success (Ericsson's violinists and pianists)", 3),
                 ("Reason 2: the recurring figure of ten thousand hours (Levitin: in every field) is the key finding the title should signal", 2),
                 ("Clear, well-organised justification linked to the passage", 2)],
     model="""Title: "The Ten-Thousand-Hour Rule" (or "Practice, Not Talent, Makes the Expert").

Why:
1. The passage opens by questioning the common belief in innate talent and argues that, the closer psychologists look at gifted people, the smaller the role of talent and the bigger the role of preparation. The title should show this shift from 'talent' to 'practice'.
2. Its main evidence is Ericsson's study at Berlin's Academy of Music: the stars, the 'good' students and the future music teachers started at the same age, but by twenty the best had practised about 10,000 hours, the good ones 8,000 and the teachers just over 4,000. The same pattern held for amateur and professional pianists.
3. No 'naturals' (who reached the top with little practice) and no 'grinds' (who practised hard but failed) were found.
4. Daniel Levitin confirms that ten thousand hours is the figure that appears 'again and again' for world-class mastery in any field.

Because the number 10,000 hours sums up the whole argument and is memorable, "The Ten-Thousand-Hour Rule" is an appropriate title."""),
dict(key="A2", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=2, stem="""Question 2 (10 marks)
What was the most significant finding about Ericsson's study about achieving excellence in performance?""",
     key_points=[("Main finding: once a person has enough ability to enter a top school, what separates performers is how hard (how much) they practise - the best work much, much harder", 4),
                 ("Evidence: by age 20 elite violinists ~10,000 hours, good ~8,000, future teachers ~4,000; professional pianists 10,000 vs amateurs 2,000", 3),
                 ("No 'naturals' and no 'grinds' were found; about 10,000 hours of purposeful practice is needed for world-class mastery", 3)],
     model="""The most significant finding of Ericsson's study is that excellence is decided mainly by the amount of purposeful practice, not by innate talent.

1. All the violinists began at about five and practised about the same in the early years. From about age eight the future stars practised more and more - over thirty hours a week by twenty.
2. By age twenty the elite performers had each practised about 10,000 hours, the 'good' students about 8,000 and the future music teachers just over 4,000. Professional pianists had also reached 10,000 hours, while amateurs had only about 2,000.
3. The researchers could find no 'naturals' who reached the top with little practice and no 'grinds' who practised the most but failed to reach the top.
4. Therefore, once a musician has enough ability to get into a top school, the only thing that distinguishes one performer from another is how hard he or she works - and those at the very top work 'much, much harder'.

Levitin adds that about 10,000 hours of practice seems to be needed for world-class mastery in any field."""),
dict(key="A3", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=3, stem="""Question 3 (10 marks)
How does the above corroborate the adage, "Genius is one percent inspiration, ninety-nine percent perspiration"?""",
     key_points=[("Meaning of the adage (Thomas Edison): genius comes mostly from hard work and effort, only a little from natural gift or inspiration", 3),
                 ("Link to the passage: success explained by preparation, not talent; elite violinists/ pianists had 10,000 hours; no naturals; top performers work much, much harder", 4),
                 ("Levitin's evidence across fields, the brain needs this long to master; brief own example or conclusion", 3)],
     model="""The adage, usually credited to Thomas Edison, means that great achievement comes mostly from sustained hard work ('perspiration') and only a little from natural gift or a flash of inspiration.

The passage supports this strongly:
1. It argues that the closer we look at gifted people, the smaller the role of innate talent and the bigger the role of preparation.
2. In Ericsson's study, all the violinists started equally, but the stars practised far more - about 10,000 hours by twenty, compared with 8,000 and 4,000 for the others. Professional pianists also had 10,000 hours, amateurs only 2,000.
3. No 'naturals' rose to the top without practice: the 'one percent' of talent only gets a person into a good school; after that, effort decides who becomes excellent.
4. The people at the very top 'work much, much harder' - the ninety-nine percent of perspiration.
5. Levitin shows the same figure of 10,000 hours for composers, athletes, writers and chess players: no one has reached world-class mastery in less time.

So the extract corroborates the adage: talent may open the door, but long, purposeful practice is what makes a genius. For example, Bhutan's best archers and athletes reach the top through years of daily training."""),

dict(key="B3", real=True, type=TOP, marks=10, topic="Topical issues: waste management", stem="""Thimphu has been growing steadily both in size and population over the years. With the resultant growth in development and urbanization, litter and garbage is becoming a big concern.

If you were appointed as the Head of the Thimphu City Corporation (TCC), what arrangements would you put in place to both control the litter and improve the collection and disposal of garbage? (10 marks)""",
     key_points=[("Controlling litter: enough bins in public places, clear rules and fines enforced (Waste Prevention and Management Act), awareness through schools, media, religious and community leaders, clean-up campaigns", 3),
                 ("Collection: regular, timed door-to-door collection, segregation at source (wet/ dry/ hazardous), more trucks and staff, collection points in new areas, private contractors, a phone/ app for complaints", 3),
                 ("Disposal: reduce-reuse-recycle, composting of wet waste, recycling partners, a properly managed landfill (Memelakha), safe handling of hazardous/ medical waste", 3),
                 ("Practical, well-organised plan (funding, monitoring, partnerships)", 1)],
     model="""As Head of the Thimphu City Corporation, I would act on three fronts: preventing litter, collecting waste better and disposing of it safely.

1. Controlling litter
- Place enough covered bins in markets, bus stops, parks and along streets, and empty them daily.
- Enforce the rules on littering strictly, with on-the-spot fines and city wardens, and publicise the penalties.
- Run awareness campaigns with schools, the media, monks and community leaders; hold regular 'clean Thimphu' days with residents, offices and volunteers.
- Make shopkeepers responsible for keeping the area in front of their shops clean.

2. Improving collection
- Introduce segregation at source: households and businesses keep wet (food) waste, dry recyclables and hazardous waste separate.
- Run regular, timed door-to-door collection in every zone, including new settlements, with more trucks and trained staff.
- Contract private firms where they are more efficient, and set up a hotline or app for residents to report missed collections or illegal dumping.

3. Better disposal
- Follow 'reduce, reuse, recycle': support recycling businesses and buy-back of plastics, paper and metal; discourage plastic bags.
- Compost wet waste at community or city composting plants.
- Manage the landfill properly so that only what cannot be recycled reaches it, and treat hospital and other hazardous waste separately.

4. Funding and monitoring
- Charge a modest waste fee, monitor each zone's cleanliness and reward clean neighbourhoods.

With these arrangements, Thimphu can stay clean even as it grows, in keeping with Bhutan's commitment to the environment and GNH."""),

mcq("C1", "Where in Bhutan is the Nehru-Wangchuck, Indo-Bhutan Cultural Centre which was opened on September 21, 2010 located?", ["Paro", "Thimphu", "Bumthang", "Phuentsholing"], 1, "The Nehru-Wangchuck Cultural Centre, opened in 2010, is in Thimphu."),
mcq("C2", "Who among the following received 'The Order of the Druk Gyalpo,' the highest medal of honour in the land?", ["Dasho Kunzang Wangdi", "Lyonchhoen Jigmi Y. Thinley", "Her Majesty Ashi Kesang Choden Wangchuck & His Holiness Je Thrizur Tenzin Dhendup", "Dasho Karma Ura"], 2, "The Order of the Druk Gyalpo was first conferred in 2008 on the Royal Grandmother Ashi Kesang Choden Wangchuck and Je Thrizur Tenzin Dendup."),
mcq("C3", "In which city was the Sixteenth SAARC Summit held from 24 to 29 April 2010?", ["Islamabad", "New Delhi", "Thimphu", "Male"], 2, "The 16th SAARC Summit was held in Thimphu in April 2010 - the first summit hosted by Bhutan."),
mcq("C4", "Who was the first Secretary General of the United Nations Organization?", ["U. Thant", "Kurt Waldheim", "Dag Hammarskjold", "Trygve Lie"], 3, "Trygve Lie of Norway was the first UN Secretary-General (1946-1952)."),
mcq("C6", "Who among the following was awarded the Nobel Prize for Peace in 2010?", ["Desmond Tutu", "Liu Xiaobo", "A.P.J. Abdul Kalam", "Margaret Thatcher"], 1, "The 2010 Nobel Peace Prize went to Liu Xiaobo of China for his non-violent struggle for human rights."),
mcq("C7", "Which article of our Constitution makes the pursuit of Gross National Happiness (GNH), a principle of state policy?", ["Article 8", "Article 5", "Article 9", "Article 7"], 2, "Article 9 (Principles of State Policy), section 2: the State shall promote conditions that will enable the pursuit of GNH."),
mcq("C9", "The 2010 Commonwealth Games, officially known as the XIX Commonwealth Games in which about 6,081 athletes from 71 commonwealth nations competed in, was held in:", ["Sydney", "Cardiff", "New Delhi", "Durban"], 2, "The XIX Commonwealth Games were held in New Delhi, India, in October 2010."),
mcq("C11", "In which year was the General Agreement on Tariffs and Trade (GATT) absorbed into the World Trade Organization (WTO)?", ["1991", "2000", "1992", "1995"], 3, "The WTO replaced GATT as the organisation on 1 January 1995 (GATT's rules continue inside the WTO)."),
mcq("C12", "What is the full form of CTBT?", ["Computer Test Ban Treaty", "Comprehensive Technological Ban Treaty", "Computerization and Technological Ban Treaty", "Comprehensive (Nuclear) Test Ban Treaty"], 3, "CTBT is the Comprehensive Nuclear-Test-Ban Treaty (1996)."),
mcq("C13", "The scale that measures the intensity of earthquakes is called the:", ["Vernier Scale", "Richter Scale", "Beaufort Scale", "Diagonal Scale"], 1, "The Richter scale is the earthquake scale among the options (strictly, it measures magnitude; intensity is measured on the Mercalli scale). Beaufort measures wind; vernier and diagonal scales measure length.", issues=["Real stem says 'intensity'; the Richter scale strictly measures magnitude. Kept because only option b is defensible."]),
mcq("C15", "In which Dzongkhag did His Majesty the King hold the first public consultation on the Draft Constitution of the Kingdom of Bhutan?", ["Thimphu", "Trongsa", "Bumthang", "Samdrupjongkhar"], 0, "His Majesty the Fourth Druk Gyalpo began the public consultations on the draft Constitution in Thimphu in October 2005."),
mcq("C16", "The book \"Gulliver's Travels\" was written by:", ["Charles Dickens", "Charles Lamb", "Jonathan Swift", "Alexander Dumas"], 2, "Gulliver's Travels (1726) is a satire by the Irish writer Jonathan Swift."),
mcq("C18", "The 2012 Olympic Games is scheduled to be held in:", ["London", "Beijing", "New Delhi", "Tokyo"], 0, "The 2012 Summer Olympic Games were held in London (Beijing hosted 2008, Tokyo 2020).", issues=["Real 2010 wording ('is scheduled'); the Games have since taken place in London."]),
mcq("C19", "Which of the following is not associated with the United Nations Organisation (UNO)?", ["ILO", "WHO", "WIPO", "ASEAN"], 3, "ILO, WHO and WIPO are UN specialised agencies; ASEAN is a regional association of South-East Asian nations."),
new("N1", "In which year was archery declared the national sport of Bhutan?", ["1961", "1971", "1981", "1991"], 1, "Archery was declared the national sport in 1971, the year Bhutan joined the United Nations. Source: Bhutan Olympic Committee, https://bhutanolympiccommittee.org/?p=42"),
new("N2", "How is the Speaker of Bhutan's National Assembly chosen under the Constitution?", ["Appointed by the Druk Gyalpo on the advice of the Prime Minister", "Elected by the members of the National Assembly from among themselves", "Nominated by the ruling party", "Elected by a joint sitting of Parliament"], 1, "The National Assembly elects its Speaker and Deputy Speaker from among its own members (Constitution, Article 12)."),
new("N3", "Bhutan and India established formal diplomatic relations in", ["1949", "1961", "1968", "1971"], 2, "Formal diplomatic relations were established in January 1968 (the Treaty of Friendship dates from 1949; Bhutan joined the UN in 1971). Source: Royal Bhutanese Embassy, New Delhi, https://www.mfa.gov.bt/rbedelhi/about-us/about-the-embassy/"),
new("N4", "Under the Disaster Management Act of Bhutan 2013, the National Disaster Management Authority is chaired by the", ["Prime Minister", "Home Minister", "Gyalpoi Zimpon", "Cabinet Secretary"], 0, "The Act makes the Prime Minister the ex-officio chairperson of the National Disaster Management Authority (the Home Minister is vice chairperson). Source: Disaster Management Act of Bhutan 2013, https://leap.unep.org/en/countries/bt/national-legislation/disaster-management-act-bhutan-2013"),

dz("D1", 1, DZP + """

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིནམ་ལས་ འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢༠)

༡- ཆིབས་གྲལ་འདི་ ག་ཅི་ཨིན་ན་དང་ ག་གི་སྐབས་ལུ་ འབད་སྲོལ་ཡོདཔ་ཨིན་ན? (༤)""",
   [("ཆིབས་གྲལ་ - མི་ཆེ་མཐོ་དང་ སྐུ་མགྲོན་གལ་ཅན་ཚུ་ལུ་ ཕེབས་བསུ་ཞུ་ནིའི་ མཛད་སྒོ།", 2),
    ("མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ རྗེ་མཁན་པོ་ སྐུ་མགྲོན་ཚུ་ ཕེབས་པའི་སྐབས་ དེ་ལས་ རབ་གནས་དང་ མཛད་སྒོ་ཆེ་ཤོས་ཀྱི་སྐབས།", 2)],
   "ཆིབས་གྲལ་འདི་ མི་ཆེ་མཐོ་དང་ སྐུ་མགྲོན་གལ་ཅན་ཚུ་ལུ་ ཕེབས་བསུ་ཞུ་ནིའི་ མཛད་སྒོ་ཅིག་ཨིན། མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་དང་ རྗེ་མཁན་པོ་ རྒྱལ་ཁབ་གཞན་ལས་ ཕེབས་པའི་ སྐུ་མགྲོན་ཚུ་ རྫོང་ ཡང་ན་ མཛད་སྒོའི་ས་ཁོངས་ནང་ ཕེབས་པའི་སྐབས་ དེ་ལས་ རབ་གནས་དང་ མཛད་སྒོ་ཆེ་ཤོས་ཚུ་གི་སྐབས་ལུ་ འབད་སྲོལ་ཡོད།"),
dz("D2", 2, """༢- ཆིབས་གྲལ་གྱི་འགོ་ལུ་ སྤོས་ཐོགས་ཏེ་ རོལ་མོ་བཏང་དགོ་པའི་ དགོས་པ་ག་ཅི་སྨོ? (༤)""",
   [("སྤོས་ཀྱི་དྲི་མ་དང་ རོལ་མོའི་སྒྲ་གིས་ གདོན་བགེགས་ཚུ་ བསལ་ནི།", 2), ("རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ནི་ (གུས་ཞབས་དང་ དགའ་བསུ་ སྟོན་ནི)།", 2)],
   "སྤོས་ཀྱི་དྲི་མ་དང་ རྒྱ་གླིང་དང་ དུང་གི་ སྒྲ་གིས་ གདོན་བགེགས་ཚུ་ བསལ་ཏེ་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ཨིན་ཟེར་ ཡིད་ཆེས་ཡོད། དེ་མ་ཚད་ ཕེབས་མི་ མི་ཆེ་མཐོ་ལུ་ གུས་ཞབས་དང་ དགའ་བསུ་ སྟོན་ནིའི་དོན་ལུ་ཨིན།"),
dz("D3", 3, """༣- ཆིབས་གྲལ་ནང་ཞུགས་མི་ཚུ་གིས་ ག་དེ་སྦེ་ གྱོན་ཏེ་ ག་དེ་སྦེ་ འགྱོཝ་ཨིན་ན? (༤)""",
   [("གོ་དང་དཀྲ་ ལེགས་ཤོམ་སྦེ་ གྱོན་ཏེ་ བཀབ་ནེ་ བཀབ་དགོ།", 2), ("གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ འགྱོཝ་ཨིན། (འགོ་ལུ་ སྤོས་ཐོགས་མི་ ཤུལ་ལས་ རྒྱ་གླིང་དང་ དུང་)", 2)],
   "ཆིབས་གྲལ་ནང་ཞུགས་མི་ཚུ་གིས་ གོ་དང་དཀྲ་ ལེགས་ཤོམ་སྦེ་ གྱོན་ཏེ་ བཀབ་ནེ་ བཀབ་སྟེ་ གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ འགྱོཝ་ཨིན། འགོ་ལུ་ སྤོས་ཐོགས་མི་ཚུ་ དེ་གི་ཤུལ་ལས་ རྒྱ་གླིང་དང་ དུང་གི་སྒྲ་ ཡོདཔ་ཨིན།"),
dz("D4", 4, """༤- ད་རེས་ནངས་པའི་ དུས་ཚོད་ནང་ ཆིབས་གྲལ་གྱི་ལམ་སྲོལ་འདི་ དགོས་པ་ཡོད་མེད་ཀྱི་ ཁྱོད་རའི་ བསམ་འཆར་བྲིས། (༤)""",
   [("བསམ་འཆར་ གསལ་ཏོག་ཏོ།", 1), ("རྒྱུ་མཚན་ ཉུང་མཐའ་ གཉིས་ (གུས་ཞབས། རྟེན་འབྲེལ། ངོས་འཛིན། སྐུ་མགྲོན་ལུ་ ལམ་སྲོལ་ ངོ་སྤྲོད།) ཡང་ན་ (ཟད་འགྲོ། དུས་ཚོད།)", 2), ("ཡིག་སྡེབ་དང་ བརྡ་སྤྲོད་ ཀྲིག་ཀྲི།", 1)],
   "ངེ་གི་བསམ་འཆར་ལུ་ ད་རེས་ནངས་པ་ཡང་ ཆིབས་གྲལ་གྱི་ ལམ་སྲོལ་འདི་ དགོས་པ་ཡོད། དེ་འབདཝ་ད་ འ་ནི་གིས་ མི་ཆེ་མཐོ་དང་ སྐུ་མགྲོན་ཚུ་ལུ་ གུས་ཞབས་དང་ དགའ་བསུ་ སྟོན་ཚུགས། དེ་མ་ཚད་ འབྲུག་གི་ ངོས་འཛིན་དང་ ལམ་སྲོལ་ཁྱད་པར་ཅན་འདི་ རྒྱལ་ཁབ་གཞན་གྱི་ མི་ཚུ་ལུ་ ངོ་སྤྲོད་འབད་ཚུགས། ཨིན་རུང་ ཟད་འགྲོ་དང་ དུས་ཚོད་ མང་དྲགས་མ་སོང་པར་ འབད་དགོ།"),
dz("D5", 5, """༥- ཆིབས་གྲལ་གྱི་ལམ་སྲོལ་འདི་གིས་ ང་བཅས་ར་གི་ ལམ་སྲོལ་ ཉམས་སྲུང་འབད་ནི་ལུ་ ཕན་པ་ཡོད་མེད་ཀྱི་ ཞིབ་དཔྱད་ཐུང་ཀུ་ཅིག་བྲིས། (༤)""",
   [("ཕན་པ་ཡོད་མེད་ཀྱི་ ཁ་ཐུག་ གསལ་ཏོག་ཏོ།", 1), ("རྒྱུ་མཚན་ (ན་གཞོན་ཚུ་ ཆིབས་གྲལ་ནང་ཞུགས་ཏེ་ སྦྱོང་ཚུགས། གོ་དཀྲ་ བཀབ་ནེ་ རོལ་མོའི་ ལམ་སྲོལ་ཚུ་ ཉམས་སྲུང་། དོན་དག་ ཧ་གོ་དགོ།)", 2), ("ཡིག་སྡེབ་དང་ བརྡ་སྤྲོད་ ཀྲིག་ཀྲི།", 1)],
   "ཆིབས་གྲལ་གྱི་ ལམ་སྲོལ་འདི་གིས་ ང་བཅས་ར་གི་ ལམ་སྲོལ་ ཉམས་སྲུང་འབད་ནི་ལུ་ ཕན་པ་ ཡོད། ཆིབས་གྲལ་ནང་ ཞུགས་མི་ ན་གཞོན་ཚུ་གིས་ གོ་དཀྲ་དང་ བཀབ་ནེ་ གྱོན་ཐངས་ རོལ་མོ་དང་ གུས་ཞབས་ཀྱི་ ལམ་སྲོལ་ཚུ་ ལག་ལེན་ཐོག་ལས་ སྦྱོང་ཚུགས། ཨིན་རུང་ ལམ་སྲོལ་འདི་གི་ དོན་དག་ ཧ་གོ་སྟེ་ མ་འབད་བ་ཅིན་ སྟོན་ཚུལ་རྐྱངམ་ཅིག་ ཨིན་འགྱོཝ་ཨིན། དེ་འབདཝ་ལས་ ཕམ་དང་ སློབ་དཔོན་ཚུ་གིས་ དོན་དག་ སློབ་སྟོན་འབད་དགོ།"),
dict(key="T1", real=True, type=T, marks=15, topic="Translation: English to Dzongkha",
     issues=[DZ, SCAN + " (Instruction line only; the English notice is printed and was read with certainty.)",
             "The mobile number in the notice is replaced by [mobile number] (personal data).",
             "Official Dzongkha names in the model answer (Ministry of Home and Cultural Affairs, People's Welfare Fund) should be confirmed."],
     stem="""འོག་ལུ་ ཨིང་སྐད་ནང་ཡོད་མི་ གསལ་བསྒྲགས་འདི་ ལེགས་ཤོམ་འབད་ རྫོང་ཁ་ནང་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

""" + TR,
     key_points=[("གོ་དོན་ཚངམ་ - དོན་ཚན་ཆ་ཚང་ (ས་ཡོམ་ ༦.༣ ཚེས་ ༢༡/༩/༢༠༠༩ ཆུ་ཚོད་ ༢:༥༥། བློན་ཆེན་དང་ སྡེ་ཚན་ ༢༣ ལུ་ ཕེབས། སྡེ་ཚན་གྱི་ འཐུས་མི། སྐྱོབ་རོགས་ཀྱི་ ལཱ། རོགས་རམ་ སྐྱིད་སྡུག་ དངུལ་འཛིན། བཀའ་དྲིན་ཞུ་ནི།)", 8),
                 ("མིང་ ཚེས་གྲངས་ ཨང་གྲངས་ ཀྲིག་ཀྲི། ཞེ་ས་ (ཕེབས། བཀའ་རྒྱ།) བཀོད་རིས།", 3),
                 ("ཡིག་སྦྱོར་དང་ བརྡ་སྤྲོད།", 4)],
     model="""ནང་སྲིད་དང་ སྤྱི་ལས་ ལྷན་ཁག
རོགས་རམ་ ཞུ་བའི་ གསལ་བསྒྲགས།

སྤྱི་ལོ་ ༢༠༠༩ སྤྱི་ཟླ་ ༩ པའི་ སྤྱི་ཚེས་ ༢༡ ཕྱི་ཆ་ ཆུ་ཚོད་ ༢:༥༥ ལུ་ རིག་ཊར་ ཚད་གཞི་ ༦.༣ ཡོད་པའི་ ས་ཡོམ་ཅིག་ འབྲུག་ལུ་ བྱུང་སྟེ་ མི་ཚེ་དང་ རྒྱུ་དངོས་ལུ་ གནོད་སྐྱོན་ ཚབས་ཆེན་ བྱུང་ཡོད།

མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ བཀའ་རྒྱ་བཞིན་ བློན་ཆེན་མཆོག་དང་ གཞུང་གི་ སྡེ་ཚན་ མཐོ་རིམ་ཅིག་ སྤྱི་ཚེས་ ༢༣ ལུ་ གནོད་སྐྱོན་ཕོག་པའི་ རྫོང་ཁག་ཚུ་ནང་ གནོད་སྐྱོན་ བརྟག་ཞིབ་འབད་ནི་དང་ གནོད་སྐྱོན་ཕོག་མི་ཚུ་ལུ་ སེམས་གསོ་དང་ ཐུགས་བསམ་ ཞུ་ནིའི་དོན་ལུ་ ཕེབས་ཡི། སྡེ་ཚན་འདི་ནང་ ནང་སྲིད་བློན་པོ་ རྒྱལ་པོའི་གཟིམ་དཔོན་ དེ་ལས་ ལྷན་རྒྱས་དྲུང་ཆེན་ཚུ་ ཡོད།

མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ ས་ཡོམ་བྱུང་ཞིནམ་ལས་ འཕྲལ་ར་ བཏང་གནང་མི་ རྒྱལ་གཞུང་དམག་སྡེ་དང་ རྒྱལ་པོའི་གཟིམ་དཔོན་གྱི་ ལུང་ཕྱོགས་ཡིག་ཚང་ཚུ་གི་ རྒྱབ་སྐྱོར་ཐོག་ལས་ རྫོང་ཁག་བདག་སྐྱོང་དང་ ས་གནས་གཞུང་ཚུ་གིས་ གནས་སྐབས་ཀྱི་ སྡོད་ཁྱིམ་ བརྩིགས་ནི་ གཞི་རྟེན་མཐུན་རྐྱེན་ ལེགས་བཅོས་འབད་ནི་ དེ་ལས་ གནོད་སྐྱོན་ཕོག་མི་ཚུ་ལུ་ དགོས་མཁོ་ཅན་གྱི་ ཅ་ཆས་ བྱིན་ནིའི་ སྐྱོབ་རོགས་ཀྱི་ ལཱ་ཚུ་ ཤུགས་ཅན་སྦེ་ འབད་དོ་ཡོད།

སྤྱི་ཚོགས་ཀྱི་ གནས་རིམ་ ག་ར་ལས་ མི་སེར་ཚུ་གིས་ གནོད་སྐྱོན་ཕོག་མི་ཚུ་ལུ་ སེམས་ཤུགས་དང་ མཐུན་སྒྲིལ་ སྟོན་ཡོདཔ་མ་ཚད་ མི་མང་རབ་ཅིག་གིས་ སྐྱོབ་རོགས་ཀྱི་ ལཱ་ལུ་ རོགས་རམ་ ཞུ་ནིའི་ འདོད་པ་ སྟོན་ཡི།

མི་སེར་སྐྱིད་སྡུག་ དངུལ་འཛིན་ (སྐྱིད་སྡུག་) ལུ་ དངོས་པོ་ ཡང་ན་ དངུལ་ཐོག་ལས་ རོགས་རམ་ ཞུ་ནིའི་དོན་ལུ་ གཟིམ་དཔོན་འོགམ་ པདྨ་ཚེ་དབང་ལུ་ ཁ་པར་ཨང་ [mobile number] ནང་ འབྲེལ་བ་འཐབ་གནང་། རྒྱལ་པོའི་གཟིམ་དཔོན་ ཡིག་ཚང་གིས་ རོགས་རམ་དེ་ཚུ་ འབྲེལ་ཡོད་ ལས་སྡེ་ཚུ་དང་ གྲོས་བསྡུར་འབད་དེ་ དུས་ཚོད་ཁར་ ལེགས་ཤོམ་སྦེ་ བགོ་བཤའ་ རྐྱབ་ནི་ཨིན།

དཀའ་ངལ་གྱི་ དུས་སྐབས་འདི་ནང་ སེམས་ཁར་བཞག་སྟེ་ རོགས་རམ་ ཞུ་མི་ ག་ར་ལུ་ རྒྱལ་གཞུང་གིས་ སེམས་ཁོང་ལས་ བཀའ་དྲིན་ཆེ་ཟེར་ ཞུ་ནི་ཨིན།

(Bhutan Today)"""),
]

# ---- Founder rule (21 Nov 2026): older-year questions follow the marks of the LATEST paper (2025: Dzongkha
# comprehension 20, translation 15). The 2010 comprehension (2+2+2+4+5 = 15) is replaced above by a new one already set
# to the latest marks (5 x 4 = 20); no further re-marking is needed.
