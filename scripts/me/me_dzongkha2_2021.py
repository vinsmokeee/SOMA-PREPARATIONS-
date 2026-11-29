"""ME Dzongkha category Paper II (English Language and Current Affairs), BCSE 2021 - real paper (PDF sent by the founder,
29 Nov 2026). Same marks as the latest (2025) paper, so it is ADDED to the paper's pattern: Section I essay (25),
Section II letter (20), Section III comprehension (Question A 5 x 1 multiple choice written as letters, B/C/D 5 each = 20),
Section IV translation Dzongkha -> English (25), Section V current affairs 10 MCQ x 1.
Section I offered 3 essays and Section II 3 letters (any one each) - all are loaded; marks match the latest paper.
Current affairs Q6 (dzongkhag bordering the most dzongkhags) left out - the answer could not be confirmed; one new MCQ
(V11) replaces it. The translation passage's font dropped a few stacked letters (སློབ་གྲྭ, ལུས་སྦྱོང, སྡོད, སྤྱོད, ལྟ་རྟོག,
སྤྲོད); repaired by hand and 'རོ་སོག' kept (dz_fix would wrongly change it) - a Dzongkha reader must compare with the PDF.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_dzongkha2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
E, L, C, T, M = "essay", "long_answer", "passage", "translation", "mcq"

BATCH = "ME Paper II (Dzongkha category): BCSE 2021, batch 1"
GROUP_TAG = "2021b1"
PAPER = "me-dzongkha-2"
SUBJECT = "english-language-current-affairs"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}
DZ_ISSUE = "Dzongkha text: please have a fluent Dzongkha reader check it before publishing."
GRP = "me-dzongkha-2-2021b1-s3-cp"

TRANSLATION = """འགན་འཁྲི་བཀལ་དགོཔ།

༉ གཞུང་གི་ལྷན་ཁག་དང་ ལས་ཁུངས་ ལས་སྡེ་ཚུ་གིས་ ལས་སྣ་ག་ཅི་ར་འབད་རུང་ ལོ་ལྔའི་འཆར་གཞི་དང་འཁྲིལ་ འབདཝ་ཨིན་རུང་ དམིགས་གཏད་འགྲུབ་མ་ཚུགས་མི་ཚུ་ལུ་ འགན་འཁྲི་བཀལ་ནི་ཡོདཔ་ཨིན་ན? དེ་བཟུམ་སྦེ་ ཁག་འབགཔ་ཚུ་གིས་ གཞུང་གི་བཟོ་སྐྲུན་གྱི་ལཱ་ དཔེར་ན། གཙུག་སྡེའི་ཡིག་ཚང་དང་། སློབ་གྲྭ། སྨན་ཁང་། ཟམ། ལམ་སེལ་ལ་སོགས་པའི་ལཱ་ཚུ་ དུས་ཚོད་ཁར་མཇུག་བསྡུ་མ་ཚུགས་པའི་ གནད་དོན་ཡང་ ལེ་ཤ་འཐོནམ་ཨིན་མས།

དེ་ལས་ ཁྲོམ་སྡེའི་ལམ་དང་ གཞུང་ལམ་ཚུ་ རྩི་ནག་བཏང་སྟེ་ ལོ་མ་ལངམ་ལས་ར་ ཧ་ཀ་ཧོ་ཀ་ཐོན་མི་ལུ་ འབྲེལ་ཡོད་ཁྲོམ་སྡེ་དང་ལམ་སེལ་ལས་ཁུངས་ཀྱི་ འགོ་འཛིན་དང་ ལྟ་བཀོདཔ་ཚུ་ལུ་ འགན་འཁྲི་བཀལ་ནི་ཕར་བཞག་ འཁོར་ལམ་ཚུ་གི་ གནས་སྟངས་ག་དེ་སྦེ་ སྐྱོ་དྲགས་ཡར་སོཔ་ཨིན་ན་ རྩིས་བདག་ཅིག་ཡང་ གཏང་ནི་མེད་པའི་ ལོ་རྒྱུས་འདུག། རྒྱལ་ས་ལྟེ་བ་ ཐིམ་ཕུག་བཟུམ་ཅིག་ལུ་ ཆ་བཞག་པ་ཅིན་ ནང་འཁོད་ཁྲོམ་ལམ་ཚུ་ ད་རིས་བཟུམ་ཅིག་ཁར་ རྩི་ནག་བཏང་སྟེ་ ནངས་པ་དེ་ཅིག་ཁར་ བཙོག་དུང་དང་ རྒྱང་མཐོང་གི་ཐགཔ། དེ་ལས་གློག་ཐག་ཚུ་ ས་འོག་ལུ་ བཙུགས་ནིའི་དོན་ལས་ ས་རྐོ་རོ་སོག་འབད་དེ་ འཁོར་ལམ་མེདཔ་བཏང་ཡོད་མི་ཚུ་ལུ་ འགན་འཁྲི་བཀལ་བའི་ ལོ་རྒྱུས་ག་ནི་ཡང་མི་གོ་བས། ད་རུང་ རྒྱལ་ས་ལྟེ་བ་ལུ་ མི་མང་གི་ ས་ཁོངས་ཚད་གཅིག་ལས་བརྒལ་ མེད་མི་ཚུ་ནང་ ལུས་སྦྱོང་འབད་ནིའི་ མཐུན་རྐྱེན་ཚུ་ གཞི་བཙུགས་འབད་བའི་ཤུལ་ལས་ བདག་མེད་སྦེ་ བཞག་མི་ལུ་བརྟེན་ ལེ་ཤ་ཅིག་ར་ མེདཔ་ཐལ་ཏེ་ཡོདཔ་ད་ གཞན་འབད་བ་ཅིན་ཁྲོམ་སྡེ་གིས་ བདག་འཛིན་འཐབ་སྟེ་ མི་མང་ལུ་ ཉེན་སྲུང་དང་ལྡནམ་སྦེ་ སྡོད་བཅུག་དགོཔ་ཨིན། མི་མང་གིས་འབད་རུང་ མཐུན་རྐྱེན་ཚུ་ རང་གི་རྒྱུ་དངོས་བཟུམ་སྦེ་ བདག་འཛིན་མ་འཐབ་པར་ ག་ཐོབ་གུ་ཐོབ་སྦེ་སྤྱོད་དེ་ མེདཔ་བཏང་མི་ལུ་ལྟཝ་ད་ འགན་ཁུར་འདྲ་མཉམ་མ་འབག་པའི་ སྐྱོན་ཨིན་མས།

ཐིམ་ཕུག་ལུང་གཤོང་ནང་ མི་མང་གི་ས་གོ་དང་ གཞི་རྟེན་མཐུན་རྐྱེན་ཚུ་ འཛིན་སྐྱོང་འཐབ་ནིའི་ འགན་ཁུར་དེ་ ཁྲོམ་སྡེ་ལུ་ ཕོགཔ་ཨིན་རུང་ མཐུན་རྐྱེན་ཆ་མཉམ་ར་ ཁྲོམ་སྡེ་རྐྱངམ་གཅིག་གིས་ ལྟ་རྟོག་འབད་མི་ཚུགས་ནི་ཨིནམ་ལས་ མི་མང་ལས་ མཉམ་འབྲེལ་དགོ་མི་དེ་ཡང་ གཞི་རྟེན་མཐུན་རྐྱེན་ཚུ་ མི་མང་གི་ རྒྱུ་དངོས་ཨིནམ་ལས་ མི་མང་གིས་ར་ བདག་འཛིན་འཐབ་དགོ། ས་གོ་དང་འཁྲིལ་ མི་སྡེ་ལུ་ཡང་ མཐུན་རྐྱེན་ཚུ་ བདག་འཛིན་འཐབ་ནིའི་ འགན་ཁུར་སྤྲོད་དགོཔ་བཞིན་དུ་ གལ་སྲིད་ མཐུན་རྐྱེན་མེདཔ་བཏང་པའི་ གནད་དོན་རེ་ཐོན་པ་ཅིན་ དེ་དང་བསྟུན་པའི་ འགན་འཁྲི་བཀལ་དགོ།"""

PASSAGE = """Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Babu Chhiri

Obituary from The Times, London

Among the tough and tireless Sherpa people who serve the international expeditions to the world's highest mountains, Babu Chhiri Sherpa was a national hero and icon. Everest became his specialty and he reached the 29,028 foot summit 10 times, holding the record for the fastest ascent and becoming the first man to survive a night "camping" on the summit.

He died on the mountain he had helped so many clients climb in what first reports suggest was an elementary accident. While taking photographs alone above the notorious Khumbu ice-fall, he fell more than 100 feet into a crevasse. Climbers on the Kathmandu Metropolitan Everest expedition, which he was leading, retrieved his body.

Babu Chhiri did much to improve the status of the Sherpas who cheerfully carry loads for traditionally small reward, supporting the attempts on the giant peaks that are natural backdrop to their villages. There is a stark distinction between the locals simply doing a tough job for which they are naturally equipped and mountaineers whose motive for risking their lives on Everest and its lofty neighbours are more elusive.

Mountaineers pay handsomely for the privilege of facing the physical and objective dangers the Himalayas present. George Mallory famously attempted Everest "because it is there," and while western mountaineers today reach for some intellectual justification for exploring this tilted wilderness, the Sherpas have more pragmatic reasons. Babu Chhiri climbed to provide for his six daughters, to give them a better life than, as he put it, than "having to carry someone else's gear up Everest.

He concentrated on Everest because the biggest reputations are forged on the biggest mountains. But he was not the epitome of a mountain athlete, being short and even plumply built. His father, Lhakpa Sherpa, was one of the porters hired by the British expedition led by Colonel John Hunt which first conquered the Everest in 1953; in the early 1980s. Babu Chhiri was set to follow his career as a load-carrier in the trekking business. But it was not until 1989, when a Soviet expedition engaged him on an expedition to traverse Kanchenjunga, that he first showed exceptional talent as a high-altitude mountaineer. The climbers spent 100 days on the mountain, which allowed him a crash course in climbing techniques and revealed his remarkable tolerance for surviving at altitudes mountaineers regard as a "death zone." Ten climbers completed the traverse and two of them, accompanied by Babu Chhiri, reached the 28,208 foot summit of Kanchenjunga. Unlike Soviet climbers, he got there without the added boost from bottled oxygen that only a few years earlier many had regarded as essential for survival in thin air above 26,000 feet. Throughout his mountaineering career he never resorted to what the Sherpas once called "English air."

Babu Chhiri beat the speed record up and down the mountain. Starting from base camp, a acclimatized mountaineer may expect to take four days to reach the top. The previous fastest time to the top and back, set by Kaji Sherpa in 1998, was 20 hours. Babu Chhiri jogged into the base camp from the summit in less than 17 hours. In Kathmandu he was given a hero's welcome.

Sherpas in general have the lungs, stamina and a natural in-built resistance to the effects of thin air; to these qualities Babu Chhiri added a shrewd professionalism. He was an executive director and major shareholder in Nomad Expeditions and was devoted to winning for the local community more of the hard currency earned by the trekking and mountaineering industry in Nepal. His ambition had been to make two ascents of Everest in 2001, which would have established him as having climbed the mountain more times than any other person. Sadly instead, he has joined the 167 climbers and Sherpas who have died on Everest.

(Taken from Passages: Literature and Language)"""


E_INSTR = """Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)"""
L_INSTR = "Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content."


def ca(key, topic, stem, opts, ans, exp, new=False):
    return dict(key=key, real=not new, new=new, type=M, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp)


def essay(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=E, marks=25, topic=topic, stem=E_INSTR + "\n\n" + stem + " (25 marks)", key_points=kp, model=model)


def letter(key, stem, kp, model):
    return dict(key=key, real=True, type=L, marks=20, topic="Letter writing: formal letters", stem=L_INSTR + "\n\n" + stem + " (20 marks)", key_points=kp, model=model)


LKP = lambda content: [("Correct formal letter format: sender's address and date, recipient's designation and address, subject line, salutation, closing and signature", 5),
                       (content, 11), ("Polite, firm tone; correct language; at least 150 words", 4)]

Q = [
essay("E1", "Essay: graduate unemployment", """Many job vacancies are announced every day or week in the national newspapers and social media, but the number of unemployed university graduates is not decreasing. This shows that the educational institutes have failed to equip the graduates adequately. Argue for or against the above given context.""",
      [("Clear stand (for or against) stated", 3),
       ("Arguments for: skills mismatch, theory-heavy courses, weak practical/ soft skills, few internships, outdated curricula, poor career guidance", 8),
       ("Arguments against/ other causes: graduates' preference for civil service and white-collar jobs, attitude to blue-collar work, vacancies needing technical skills or experience, small private sector, many vacancies for foreign workers", 8),
       ("Conclusion with suggestions; organisation and language", 6)],
      """Model outline (arguing that institutes are only PARTLY to blame):

Introduction: vacancies appear every week, yet thousands of Bhutanese graduates remain jobless. Is education the only culprit?

Where institutes have failed:
1. Courses are often theory-heavy, with little practical training, internships or industry links.
2. Graduates lack soft skills - communication, problem solving, teamwork, ICT.
3. Programmes are not matched with the labour market; many graduate in the same fields.
4. Weak career guidance leaves students unaware of real opportunities.

Other causes:
1. Many graduates wait for civil service or office jobs and avoid private-sector, technical or farm work.
2. Many advertised vacancies need technical skills or experience (electricians, plumbers, mechanics, accountants with experience), which general graduates do not have.
3. The private sector is small and pays less, and job security is low.
4. Some vacancies are filled by foreign workers because employers prefer cheaper labour.

Conclusion: the statement is true only in part. Institutes must update curricula, expand internships and teach employable skills; graduates must change their attitude towards work; and the government and private sector must create decent jobs. Unemployment is a shared problem with shared solutions."""),
essay("E2", "Essay: food self-sufficiency", """Food self-sufficiency is being able to meet consumption needs (particularly for staple food crops) from own production rather than by buying or importing. Discuss how Bhutan can achieve food self-sufficiency.""",
      [("Present situation and challenges: dependence on rice and vegetable imports, small/ fragmented land, steep terrain, labour shortage and rural-urban migration, fallow land, wildlife damage, irrigation, climate change", 8),
       ("Measures: irrigation and farm roads, mechanisation, improved seeds and technology, commercial and cooperative farming, youth in agriculture, wildlife protection (electric fencing), markets, storage and processing, credit and insurance, land use policy, organic/ climate-smart farming", 10),
       ("Analysis and Bhutanese examples; conclusion", 3),
       ("Organisation and language accuracy within 300-350 words", 4)],
      """Model outline:

Introduction: Bhutan imports much of its rice, vegetables and meat, mainly from India. The pandemic and border closures showed how risky this dependence is.

Challenges: steep terrain and small, scattered plots; shortage of farm labour as young people migrate to towns; fallow land (gungtong); damage by wild animals; poor irrigation and farm roads; climate change; low prices and weak markets.

How to achieve self-sufficiency:
1. Irrigation and water harvesting so that farmers are not dependent on rain.
2. Farm mechanisation (power tillers, harvesters) suited to hills, and farm machinery hiring centres.
3. Improved, climate-resilient seeds, soil management and technical support from extension workers.
4. Commercial and cooperative farming on consolidated land; youth-in-agriculture schemes and land leasing of fallow land.
5. Protection from wildlife through electric fencing and crop insurance.
6. Assured markets, buy-back schemes, cold storage and processing to reduce waste.
7. Easy credit (for example through BDBL and CSI banks) and support for young agri-entrepreneurs.
8. Consumer awareness to buy local and diversify diets with maize, buckwheat and potatoes.

Conclusion: complete self-sufficiency may be difficult, but Bhutan can greatly raise self-reliance in staples and vegetables through investment, technology and by making farming attractive to youth, strengthening food security and the economy."""),
essay("E3", "Essay: robots and AI at work", """The use of robots and artificial intelligence in workplaces should not be encouraged as it increases the rate of unemployment. Argue for or against the statement.""",
      [("Clear stand stated", 3),
       ("Arguments supporting the stand chosen (e.g. against: AI raises productivity, creates new jobs, does dangerous/ repetitive work, improves services in health, education; history of technology; or for: job losses in routine work, inequality)", 9),
       ("Recognition of the other side with examples (including Bhutan)", 5),
       ("Conclusion/ suggestions (reskilling, policy); organisation and language", 8)],
      """Model outline (arguing AGAINST the statement):

Introduction: robots and artificial intelligence are changing workplaces worldwide. Some fear mass unemployment, but discouraging them would be a mistake.

Arguments:
1. Technology creates new jobs as it replaces old ones - programmers, technicians, data analysts, maintenance workers. The computer and the internet eliminated some jobs but created many more.
2. Robots can take over dangerous, dirty and repetitive work (mining, factory assembly, handling chemicals), protecting human health.
3. AI improves productivity and quality: faster diagnosis in hospitals, personalised learning, better weather forecasting and disaster warning.
4. For a small country like Bhutan with labour shortages, automation in construction, agriculture and services can reduce dependence on foreign workers.
5. Countries that refuse technology fall behind in competitiveness.

The other side: some routine jobs will disappear, and workers without skills may suffer, increasing inequality.

Way forward: prepare people rather than stop technology - reskilling and lifelong learning, ICT and AI skills in schools and TVET, social protection during transition, and rules for ethical use of AI.

Conclusion: robots and AI should be encouraged wisely; the real danger is not technology but failing to prepare our workforce for it."""),
letter("L1", """You are an employee of a private company in Bumthang who is being frequently harassed by your immediate supervisor. Write a letter to the Director of the company about this issue. Your letter should explain the nature of harassment, how this has affected you and what do you expect the Director to do about this.""",
       LKP("Content: nature of the harassment with specific incidents and dates (e.g. verbal abuse, humiliation, unfair assignments, inappropriate remarks), effects on health, morale and work, what is expected (inquiry, confidentiality, protection from retaliation, action under company rules and the Labour and Employment Act)"),
       """(Name)
(Designation), (Company name)
Chamkhar, Bumthang
(Date)

The Director
(Company name)
Bumthang

Subject: Complaint of harassment by my immediate supervisor

Respected Sir/Madam,

I am writing to bring to your notice the harassment I have been facing from my immediate supervisor, Mr/Ms ......, over the past four months.

He/She often shouts at me and uses insulting language in front of colleagues, criticises my work unfairly, assigns me work outside my duties late in the evening, and has threatened to give me a poor performance rating if I complain. On (date), I was humiliated during a staff meeting for a mistake that was not mine.

This has affected me badly. I feel anxious and stressed, I have difficulty sleeping, and my confidence and performance at work have suffered. I have even considered resigning, though I enjoy my job.

I humbly request you to:
1. Conduct a fair and confidential inquiry into the matter.
2. Ensure that I am protected from any retaliation.
3. Take appropriate action under the company's service rules and the Labour and Employment Act.
4. If possible, arrange for me to report to another supervisor until the matter is resolved.

I am ready to provide further details and names of witnesses.

Thank you for your understanding.

Yours faithfully,
(Signature)
(Name)"""),
letter("L2", """You live in a crowded part of Gelephu Thromde, and every night your neighbour's teen-aged son plays his guitar loudly. This has not stopped despite several requests and complaints to his parents. Write a letter to the Superintendent of Police, Gelephu, explaining the situation and how it has been affecting your life, and what action against the neighbour you expect the police to take.""",
       LKP("Content: the situation (loud guitar every night, times, requests to parents unheeded), effects (sleep, children's studies, health, elderly), reasonable action expected (police visit and warning, counselling, set quiet hours, action under noise rules if it continues)"),
       """(Name)
House no. ......, (Area), Gelephu Thromde
Sarpang
(Date)

The Superintendent of Police
Royal Bhutan Police
Gelephu

Subject: Complaint about late-night noise from my neighbour

Respected Sir/Madam,

I wish to report a problem of continuous late-night noise in our neighbourhood in Gelephu Thromde. The teenage son of my neighbour, Mr ......, plays his guitar loudly every night from about 10 p.m. until after midnight, sometimes with amplifiers and friends.

I have requested the family politely several times and complained to his parents, but the noise has not stopped. Because our houses are very close, my family cannot sleep. My two children cannot concentrate on their studies before their examinations, and my elderly mother, who is unwell, is disturbed every night. I go to work tired, and my health has been affected.

I do not wish to harm the boy, who is young and talented. I would therefore request you to:
1. Visit the family and advise them about the disturbance caused to neighbours.
2. Fix reasonable hours for playing music.
3. Take appropriate action under the relevant rules on public nuisance if the noise continues.

I would be grateful for your kind help in restoring peace in our neighbourhood.

Yours faithfully,
(Signature)
(Name)
Contact: ......"""),
letter("L3", """You were recently driving along the town when, suddenly, your car went into a deep pothole in the middle of the road causing a major damage to the car.
Write a litter to the Director, Road Safety and Transport Authority (RSTA), explaining the situation. Your letter should state who you think should bear the cost of repairing the car and what you expect the RSTA to do.""",
       LKP("Content: the incident (date, time, place, pothole, no warning sign), damage and repair estimate, who should bear the cost with reasons (road owner - thromde/ Department of Roads - negligence in maintenance), what RSTA should do (coordinate with road authorities, inspect and repair roads, warning signs, guide on compensation)"),
       """(Name)
(Address), Thimphu
(Date)

The Director
Road Safety and Transport Authority
Thimphu

Subject: Damage to my car caused by a pothole on the town road

Respected Sir/Madam,

I am writing to report an incident on (date) at about 7 p.m. While I was driving slowly along (name of road) in the town, my car (registration no. BP-1-A....) suddenly went into a deep pothole in the middle of the road. There was no warning sign or barrier, and the pothole was filled with water, so it could not be seen.

The front wheel, suspension and bumper of my car were badly damaged. The workshop has estimated the repair cost at Nu ......, and I have attached photographs and the estimate.

I believe the authority responsible for maintaining the road - the thromde or the Department of Roads - should bear the cost of repair, since the accident was caused by poor maintenance and the absence of any warning, not by my negligence.

I request the RSTA to:
1. Forward my complaint to the responsible road authority and help me receive compensation.
2. Ensure that dangerous potholes are repaired quickly and marked with warning signs.
3. Carry out regular road safety inspections so that other road users are not harmed.

Thank you for your kind attention.

Yours faithfully,
(Signature)
(Name)
Contact: ......"""),
dict(key="S3A", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=1, stem=PASSAGE + """

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).

1. The purpose of the above article is to
a) celebrate the life of Babu Chhiri.  b) announce the death of Babu Chhiri.  c) advertise the achievements of Babu Chhiri.  d) inform people about the qualities of the Sherpas.

2. "The English air" mentioned in the essay refers to
a) the air of England.  b) the air that is manufactured in England.  c) the air "bottled up" in England.  d) the air available in bottles.

3. Climbers on the Kathmandu Metropolitan Everest expedition, which he was leading, retrieved his body. The word 'retrieved' can be best replaced by
a) identified.  b) discovered.  c) recovered.  d) recognised.

4. The article implies that Babu Chhiri was not naturally equipped to be a mountain climber because he
a) did not have an education English to guide the climbers.  b) lacked communication skills.  c) climbed faster than the others.  d) was short and fat.

5. The last paragraph mentions about 'hard currency' which is most likely about money that
a) has long durability.  b) most developed nations use.  c) can be easily converted to other currencies.  d) can be easily exchanged for gold.""",
     key_points=[("1 (a)", 1), ("2 (d)", 1), ("3 (c)", 1), ("4 (d)", 1), ("5 (c)", 1)],
     model="""1 (a)  2 (d)  3 (c)  4 (d)  5 (c)

1: an obituary reviews and honours a person's life and achievements (the death is the occasion, not the purpose).
2: "English air" is bottled oxygen, which Babu Chhiri never used.
3: 'retrieved' means brought back - recovered.
4: "he was not the epitome of a mountain athlete, being short and even plumply built".
5: hard currency is money (such as US dollars) that is widely accepted and easily converted."""),
dict(key="S3B", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=2, stem="""Question B (5 marks)
Which event in Babu Chhiri's career, do you think, helped change his life? Explain.""",
     key_points=[("Event identified: the 1989 Soviet expedition to traverse Kanchenjunga (or another well-argued event such as the Everest speed record)", 2),
                 ("Explanation: 100 days on the mountain - crash course in climbing techniques, showed his tolerance for the 'death zone', reached the summit without bottled oxygen; turned him from load-carrier to high-altitude mountaineer and led to his Everest records", 3)],
     model="""The event that changed his life was the 1989 Soviet expedition to traverse Kanchenjunga. Until then Babu Chhiri was only a load-carrier in the trekking business, following his father. The expedition spent 100 days on the mountain, which gave him "a crash course in climbing techniques" and revealed his remarkable tolerance for surviving in the "death zone". He reached the 28,208-foot summit without bottled oxygen, unlike the Soviet climbers. This showed his exceptional talent and turned him into a high-altitude mountaineer. It led to his ten ascents of Everest, the speed record of under 17 hours, a hero's welcome in Kathmandu and his role as a director of Nomad Expeditions."""),
dict(key="S3C", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=3, stem="""Question C (5 marks)
What is the difference between why the Sherpas climb the mountains and why the other people do? Give one example in the Bhutanese context.""",
     key_points=[("Difference: Sherpas climb for practical reasons - livelihood, income for their families (Babu Chhiri for his six daughters); western mountaineers climb for adventure, fame, challenge, personal/ intellectual reasons ('because it is there') and pay to do so", 3),
                 ("A relevant Bhutanese example (e.g. yak herders, porters and guides on the Snowman Trek or Jomolhari trek who work for income vs. tourists who trek for adventure; Bhutan's ban on climbing peaks above 6,000 m for religious reasons)", 2)],
     model="""The passage contrasts their motives. Sherpas climb for practical reasons: it is a tough job that earns a living for their families. Babu Chhiri climbed "to provide for his six daughters" and give them a better life. Western mountaineers, by contrast, pay handsomely to face the dangers; their motives are "more elusive" - adventure, fame, personal challenge or, as George Mallory said, "because it is there".
Bhutanese example: on the Jomolhari or Snowman treks, local horsemen, cooks and guides from Laya and Lingzhi walk the high passes to earn income for their families, while tourists pay to trek for adventure and the beauty of the mountains. (Bhutan also bans climbing peaks above 6,000 m out of respect for the mountain deities.)"""),
dict(key="S3D", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=4, stem="""Question D (5 marks)
It was luck and coincidence that Babu Chhiri achieved what he did. Argue for or against the statement with reference to the article.""",
     key_points=[("Clear stand (against is better supported; for is acceptable if argued)", 1),
                 ("Evidence from the article: natural lungs and stamina, hard work, 100 days of training on Kanchenjunga, climbing without oxygen, ten Everest ascents, speed record, shrewd professionalism and business role; luck elements (being hired in 1989, father's background)", 4)],
     model="""I disagree that his success was mainly luck and coincidence. It is true that a chance came his way when a Soviet expedition hired him in 1989, and he was born into a Sherpa family whose father had worked on the 1953 expedition. But he made the most of these chances through his own qualities. He had the natural lungs and stamina of the Sherpas and an exceptional tolerance for high altitude; he learned climbing techniques during 100 hard days on Kanchenjunga; he climbed without bottled oxygen throughout his career; he reached the summit of Everest ten times and set the speed record of under 17 hours; and he showed "shrewd professionalism" as a director and shareholder of Nomad Expeditions. Such repeated success shows talent, determination and hard work, not luck."""),
dict(key="T1", real=True, type=T, marks=25, topic="Translation: Dzongkha to English", issues=[DZ_ISSUE, "Font repaired by hand (see the module notes): compare the passage with the RCSC PDF."], stem="""Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

""" + TRANSLATION,
     key_points=[("Accuracy: the meaning of every sentence kept, with no additions or omissions (accountability of agencies and contractors; roads damaged soon after blacktopping; digging for sewer, cable and power lines; neglected public outdoor gym facilities; public misuse; shared responsibility of thromde and community)", 10),
                 ("Completeness: all paragraphs and examples translated (offices, schools, hospitals, bridges, roads; Thimphu)", 6),
                 ("Clarity and natural English expression", 5),
                 ("Correct spelling, grammar and punctuation", 4)],
     model="""Accountability must be fixed

Government ministries, departments and agencies carry out all their activities in line with the Five-Year Plan, but is anyone held accountable when targets are not achieved? Similarly, there are many cases where contractors fail to complete government construction works - such as dzongkhag offices, schools, hospitals, bridges and roads - on time.

Moreover, when thromde roads and national highways develop potholes within a year of being blacktopped, far from holding the officials and supervisors of the thromde and the road departments concerned accountable, no one even takes stock of how badly the roads have deteriorated. In the capital, Thimphu, for example, town roads are blacktopped one day, and the next day they are dug up and ruined to lay sewer pipes, television cables and electric lines underground, yet one never hears of anyone being held responsible for destroying the roads.

Further, in the capital, outdoor gym facilities set up in public spaces at great expense have been left without anyone to look after them, and many have been damaged. Otherwise, the thromde should take care of them so that people can use them safely. The public, too, instead of looking after these facilities as their own property, use them carelessly and damage them, which shows a failure to share responsibility equally.

Although the responsibility for managing public spaces and infrastructure in the Thimphu valley falls on the thromde, the thromde alone cannot look after all the facilities; cooperation from the public is needed, because infrastructure is public property and the public must also take care of it. Communities should be given the responsibility to look after facilities in their localities, and if facilities are damaged, those responsible should be held accountable accordingly."""),
ca("V1", "Current affairs: quotations", "The famous words, \"Ask not what your country can do for you - ask what you can do for your country,\" is attributed to", ["Franklin D. Roosevelt", "George Washington", "Abraham Lincoln", "John F. Kennedy"], "d", "From John F. Kennedy's inaugural address, 20 January 1961."),
ca("V2", "Current affairs: Constitution of Bhutan", "The written Constitution of the Kingdom of Bhutan begins with", ["a Preamble.", "a Foreword.", "an Acknowledgment.", "an Introduction by the Chief Justice."], "a", "The Constitution opens with a Preamble ('We, the people of Bhutan...')."),
ca("V3", "Current affairs: development partners", "Helvetas, a long-time development partner of Bhutan, is primarily an independent organization of", ["Holland", "Switzerland", "Finland", "Poland."], "b", "Helvetas is a Swiss development organisation working in Bhutan since 1975."),
ca("V4", "Current affairs: world", "The OECD stands for:", ["Organisation for Environment Cooperation and Development", "Organisation for Ecological Cooperation and Development", "Organisation for Economic Cooperation and Development", "Organisation for Educational Cooperation and Development"], "c", "OECD is the Organisation for Economic Co-operation and Development."),
ca("V5", "Current affairs: history", "The iconic speech, \"I have a Dream...\" was delivered by", ["Martin Luther King Jr.", "Mahatma Gandhi", "Nelson Mandela", "Barrack Obama"], "a", "Martin Luther King Jr. delivered it in Washington, D.C. on 28 August 1963."),
ca("V7", "Current affairs: awards", "Who, among the following personalities has been awarded the Noble Prize for Literature for 2021?", ["Sir V.S.Naipaul", "Sully Prudhomme", "Abdulrazak Gurnah", "Maria Ressa"], "c", "Abdulrazak Gurnah won the 2021 Nobel Prize in Literature (Maria Ressa shared the Peace Prize)."),
ca("V8", "Current affairs: Bhutan governance", "Every developmental plans should pass through _______________ before implementation.", ["National Environment Commission.", "National Development Commission", "Gross National Happiness Commission", "Royal Civil Service Commission"], "c", "In 2021 the Gross National Happiness Commission screened and approved development plans and policies."),
ca("V9", "Current affairs: world", "The South Asian Association for Regional Cooperation (SAARC) Secretariat is located at:", ["Kathmandu.", "Islamabad.", "Delhi.", "Dhaka."], "a", "The SAARC Secretariat is in Kathmandu, Nepal."),
ca("V10", "Current affairs: Bhutan economy", "The Commercial arm of the Royal Government of Bhutan is:", ["Druk Green Power Corporation", "Druk Holding and Investments.", "Druk Commerce and Industry.", "Druk Trading and Commerce."], "b", "Druk Holding and Investments (DHI), founded in 2007, is the commercial arm of the government."),
# ---- new question of the same kind, replacing Q6 (written by Claude; check before publishing)
ca("V11", "Current affairs: Bhutan geography", "Which dzongkhag is the northernmost and least populated in Bhutan?", ["Gasa", "Haa", "Lhuentse", "Bumthang"], "a", "Gasa, home to Laya and Lunana, is the northernmost and least populated dzongkhag.", new=True),
]
