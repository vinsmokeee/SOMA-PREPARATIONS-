"""ME Dzongkha category Paper II (English Language and Current Affairs), BCSE 2019 - real paper (PDF sent by the founder for
the Dzongkha category older-years round 1, Dec 2026). Exam held 12 October 2019; 3 hours + 15 minutes reading. Pages: the
paper says 7 printed pages and all 7 are present.
Layout: the same sections and marks as the latest (2025) paper, so it is ADDED to the paper's pattern: Section I essay any 1
(25), Section II letter any 1 (20), Section III comprehension (Question A 5 x 1 multiple choice written as letters, B/C/D 5
each = 20), Section IV translation Dzongkha -> English (25), Section V current affairs 10 MCQ x 1. 2019 offered 3 essays and
3 letters (2025 offers 2 of each) - all are loaded, as in the 2020-2023 modules. No re-marking was needed.
Replaced by new questions of the same kind (marked new):
- Section III Question A item 2 ("people in the workplaces lack": (b) skills for the job and (c) respect and spiritual
  support are both defensible from the passage) -> A2 new item on the 'soft skills' the passage names.
- Current affairs, out of date: Q5 (Chandrayaan-2's planned landing, 2019 news) -> V11 (Chandrayaan-3's landing near the
  lunar south pole, 23 August 2023); Q8 (South Asia Satellite ground station in Thimphu: (b), (c) and (d) all defensible, and
  2019 news) -> V12 (BHUTAN-1, Bhutan's first satellite); Q9 (Brexit as a "prevailing issue": the UK left the EU on 31 January
  2020) -> V13; Q10 ("women members in the current government": changes with every Parliament and the option set could not
  be confirmed) -> V14 (Bhutan's first woman minister).
Sources for the new items: ISRO, Chandrayaan-3 mission page (https://www.isro.gov.in/Chandrayaan3_Details.html); JAXA,
BIRDS-2 CubeSats (https://iss.jaxa.jp/en/kiboexp/news/180626_birds-2.html) and Wikipedia BHUTAN-1
(https://en.wikipedia.org/wiki/BHUTAN-1); UK Government, "Brexit: what you need to know" / EU Withdrawal Agreement (UK left
the EU on 31 January 2020, https://www.gov.uk/government/topical-events/brexit); The Bhutanese, "Bhutan gets its first
female minister" (https://thebhutanese.bt/bhutan-gets-its-first-female-minister/).
The kept current-affairs items are timeless facts (Constitution Art. 26 RCSC; Ugyen Wangchuck's KCIE 1905; Socratic method;
Mandela; Shaw - Nobel 1925 and Oscar 1939; Treaty of Sinchula 1865).
Translation passage: the PDF font dropped stacked letters; repaired from the page images (pages 5-6): ལྷན་ཁག (line break
removed), བོན་པོ -> བློན་པོ, སོབ་སྡེ -> སློབ་སྡེ, འཕོད་བསྟེན -> འཕྲོད་བསྟེན, བདུན་ཕག -> བདུན་ཕྲག (DDC Dictionary 2013 p.437),
སབ -> སླབ, བོ་སབ་སོདཔ -> བློ་སླབ་སྡོདཔ, སོམ -> སྦོམ, ཀླདཔ (DDC p.7). A fluent Dzongkha reader must compare it with the PDF.
Printing slips corrected in the passage: "Joseph F. Coats, president of Coats &Jarreet Inc." -> "Joseph F. Coates ... Coates &
Jarratt Inc." (the futurist's firm), "these worker" -> "workers", "ifthey" -> "if they", "voice-mails messages" -> "voice-mail
messages"; essay 2 "Discuss how does this situation affect" -> "how this situation affects"; letter 2 "You letter" -> "Your";
current affairs "Barrack" -> "Barack", "John Lenon" -> "John Lennon".
Repeats: none (checked against the live Dzongkha-category stems and the 2018/2016 papers of this round).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_dzongkha2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
E, L, C, T, M = "essay", "long_answer", "passage", "translation", "mcq"

BATCH = "ME Paper II (Dzongkha category): BCSE 2019, batch 1"
GROUP_TAG = "2019b1"
PAPER = "me-dzongkha-2"
SUBJECT = "english-language-current-affairs"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}
DZ_ISSUE = "Dzongkha text: please have a fluent Dzongkha reader check it before publishing."
GRP = "me-dzongkha-2-2019b1-s3-cp"

TRANSLATION = """གསོ་བ་ལྷན་ཁག་གིས་ཕ་མའི་སྐྱོང་བཞག་དང་འབྲེལ་བ་འཐབ་ཐངས་ཡར་དྲག་གཏང་ནི།

རྒྱལ་ཁབ་ནང་འཁོད་ལུ་ ཨ་ལུ་ཚུ་དང་འབྲེལ་བ་འཐབ་ནི་དང་ རྩེད་འདོད་ཅན་གྱི་སྐྱོང་བཞག་ལེགས་བཅོས་འབད་ཐབས་ལུ་ གསོ་བ་ལྷན་ཁག་གིས་ གསོ་བའི་ལམ་ལུགས་ནང་ གཅིག་སྒྲིལ་དང་ཡར་དྲག་གཏང་ནི་ དེ་ལས་ཕ་མའི་སྐྱོང་བཞག་བྱིན་ནི་གི་ གཞི་བཀོད་ལག་ལེན་འཐབ་ནི་ཨིན་པས། གཞི་བཀོད་ཟིན་བྲིས་དེ་ཡང་ སྤྱི་ཟླ་ ༩ པའི་ཚེས་ ༡༠ ལུ་ གསོ་བ་བློན་པོ་བདེ་ཆེན་དབང་མོ་གིས་ བརྗེ་སོར་འབད་ཡོདཔ་བཞིན་དུ་ གེ་སར་རྒྱལ་པོ་གསོ་རིག་གཙུག་ལག་སློབ་སྡེ་དང་ གསོ་བ་ལྷན་ཁག་གི་ མི་དམངས་གསོ་བའི་འཕྲོད་བསྟེན་ལས་ཁུངས་ཀྱིས་ལག་ལེན་འཐབ་ནི་ཨིན་པས། རྩེད་འདོད་ཅན་གྱི་ཕ་མའི་སྐྱོང་བཞག་བྱིན་ནི་གི་གཞི་བཀོད་དེ་ཡང་ བདུན་ཕྲག་ཅིག་གི་ནང་འཁོད་ལུ་ གཞུང་འབྲེལ་ཐོག་འབྲེལ་ཡོད་ལས་སྡེ་ཚུ་དང་ གན་ཡིག་གུ་མཚན་རྟགས་བཀོད་ནི་ཨིན་པས།

ལས་འགུལ་དེ་ སྤྱི་ལོ་ ༢༠༡༧-༡༨ ལུ་ ཨ་ལུ་གོང་འཕེལ་གཅེས་སྐྱོང་གི་ མོ་བཏབ་ལས་འགུལ་མཐར་འཁྱོལ་ཅན་བྱུང་པའི་ཤུལ་ལས་ བཟོ་ཡོདཔ་ཨིན་པས། ལོ་ ༣ གྱི་ ལས་འགུལ་དེ་ལུ་ ཌེན་མཱག་ལུ་ཡོད་པའི་ ཨ་ལུའི་རྩེདམོ་བཟོ་མི་ ཡོངས་གྲགས་ཅན་ ལེ་གོ་གཞི་ཚོགས་ཀྱིས་ མ་དངུལ་གྲོགས་རམ་ དངུལ་ཀྲམ་ས་ཡ་ ༦༣ དེ་ཅིག་ རྒྱབ་སྐྱོར་འབད་ཡོདཔ་ཨིན་པས། ལས་ཁུངས་ཀྱི་ལས་རིམ་དབྱེ་དཔྱདཔ་གིས་སླབ་མིའི་ནང་ ལས་འགུལ་དེ་གིས་ སྐྱེས་ལོ་ ༣ མན་ཆད་ འབད་མི་ ཨ་ལུའི་ཕམ་གྱི་བར་ན་དང་ ཨ་ལུ་ལྟ་མི་དང་ཨ་ལུའི་བར་ན་ དེ་ལས་རང་གི་ཨ་ལུ་དང་རྒས་ཤོས་ཚུ་གི་བར་ན་ འབྲེལ་བ་དང་སྐྱོང་བཞག་བྱིན་ཏེ་རྩེདམོ་རྩེ་ཐོག་ལས་ འབྲེལ་བ་འཐབ་སྟེ་བཞག་ནི་ལུ་ ལྷན་ཐབས་འབྱུང་ཚུགས་ཟེར་ཨིན་པས། ཁོ་གིས་དཔེ་དང་འདྲཝ་སྦེ་སླབ་མིའི་ནང་ རྒས་ཤོས་ཚུ་གི་བར་ན་ བློ་སླབ་སྡོདཔ་ད་ ཨ་ལུ་ཚུ་གིས་སྐད་རྐྱབ་པའི་སྐབས་ ཚོགས་བརྡ་གཏང་ནི་དེ་ ལེགས་ཤོམ་མེན་མི་དེ་ཡང་ ཨ་ལུ་ཚུ་གི་ཀླདཔ་ གོང་འཕེལ་འགྱོ་བའི་བསྒང་ཡོདཔ་ལས་ ཀླདཔ་གི་ཁམས་ཕན་ཚུ་ལུ་ གནོད་སྐྱོན་རྐྱབ་ནིའི་ཉེན་ཁ་སྦོམ་ཡོད་ཟེར་ཨིན་པས།"""

PASSAGE = """Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Hard Edges, Soft Skills (Ann Combs)

Technological advances have indeed been a fantastic boon to business in terms of speed and scope. Time has been compressed into femtoseconds.* Geography is irrelevant. But what corporations - and the people who work in them - sometimes forget is that what makes a message important is the content, not the means of sending it.

As Mark Starowicz, the project director and the executive director of a Broadcasting Corporation said, "What we are seeing may be occasioned by one piece of technology - the microchip - but it is not one revolution; it is a cluster of revolutions. Sometimes - I find it interesting - we are actually seeing the return of old media that we thought were dead or static. The digital age has, for example, resurrected telegraphy in the form of e-mail, restoring an almost Victorian level of letter-writing. It is a revolution in telephony, a century-old medium where we weren't expecting much excitement."

When workers send e-mails, they are sending letters, reports, proposals or responses. When they leave voice-mail messages, they are exchanging notes of information. Yet the prevailing view is to downgrade the need to learn how to develop and present thoughtful, well-crafted, clear content. The definition of technological literacy rarely, if ever, appears to include writing and speaking skills.

When workers use real-time video, video conferencing and other highly sophisticated technological tools, they are still sitting in isolation in front of a monitor. Even if they can see the person with whom they are linked, they will be blocked by a barrier that does not let them see or hear, for example, a foot tapping impatiently. Nor will they have the opportunity to build a friendship bit by bit by sharing moments of understanding over an informal lunch.

The day will come when 21st-century workers finally begin to understand that they need and want something more. The tools, however sophisticated, will lose their lustre, as workers realize they are not truly connecting to their workplaces or to each other. That is when the demand for a new language characterised by honesty, energy and clarity will become a clamour - the day workers become aware of their hunger for true, full circle - say - listen - hear communication. They will be as hungry for it as they are for respect, regard and a spiritually supportive workplace.
*femtoseconds: a quadrillionth of a second

This realization will also dawn on employers as they wage the war for talent. The first effects in the marketplace of knowledge workers being fought over are already being felt. But the shortcomings of these workers are also becoming apparent. As reported in Stepping Up: Skills and Opportunities in the Knowledge Economy, a study done in 2000, these workers are technically skilled but they generally do not have the 'soft skills', such as team work and oral and written communications. They are valuable for their technical talents and skills for moving messages across time and space, but they have not developed the discerning and the intuitive skills of human discourse. They are not equipped to say, listen and hear beyond tightly defined boundaries. They are clumsy in social environments.

These workers will become liabilities that corporations cannot tolerate if they are to compete successfully in the global marketplace.

Joseph F. Coates, president of Coates & Jarratt Inc., a Washington D.C. company engaged in futures research, lays some of the responsibility at the door of the educational system. "The most important skills for the worker... are skills in communication - not just reading and writing, but in computation, and perhaps most importantly of all, in listening. Other skill needs will emphasize human interaction, sensitivity to people, ability to work in teams - the sort of things that are reflected in a number of interesting books and reports on emotional intelligence.\""""

E_INSTR = """Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)
"""
L_INSTR = "Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content."


def ca(key, topic, stem, opts, ans, exp, new=False):
    return dict(key=key, real=not new, new=new, type=M, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp)


Q = [
dict(key="E1", real=True, type=E, marks=25, topic="Essay: public service", stem=E_INSTR + """
While international researches have shown that money is not the sole factor for employees to work harder, the government has raised the salary for the teachers and the health workers to motivate them. Do you think this move by the government will achieve the desired results? (25 marks)""",
     key_points=[("Introduction: the salary raise for teachers and health workers, the research that money is not the only motivator, and a clear stand", 4),
                 ("Ways the raise can help: recognition of two key professions, better living standard, attracts and retains talent, reduces attrition and moonlighting, morale", 7),
                 ("Limits: non-money motivators (recognition, workload, working conditions, career growth, leadership, autonomy, purpose); raise alone may not change performance; fairness to other civil servants and fiscal cost", 7),
                 ("What else is needed for the desired results; conclusion consistent with the stand", 4),
                 ("Organisation, style and accuracy (300-350 words)", 3)],
     model="""Introduction: Teachers and health workers shape the minds and protect the lives of the nation. The government raised their salaries to motivate them, even though research shows that money is not the only reason people work harder. I believe the raise will partly achieve its aims, but only if it is supported by other measures.
How it helps: A higher salary shows that the state values these professions. It eases the financial worries of teachers and nurses, many of whom serve in remote places, and lets them focus on their work instead of second jobs. It can attract bright graduates to teaching and medicine and slow the loss of experienced staff to other sectors or abroad. Good morale usually means better service to students and patients.
Limits: Herzberg and other researchers show that pay mainly removes dissatisfaction; real motivation comes from recognition, manageable workloads, good working conditions, professional growth, supportive leadership and a sense of purpose. A teacher with fifty students and heavy paperwork, or a nurse on endless night shifts, will not become more motivated by money alone. The raise also has a large fiscal cost and may cause resentment in other parts of the civil service.
What else is needed: Fair performance management, reduced administrative work, professional development, better housing and facilities in rural areas, and public appreciation.
Conclusion: The salary raise is a welcome and necessary first step. Combined with non-financial support, it can achieve the desired results of better education and health care for every Bhutanese."""),
dict(key="E2", real=True, type=E, marks=25, topic="Essay: rural development", stem=E_INSTR + """
Vacant houses (gungtongs) and fallow lands are becoming increasingly common in rural Bhutan. Discuss how this situation affects Bhutan's economy. (25 marks)""",
     key_points=[("Introduction: what gungtongs and fallow land are; rural-urban migration as the cause", 4),
                 ("Effects on agriculture and food security: lower production, more food imports, trade deficit and pressure on foreign currency (rupee)", 6),
                 ("Effects on towns and the labour market: urban crowding, unemployment, housing cost, strain on services; ageing, labour shortage and wildlife damage in villages", 6),
                 ("Wider effects: loss of rural economy and culture, wasted infrastructure, regional imbalance; brief remedies (farm mechanisation, markets, rural jobs, irrigation, youth in agriculture)", 6),
                 ("Organisation, style and accuracy (300-350 words)", 3)],
     model="""Introduction: In many villages houses stand locked and empty (gungtong) and terraced fields lie fallow because families have moved to towns or abroad in search of jobs, education and comfort. This trend harms Bhutan's economy in several ways.
Agriculture and food security: When farms are abandoned, the country grows less rice, maize, vegetables and dairy. Bhutan then imports more food, mostly from India, widening the trade deficit and draining scarce rupee reserves. The goal of food self-sufficiency moves further away.
Towns and jobs: Migrants crowd Thimphu and Phuentsholing, where housing becomes expensive, services are stretched and many young people remain unemployed. Meanwhile the villages are left with the elderly, who cannot work the land; labour becomes scarce and wild animals destroy the remaining crops, pushing more families out.
Wider effects: Roads, schools, electricity and irrigation built in villages are under-used, so public investment is wasted. Rural crafts and traditions decline, and the gap between regions grows.
Remedies: Farm mechanisation, irrigation, crop protection, better roads to markets, fair prices, farm credit, and support for youth and cooperatives in commercial farming can make rural life viable again.
Conclusion: Gungtongs and fallow land are not only a social problem; they weaken production, increase dependence on imports and waste national resources. Reviving the rural economy is essential for balanced and self-reliant development."""),
dict(key="E3", real=True, type=E, marks=25, topic="Essay: social services", stem=E_INSTR + """
The government should stop providing free social services like education and health. Argue for or against. (25 marks)""",
     key_points=[("Introduction: free education and health care in Bhutan (Constitution Art. 9) and a clear stand", 4),
                 ("Main arguments for the chosen side, developed with examples (e.g. against: equity, poverty, GNH, constitutional duty, human capital, rural poor; for: cost, misuse, quality, sustainability)", 10),
                 ("Counter-argument acknowledged and answered (e.g. cost sharing for those who can pay, efficiency reforms)", 5),
                 ("Conclusion consistent with the stand", 3), ("Organisation, style and accuracy (300-350 words)", 3)],
     model="""Introduction: Since the 1960s Bhutan has provided free education and free basic health care, and the Constitution (Article 9) directs the State to provide them. Some argue that the country can no longer afford this. I argue against stopping free social services.
Equity: Most Bhutanese still live in rural areas and many families have low incomes. If school and hospital fees were charged, poor children, especially girls, would drop out and the sick would delay treatment until it is too late. Free services give every citizen an equal start, which is at the heart of Gross National Happiness.
Human capital: An educated and healthy population is the country's greatest asset. Investment in schools and health care pays back many times over through productivity, innovation and lower future health costs.
Social stability: Free services build trust between the people and the state and reduce inequality, preventing social tension.
Counter-argument: It is true that the cost is rising and that some services are misused. But the answer is to improve efficiency, prevent wastage, and perhaps ask the well-off to pay for special services such as private rooms - not to remove the basic right of all.
Conclusion: Free education and health care are a constitutional promise and the foundation of a just and happy society. The government should reform and strengthen them, not stop them."""),
dict(key="L1", real=True, type=L, marks=20, topic="Letter writing: informal letters", stem=L_INSTR + """

You are away on further studies when you hear that your younger brother or sister has been awarded a government scholarship after class XII. Write a letter to him/her expressing your happiness and advising him/her how to live and study in a foreign land. (20 marks)""",
     key_points=[("Informal letter layout: sender's address and date, friendly salutation, closing", 4),
                 ("Congratulations and genuine happiness at the scholarship", 4),
                 ("Practical advice on living abroad: budget, health, safety, adjusting to food/ climate/ culture, good company, keeping in touch with family", 6),
                 ("Advice on studying: time management, regular study, seeking help, using the library, avoiding distractions, remembering the country's trust; at least 150 words", 6)],
     model="""Hostel B, University of Peradeniya
Sri Lanka
20 October 2019

Dear Pema,

I was overjoyed when Ama called to tell me that you have been awarded a government scholarship! Congratulations - all your hard work in class XII has paid off, and the whole family is proud of you.

Since I have been studying abroad for two years, let me share some advice. First, look after yourself. The food and climate may be different, so eat well, sleep enough and see a doctor when you are unwell. Spend your stipend carefully; make a monthly budget and avoid borrowing. Choose your friends wisely and stay away from alcohol and drugs. Respect the local culture and people, and you will find them kind and helpful.

Second, about your studies: attend every class, take good notes and revise regularly instead of waiting for the exams. Use the library and do not hesitate to ask your lecturers when you do not understand something. Social media can eat up your time, so use it wisely.

Remember that this scholarship comes from the government and the people, and one day you will return to serve the country.

Call home every week. I will visit you during my next break.

With lots of love,
Your sister,
Karma"""),
dict(key="L2", real=True, type=L, marks=20, topic="Letter writing: formal letters", stem=L_INSTR + """

Stray dogs have become a serious issue in the locality you live in. Write a letter to the concerned local authority to address or minimise this issue. Your letter should contain the different risks that the dogs pose and suggest two remedial measures. (20 marks)""",
     key_points=[("Correct formal layout: sender's address, date, recipient's designation and address, subject line, salutation, closing and signature", 5),
                 ("The problem described: number of stray dogs in the locality", 3),
                 ("Risks: dog bites and rabies, attacks on children and the elderly, noise at night, traffic accidents, waste scattered, fear for walkers", 6),
                 ("Two remedial measures explained (e.g. sterilisation and vaccination drives, proper waste management, responsible ownership/ registration, shelters/ adoption)", 6)],
     model="""Tshering Wangmo
Changangkha
Thimphu
15 October 2019

The Thrompon
Thimphu Thromde
Thimphu

Subject: Request to address the problem of stray dogs in Changangkha

Respected Sir,

I am writing on behalf of the residents of Changangkha to draw your attention to the growing number of stray dogs in our locality.

Packs of dogs gather near the garbage points and along the footpaths. Several people, including two schoolchildren, have been bitten this year, and residents fear the risk of rabies. Children and the elderly are afraid to walk to school or to the lhakhang early in the morning. The dogs bark and fight all night, so people cannot sleep, they chase motorbikes and cars and cause accidents, and they scatter garbage across the road.

We would like to suggest two measures. First, the Thromde, together with the livestock office, could carry out a sterilisation and anti-rabies vaccination drive so that the number of dogs falls humanely over time. Second, the garbage points should be covered and cleared regularly, because open waste is the main source of food for the dogs; residents can also be encouraged to register and keep their own dogs responsibly.

We hope you will take early action. We are ready to support any campaign in our area.

Yours faithfully,
(Signature)
Tshering Wangmo"""),
dict(key="L3", real=True, type=L, marks=20, topic="Letter writing: formal letters", stem=L_INSTR + """

You are a resident of Depong Geog in Mongar. A neighbouring Geog has invited you and your friends for a friendly match, but you have no vehicle to go there. Write a letter to your Gup requesting him/her for the Geog vehicle to go for the match. Your letter should contain information on when you need the vehicle and how the match could be beneficial, especially to your Geog. (20 marks)""",
     key_points=[("Correct formal layout", 5),
                 ("The invitation and the request for the Geog vehicle", 4),
                 ("When the vehicle is needed: date, time of departure and return, number of players", 4),
                 ("Benefits to the Geog: friendship between geogs, healthy activity for youth away from alcohol and drugs, team spirit, Geog's good name, possible future cooperation; offer to pay fuel/ take care of the vehicle", 7)],
     model="""Sonam Dorji
Depong Geog
Mongar
1 November 2019

The Gup
Depong Geog Administration
Mongar

Subject: Request for the Geog vehicle for a friendly football match

Respected Gup,

The youth of Saleng Geog have invited the youth of our Geog for a friendly football match at their ground. As we do not have any vehicle, I humbly request you to kindly let us use the Geog vehicle.

We would need the vehicle on Saturday, 9 November 2019. We would leave Depong at 7 a.m. and return the same evening by 6 p.m. Our team has fifteen players and a coach.

The match will benefit our Geog in many ways. It will build friendship and cooperation between the two geogs. It gives our young people a healthy way to spend their weekend, away from alcohol, drugs and idleness, and builds discipline and team spirit. Representing Depong well will bring a good name to our Geog, and the games could lead to an inter-geog tournament in the future.

We will contribute towards the fuel, follow the driver's instructions and take good care of the vehicle.

I hope you will consider our request favourably.

Yours faithfully,
(Signature)
Sonam Dorji
Captain, Depong Youth Football Team"""),
dict(key="S3A", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=1, issues=["Item 2 is new: the real item 2 had two defensible answers."], stem=PASSAGE + """

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).
1. According to the essay, technological advancement cannot replace the
a) geographical boundaries.  b) form of communication.  c) content of messages.  d) time zones.
2. (New question) According to the study mentioned in the passage, the 'soft skills' that technically skilled workers generally lack include
a) team work and oral and written communication.  b) computer programming and data entry.  c) moving messages across time and space.  d) operating video-conferencing tools.
3. The word 'resurrected' (2nd paragraph) means the same as
a) revived  b) reviewed  c) recreated  d) reinstated
4. The essay suggests that technological literacy currently gives less importance to
a) software skills.  b) communication skills.  c) video conferencing skills.  d) writing and listening skills.
5. The most probable reason for the author in writing this essay is to
a) persuade the readers that technology can never replace human beings.  b) inform the readers that the increased dependence on technology reduces the humane factor.  c) warn the readers that technology will, one day, replace human beings.  d) inform the readers that the increased technological skills increases production.""",
     key_points=[("1 (c)", 1), ("2 (a) - new", 1), ("3 (a)", 1), ("4 (b)", 1), ("5 (b)", 1)],
     model="""1 (c)  2 (a)  3 (a)  4 (b)  5 (b)
1: "what makes a message important is the content, not the means of sending it."
2: the study says the workers "do not have the 'soft skills', such as team work and oral and written communications"; (c) is a skill they do have.
3: telegraphy, thought dead, has been brought back to life (revived) as e-mail.
4: technological literacy "rarely, if ever" includes writing and speaking skills - communication skills; (d) leaves out speaking and adds listening, which this sentence does not name.
5: the writer shows that relying on tools leaves workers isolated and short of human communication skills."""),
dict(key="S3B", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=2, stem="""Question B (5 marks)
Has technology promoted efficiency in the workplace? Explain.""",
     key_points=[("Clear stand (partly/ yes and no) with explanation", 1),
                 ("Yes: speed and scope, time compressed, geography irrelevant, e-mail, voice-mail, video conferencing let messages move instantly", 2),
                 ("But: content and communication skills are neglected, workers sit in isolation, miss body language and informal relationships, lack soft skills and become 'liabilities' - so real efficiency is limited", 2)],
     model="""Only partly. Technology has made work much faster and wider in reach: as the passage says, time has been compressed into femtoseconds and geography is irrelevant. E-mail, voice-mail and video conferencing let workers send letters, reports and proposals instantly anywhere. However, efficiency is not only speed. The writer argues that people now neglect the content of their messages and the skills of writing, speaking and listening. Workers sit alone in front of monitors, cannot read body language such as an impatient foot, and miss the friendships built over an informal lunch. Without these soft skills they communicate poorly and may become liabilities to their companies. So technology has increased speed, but true efficiency also needs clear, human communication."""),
dict(key="S3C", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=3, stem="""Question C (5 marks)
What skills, according to the essay, do employers want in their workers?""",
     key_points=[("Soft skills: team work; oral and written communication", 2),
                 ("Discerning and intuitive skills of human discourse: the ability to say, listen and hear; being at ease in social environments", 1.5),
                 ("Coates's list: communication (reading, writing, computation and above all listening), human interaction, sensitivity to people, ability to work in teams - emotional intelligence", 1.5)],
     model="""Employers want more than technical talent. They want 'soft skills' such as team work and good oral and written communication. They want workers with the discerning and intuitive skills of human discourse - people who can say, listen and hear beyond narrow boundaries and who are comfortable in social settings. Joseph Coates adds that the most important skills are communication skills: reading and writing, computation and, most of all, listening, together with human interaction, sensitivity to people and the ability to work in teams - the qualities described as emotional intelligence."""),
dict(key="S3D", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=4, stem="""Question D (5 marks)
What do you think is meant by 'emotional intelligence' (as mentioned at the end of the essay)? Why is it important in the workplace?""",
     key_points=[("Meaning: the ability to recognise, understand and manage one's own emotions and to understand and respond well to the emotions of others (self-awareness, self-control, empathy, social skills)", 2),
                 ("Importance in the workplace with reasons (team work, communication and listening, handling conflict and stress, leadership, customer service, motivation, productive relationships)", 3)],
     model="""Emotional intelligence is the ability to recognise and manage one's own feelings and to understand and respond sensitively to the feelings of others. It includes self-awareness, self-control, motivation, empathy and social skills such as listening and cooperation.
It matters at work because most jobs are done with and for people. A worker with emotional intelligence listens well, communicates clearly and works smoothly in a team. He or she stays calm under pressure, handles disagreements without hurting others and accepts feedback. Leaders with emotional intelligence motivate staff and build trust, and staff serving the public treat clients with patience and respect. This creates a positive workplace, fewer conflicts and higher productivity - exactly the 'true, full circle' communication the writer says workers and employers will hunger for."""),
dict(key="T1", real=True, type=T, marks=25, topic="Translation: Dzongkha to English", issues=[DZ_ISSUE], stem="""Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

""" + TRANSLATION,
     key_points=[("Accuracy: the meaning of every sentence kept, with no additions or omissions (Ministry of Health plan to integrate and improve parenting and playful interaction with children in the health system)", 10),
                 ("Completeness: all details (project document handed over by Health Minister Dechen Wangmo on 10 September; implemented by the Khesar Gyalpo University of Medical Sciences and the Department of Public Health; agreements within a week; follows the 2017-18 ECCD pilot; three-year project, about Nu 63 million from the LEGO Foundation, Denmark; children under 3, parents, caregivers, elders; quarrelling and shouting can harm developing brains)", 6),
                 ("Clarity and natural English expression", 5),
                 ("Correct spelling, grammar and punctuation", 4)],
     model="""Ministry of Health to improve parenting and interaction with children
To improve interaction with children and playful parenting in the country, the Ministry of Health will implement a plan to integrate parenting support into the health system, strengthen it and provide parenting care. The project document, which was handed over by Health Minister Dechen Wangmo on 10 September, will be implemented by the Khesar Gyalpo University of Medical Sciences and the Ministry's Department of Public Health. Within a week, agreements on the playful parenting plan will be signed with the relevant government agencies.
The project was developed after the success of an early childhood care and development pilot project in 2017-18. The LEGO Foundation, the well-known toy maker in Denmark, has supported the three-year project with funding of about Nu 63 million. According to the department's programme analyst, the project can help build relationships through care and play between parents and children under the age of three, between caregivers and children, and between children and the elders in their families. He said, for example, that quarrelling among adults and shouting at children when they cry is not good: because children's brains are still developing, there is a high risk of harm to their brain cells."""),
ca("V1", "Current affairs: Bhutan institutions", "Which one of the following is a constitutional body in Bhutan?", ["The Royal Securities Committee", "The Royal Civil Service Commission", "The Royal Society for Protection of Nature", "The Royal Ngeykem Service Community"], "b",
   "The Royal Civil Service Commission is established by Article 26 of the Constitution; RSPN is a non-governmental organisation."),
ca("V2", "Current affairs: Bhutan history", "Gongsar Ugyen Wangchuck is usually addressed as 'Sir Ugyen Wangchuck' because he", ["was knighted", "founded the first school", "belonged to a royal lineage", "started the Wangchuck dynasty"], "a",
   "He was made a Knight Commander of the Order of the Indian Empire (KCIE) by the British in 1905, hence 'Sir'."),
ca("V3", "Current affairs: education", "Teaching through questioning and inquiry is popularly known as the _______ method.", ["Problematic", "Hippocratic", "Pedantic", "Socratic"], "d",
   "The Socratic method, named after the Greek philosopher Socrates, teaches by asking probing questions."),
ca("V4", "Current affairs: books and authors", "Long Walk to Freedom is the autobiography of", ["Martin Luther King", "Mahatma Gandhi", "Nelson Mandela", "Barack Obama"], "c",
   "Nelson Mandela's autobiography Long Walk to Freedom was published in 1994."),
ca("V6", "Current affairs: personalities", "Who, among the following personalities, has won both the Nobel Prize and an Oscar?", ["John Lennon", "Sir V.S. Naipaul", "William Golding", "George Bernard Shaw"], "d",
   "Shaw won the Nobel Prize in Literature (1925) and the Academy Award for the screenplay of Pygmalion (1939)."),
ca("V7", "Current affairs: Bhutan history", "Bhutan lost control of the Duars region in the south as a result of the", ["Treaty of Sinchula", "Treaty of Punakha", "Treaty of Cooch Bihar", "Anglo-Bhutan Treaty"], "a",
   "After the Duar War, the Treaty of Sinchula (1865) ceded the Bengal and Assam Duars to British India in return for an annual subsidy."),
# ---- new questions of the same kinds (see the docstring)
ca("V11", "Current affairs: science and space", "In August 2023, India's Chandrayaan-3 mission made India the first country to soft-land a spacecraft near the Moon's", ["equator", "north pole", "south pole", "far side"], "c",
   "Chandrayaan-3's lander Vikram touched down near the lunar south pole on 23 August 2023 (ISRO).", new=True),
ca("V12", "Current affairs: Bhutan", "BHUTAN-1, Bhutan's first satellite, released into orbit from the International Space Station in 2018, was", ["a weather satellite built by ISRO", "a small CubeSat built by Bhutanese engineers in Japan's BIRDS-2 project", "a communication satellite bought from China", "a satellite built entirely in Thimphu"], "b",
   "BHUTAN-1 was a 1U CubeSat built by Bhutanese engineers at Kyushu Institute of Technology under the BIRDS-2 project and deployed from the ISS in August 2018.", new=True),
ca("V13", "Current affairs: world", "The United Kingdom formally left the European Union ('Brexit') on", ["23 June 2016", "29 March 2019", "31 January 2020", "1 January 2021"], "c",
   "The UK voted to leave on 23 June 2016 and left the EU on 31 January 2020; the transition period ended on 31 December 2020.", new=True),
ca("V14", "Current affairs: Bhutan", "Who became the first woman cabinet minister of Bhutan in 2013?", ["Dechen Wangmo", "Dorji Choden", "Tashi Doma", "Karma Donnen Wangdi"], "b",
   "Dorji Choden, Bhutan's first woman engineer, became Minister for Works and Human Settlement in 2013.", new=True),
]
