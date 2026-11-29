"""ME General Paper II (English Language and General Knowledge), BCSE 2019 - real questions (PDF sent by the founder,
29 Nov 2026; exam held 12 October 2019). Same layout as the latest (2025) paper: Section A case study 4 x 10, Section B any
2 of 4 x 10, Section C any 2 of 4 x 10, Section D 20 MCQ x 1 - so no marks were changed. Joins the 2025 bank (pattern from
me_general2_2025.py). No question repeats one already in the bank (stems checked against the live database).
Section D left out (answer not certain or dated): Q3 (award conferred on His Holiness the Je Khenpo at the 111th National
Day), Q5 (Fortune India ranking), Q7 (year the National Assembly was dissolved and years of monarchy - sources differ),
Q9 (number of women MPs 'in the current government' - changes and is unclear), Q13 (number of islands of Singapore -
sources give 63 or 64), Q17 (list of MoUs of the 2019 Modi visit - Claude cannot confirm option d). Six new MCQs of the
same kinds (N1-N6) replace them.
Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, SUBJ, MCQ = "analytical", "long_answer", "descriptive", "mcq"

BATCH = "ME Paper II (General): BCSE 2019, batch 2"
GROUP_TAG = "2019b2"
PAPER = "me-general-2"
SUBJECT = "english-general-knowledge"
MIN_WORDS = 150
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2019 Main Examination, General category, Paper II", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
G = "me-general-2-2019b2-a"

PASSAGE = """Read the article below and answer ALL FOUR questions that follow.

Amazon deforestation is driven by criminal networks, report finds.

Dom Phillips in Rio de Janeiro, Tue 17 Sep 2019 (The Guardian, International Edition)

Criminals threaten and attack government officials, forest defenders and indigenous people, Human Rights Watch finds.

Deforestation in the Brazilian Amazon is a lucrative business largely driven by criminal networks that threaten and attack government officials, forest defenders and indigenous people who try to stop them, according to a new report by Human Rights Watch.

Rainforest Mafias concludes that Brazil's failure to police these gangs threatens its abilities to meet its commitments under the Paris climate deal - such as eliminating illegal deforestation by 2030. It was published a week before the UN Climate Action Summit.

Ricardo Salles, Brazil's environment minister in the government of far-right president Jair Bolsonaro, has argued that poverty drives degradation, and that development of the Amazon will help stop deforestation.

But the report's author, Cesar Muñoz Acebes, argues that Amazon needs to be better policed.

"As long as you have this level of violence, lawlessness and impunity for the crimes committed by these criminal groups it will be impossible for Brazil to rein in deforestation," he said. "These criminal networks will attack anyone who stands in their way."

The report documents 28 killings in which it found evidence that "those responsible were engaged in illegal deforestation and saw their victims as obstacles".

Victims included indigenous people, forest residents and environmental agents, and only two cases went to trial. It cites "serious flaws" in investigations of six killings. More than 300 killings were counted by the Pastoral Land Commission, a not-for-profit group connected to the Catholic Church, over the last decade in the Amazon, of which just 14 went to trial.

Officials and environmentalists told the Guardian that the report echoed their experiences working in the Amazon.

"There is a lack of people, a lack of resources, a lack of logistics and a lack of will," said Antonio de Oliveira, a retired federal police officer previously seconded to indigenous agency Funai. He worked with the Guardians, a brigade of Guajajara indigenous people who forcibly expelled loggers from their heavily depleted Araribóia reserve in Maranhão state on the east of the Amazon.

Oliveira received several death threats and came under fire from loggers during one operation, when an environment agency official sitting next to him was hit in the arm. Nobody was jailed.

He agreed with the report's assertion that illegal loggers have become more brazen since Bolsonaro launched a strong series of attacks on environmental agencies for levying fines and destroying loggers' equipment, and promised to develop protected environment areas.

"The situation has got worse," he said. "There is a sort of encouragement to people to enter, to invade."

Paulo Bonavigo, president of Ecoporé, a not-for-profit group in Rondônia working on sustainable forest projects, said loggers operate freely in one protected area his group monitors. "There are lookouts, there is a radio network. These guys are organised," he said.

Speaking anonymously because environment agencies officials are banned from talking to the media, an employee from the Chico Mendes Institute who worked in Pará state said the men working on illegal deforestation and mining in the forest are badly paid, poorly educated and exploited by rich bosses. "Deforestation is not exactly slave work but it is not far off."

Bolsonaro has promised "zero tolerance" of environmental crime. But he and his ministers also called international concern over the Amazon an attack on Brazilian sovereignty, rubbished official government data as lies, and said they will counter deforestation by developing the Amazon.

Many involved in land grabbing, illegal mining and deforestation in protected areas voted for Bolsonaro - including a group of gold miners who recently blocked an Amazon highway recently and called on him for support after a recent crackdown by environmental agencies.

On Friday the foreign minister, Ernesto Araújo, and the US secretary of state, Mike Pompeo, agreed to promote private sector development in the Amazon and announced a $100m biodiversity conservation fund led by private sectors.

The same day, the finance minister, Paulo Guedes, told foreign reporters that "there is still a precarious scientific basis" to climate change science. "We will sustainably develop the Amazon," Guedes said."""


def cs(key, n, q, kp, model):
    return dict(key=key, real=True, type=CS, marks=10, topic="Case study and comprehension", group=G, pos=n,
                stem=PASSAGE + "\n\n" + q, key_points=kp, model=model)


def mcq(key, topic, stem, opts, ans, exp):
    return dict(key=key, real=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp)


def top(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=TOP, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)


def subj(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=SUBJ, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)


Q = [
cs("A1", 1, """Question 1
The lucrative business of deforestation in the Brazilian Amazon seems to have criminal shades to it. Contrast the criminal acts mentioned in the passage with the treatment of the environment in Bhutan. (10 marks)""",
   [("Criminal acts in the passage: organised illegal logging/ land grabbing/ illegal mining; threats, attacks and 28 documented killings of officials, forest defenders and indigenous people; lookouts and radio networks; exploitation of poor workers; impunity (few trials)", 4),
    ("Bhutan's treatment of the environment: Constitution Article 5 - at least 60% forest cover for all time (about 71% now); every citizen a trustee; protected areas and biological corridors (over half the country); Forest and Nature Conservation Act; carbon neutral/ negative; conservation is a GNH pillar", 4),
    ("Clear contrast (lawlessness and profit vs. rule of law, community and religious respect for nature) and a conclusion", 2)],
   """The passage describes deforestation in the Brazilian Amazon as a lucrative business run by criminal networks. These gangs carry out illegal logging, land grabbing and illegal mining in protected areas, and they threaten, attack and even kill those who try to stop them - government officials, forest defenders and indigenous people. Human Rights Watch documented 28 such killings, and more than 300 killings were counted over a decade, yet only a handful went to trial. The gangs are organised, with lookouts and radio networks, and they exploit poorly paid, poorly educated workers. Impunity and weak policing encourage them.

Bhutan presents a sharp contrast. Conservation is written into the Constitution: Article 5 requires that a minimum of 60 percent of the land remain under forest for all time, and today about 71 percent is forested. Every Bhutanese is a trustee of the country's natural resources. More than half of the country is protected as national parks, wildlife sanctuaries and biological corridors, and the Forest and Nature Conservation Act regulates timber use. Environmental conservation is one of the pillars of Gross National Happiness, and Bhutan is carbon negative. Forest crimes do occur (illegal felling, poaching), but they are small-scale and are prosecuted by the Department of Forests and the courts. Communities manage community forests, and Buddhist respect for all life reinforces protection.

In short, in the Amazon forests are treated as loot for criminals, while in Bhutan they are a national heritage protected by law, policy and culture."""),
cs("A2", 2, """Question 2
"There is a sort of encouragement to people to enter, to invade." What does this actually refer to? Support this reference with arguments given in the passage. (10 marks)""",
   [("Meaning: the government's attitude and words make illegal loggers, land grabbers and miners feel free to enter and invade protected forests and indigenous reserves", 3),
    ("Support: Bolsonaro attacked environmental agencies for fining loggers and destroying their equipment; promised to develop protected areas; loggers became more brazen ('the situation has got worse')", 4),
    ("Further support: government called international concern an attack on sovereignty, called official data lies, plans to 'develop' the Amazon; miners and land grabbers voted for him and asked for his support; loggers operate freely and organised; officials banned from speaking", 3)],
   """The statement, made by retired federal police officer Antonio de Oliveira, refers to the way the attitude and policies of President Bolsonaro's government indirectly encourage illegal loggers, land grabbers and miners to enter and invade the protected areas and indigenous reserves of the Amazon. It does not mean an open invitation; it means the signals from the top make criminals feel they can act without fear.

The passage gives several arguments to support this:
1. Bolsonaro launched a series of attacks on the environmental agencies for levying fines and destroying loggers' equipment - the very tools used to stop illegal logging. Loggers therefore became "more brazen".
2. He promised to develop the protected environment areas, suggesting they would be opened up.
3. He and his ministers called international concern over the Amazon an attack on Brazil's sovereignty, rubbished official deforestation data as lies, and the finance minister questioned the science of climate change.
4. Many land grabbers, illegal miners and loggers voted for Bolsonaro; gold miners blocked a highway and called on him for support after a crackdown.
5. Loggers now operate freely in protected areas with lookouts and radio networks, and environment officials are banned from speaking to the media.

Together these show that, despite the promise of "zero tolerance", the government's words and actions have weakened enforcement and encouraged invasion of the forest."""),
cs("A3", 3, """Question 3
The report cites "serious flaws" in taking offenders to trial. What are some of the reasons mentioned to support the report's claim? (10 marks)""",
   [("Evidence of the flaws: of 28 documented killings only two went to trial; 'serious flaws' in investigations of six killings; over 300 killings in a decade (Pastoral Land Commission), just 14 tried; Oliveira shot at, nobody jailed", 4),
    ("Reasons: lack of people, resources, logistics and will in policing; violence, lawlessness and impunity of organised criminal networks who attack anyone in their way", 3),
    ("Reasons: weakened environmental agencies and political attacks on them, officials banned from speaking, government denial of data/ protection of supporters; poor workers used while rich bosses escape", 3)],
   """The Human Rights Watch report "Rainforest Mafias" says that crimes linked to illegal deforestation are rarely punished. The passage gives the following evidence and reasons.

Evidence of the flaws:
- Of the 28 killings documented by the report, only two cases went to trial, and there were "serious flaws" in the investigations of six killings.
- The Pastoral Land Commission counted more than 300 killings in the Amazon over the last decade, of which just 14 went to trial.
- Antonio de Oliveira received death threats and came under fire from loggers; an official next to him was shot in the arm, yet nobody was jailed.

Reasons for the failure:
1. Weak policing - in Oliveira's words there is "a lack of people, a lack of resources, a lack of logistics and a lack of will".
2. Violence, lawlessness and impunity - the criminal networks are organised (lookouts, radio networks) and "will attack anyone who stands in their way", so witnesses and officials are intimidated.
3. Political attitude - the government attacked environmental agencies for fining loggers, rubbished official data and treated foreign concern as an attack on sovereignty, which weakened enforcement and investigations.
4. Officials are banned from speaking to the media, so abuses are not exposed.
5. The labourers are poor and exploited while the rich bosses behind them stay hidden, making it hard to reach those truly responsible.

These reasons explain why offenders are seldom brought to trial and why deforestation continues."""),
cs("A4", 4, """Question 4
Several reasons for the inefficiency of the Brazilian government are discussed in the passage with regard to the deforestation problem in the Brazilian Amazon. Compare the inefficiencies of the Brazilian government cited in the passage with the efficient use of forest resources in Bhutan. (10 marks)""",
   [("Brazil's inefficiencies from the passage: failure to police criminal gangs; lack of people, resources, logistics and will; attacks on environmental agencies; denial of data and climate science; development-first view; impunity; risk to Paris commitments", 4),
    ("Bhutan's efficient use: constitutional 60% forest cover; Department of Forests and Park Services, protected areas and corridors; Forest and Nature Conservation Act and rules; community forests; regulated timber through NRDCL and subsidised rural timber; sustainable hydropower; payment for environmental services/ Bhutan for Life; carbon negative", 4),
    ("Comparison and conclusion (political will and GNH vs. development at any cost; lessons)", 2)],
   """Inefficiencies of the Brazilian government in the passage:
1. Failure to police the criminal gangs, which threatens Brazil's ability to meet its Paris commitment of ending illegal deforestation by 2030.
2. A lack of people, resources, logistics and political will, so offenders go free.
3. The government attacked its own environmental agencies for fining loggers and destroying their equipment.
4. Ministers denied official data, questioned climate science and saw development of the Amazon as the answer, while officials were banned from speaking.
5. Supporters involved in land grabbing and illegal mining expect protection, so enforcement is weak.

Bhutan's efficient use of forest resources:
1. Strong commitment: the Constitution requires at least 60 percent forest cover for all time; forest cover is about 71 percent.
2. Strong institutions and laws: the Department of Forests and Park Services, the Forest and Nature Conservation Act and rules, and a network of protected areas and biological corridors covering over half the country.
3. Sustainable and fair use: timber is harvested under management plans, supplied through the Natural Resources Development Corporation, and rural people receive subsidised timber; community forests give villagers ownership and responsibility.
4. Forests support hydropower, tourism and carbon neutrality; initiatives such as Bhutan for Life fund protected areas.

Comparison: Brazil shows how weak will and development at any cost let criminals destroy forests, whereas Bhutan shows that clear law, political will, community involvement and the values of GNH allow a country to use its forests while keeping them. Bhutan must still guard against illegal logging, sand and stone extraction and pressure from development."""),

dict(key="B1", real=True, type=TOP, marks=10, topic="Topical issues: gender equality", stem="""The gender issue in Bhutan seems to have lost its push in the recent times. Have the Bhutanese population gone back to the perception of, "Women will never be equal to men in the workplace"? Discuss the perception in the light of what is happening today in Bhutan. (10 marks)""",
 key_points=[("Position stated: overall Bhutan has not gone back - legal equality (Constitution, Labour Act, Civil Service Rules), women in civil service, business, professions; examples", 3),
             ("Evidence of remaining gaps: few women in Parliament and local government, few in executive/ senior positions, lower labour-force participation and higher female youth unemployment, unpaid care work, stereotypes", 4),
             ("Measures and balanced conclusion (NCWC, gender policy, childcare/ maternity leave, quotas debate, education, changing attitudes)", 3)],
 model="""Bhutan has not gone back to the old belief that women can never be equal to men at work, but some of the momentum for gender equality has slowed and real gaps remain.

Signs of progress: the Constitution guarantees equality and non-discrimination, and the Labour and Employment Act and Bhutan Civil Service Rules give equal pay and opportunity. Women now make up a large share of civil servants, teachers, nurses and doctors; girls' enrolment equals or exceeds boys' in school; and women run many businesses. Women have served as ministers, dzongdas, judges and heads of agencies, and maternity leave has been extended to six months, helping working mothers.

Remaining gaps: women are still under-represented in Parliament and in local government, and few hold executive and board positions. Female labour-force participation is lower than men's (the 2017 Census shows 52 percent against 73 percent), and female youth unemployment is higher. Women carry most unpaid household and care work, and stereotypes that leadership is a man's job or that some work is unsuitable for women persist, especially in rural areas.

What is needed: implementation of the National Gender Equality Policy, support from the National Commission for Women and Children, childcare facilities at workplaces, flexible work, mentoring and leadership training for women, and continued public awareness.

So the perception has not returned in law or policy, but attitudes and structures still hold women back; the "push" must be renewed."""),
top("B2", "Topical issues: social media and lifestyle", """Artificial intelligence seems to be taking over everything from the human minds. Starting from a simple spelling of a simple word to great Buddhist ideas are now discussed on Facebook and other social media. All one has to do is open his or her smart phone and boom, whatever one wants to know is right there staring at one's face. Discuss how social media has changed the lifestyle of the urban Bhutanese.""",
 [("Positive changes: instant information and news, communication with family and abroad, online business and marketing, mobile banking and services, awareness campaigns, learning, civic participation", 4),
  ("Negative changes: addiction and less face-to-face time, sedentary life and health problems, misinformation and rumours, cyberbullying and online fraud, consumerism and comparison, erosion of reading and of traditional values/ language", 4),
  ("Balanced conclusion with suggestions (digital literacy, mindful use, regulation)", 2)],
 """Social media has changed daily life in Bhutan's towns more than almost any other development of the last decade.

Positive changes:
- Information is instant: news, government notices and even Dharma teachings reach people through Facebook, WeChat and YouTube.
- Communication is easy and cheap: families keep in touch with relatives in villages and abroad.
- New livelihoods: young people sell clothes, food and crafts online, advertise services and use mobile banking such as mBoB.
- Civic life: citizens discuss policy, raise funds for the sick and join awareness campaigns, and leaders communicate directly with the public.

Negative changes:
- Many people, especially youth, spend hours on their phones; face-to-face family time and community gatherings have declined.
- Sedentary habits contribute to poor health, poor sleep and weak concentration.
- Rumours and false information spread quickly; cyberbullying, online fraud and misuse of private pictures have increased.
- Constant comparison encourages consumerism, debt and low self-esteem.
- Reading of books and use of Dzongkha decline, and quick answers replace deep thinking.

Conclusion: social media is a tool; whether it improves the urban lifestyle depends on how it is used. Digital literacy in schools, responsible use by parents and leaders, and enforcement of laws such as the Information, Communications and Media Act can help Bhutanese enjoy its benefits while protecting their wellbeing and values."""),
top("B3", "Topical issues: sustainable urbanisation", """Sustainable urban living without the use of excessive natural resources must be our future. Do the government policies reflect this urgency?""",
 [("Policies that reflect it: Constitution and environment laws, Thimphu Structure Plan and green/ open space, Bhutan Green Building Guidelines, electric vehicle and public transport projects, waste management (Waste Prevention and Management Act, plastic ban), water and energy efficiency, carbon neutrality, GNH screening", 4),
  ("Gaps showing lack of urgency: rapid unplanned growth, traffic and car imports, waste and sewage problems, water shortages, construction on wetlands/ slopes, weak enforcement", 4),
  ("Own judgement and recommendations", 2)],
 """Sustainable urban living means towns that meet people's needs while using less land, water, energy and materials and producing less waste. Bhutan's policies reflect this goal in many ways, but implementation does not yet match the urgency.

Policies that reflect the goal:
- The Constitution and the National Environment Protection Act commit the country to conservation and carbon neutrality, and every policy is screened against GNH.
- Urban plans such as the Thimphu Structure Plan set aside green areas and promote compact neighbourhoods ("urban villages").
- Bhutan Green Building Design Guidelines and energy-efficiency programmes encourage sustainable construction.
- Electric vehicles and taxis have been promoted, city bus services improved, and vehicle import taxes kept high.
- The Waste Prevention and Management Act, the plastic ban and waste segregation campaigns address urban waste.

Gaps:
- Towns such as Thimphu and Phuentsholing are growing fast through rural-urban migration, with congestion, rising car numbers and air pollution.
- Waste collection, sewage treatment and drinking-water supply often fall short, especially in winter.
- Buildings come up on steep slopes, river banks and wetlands, and enforcement of plans and rules is weak.
- Plastic and waste rules are not followed consistently.

Judgement: the policies point in the right direction, but they need stronger enforcement, better public transport, investment in waste and water infrastructure, balanced regional development to reduce migration, and citizens' own commitment to reduce, reuse and recycle."""),
top("B4", "Topical issues: human trafficking", """The buying and selling of humans like a commodity is a lingering stain on the conscience of humanity. But perhaps the most disturbing aspect of human trafficking is that a significant percentage of trafficked people end up working in first world countries for extremely low wages in unacceptable working conditions. How can this be allowed to happen in the supposedly civilized world?""",
 [("Why it happens - demand side: demand for cheap labour and services, complex supply chains, consumers and businesses ignoring conditions, corruption, weak labour inspection, migrants' irregular status", 4),
  ("Why it happens - supply side: poverty, unemployment, conflict, lack of awareness, debt bondage, false recruitment agents; traffickers' organised networks and online recruitment", 3),
  ("What must be done (Palermo Protocol, laws, cross-border cooperation, victim protection, supply-chain checks, awareness) with a Bhutan link (Penal Code, overseas employment cases, safe migration)", 3)],
 """Human trafficking - recruiting, moving or holding people by force, fraud or coercion to exploit them - continues even in rich democracies because both strong demand and deep vulnerability exist, and enforcement does not keep up.

Why it is allowed to happen:
1. Demand for cheap labour: agriculture, construction, domestic work, factories and the sex industry in developed countries profit from workers who can be paid little. Long supply chains let companies and consumers ignore how goods are produced.
2. Irregular migration status: trafficked workers often have no legal papers, so they fear the police and deportation more than their exploiters, and rarely complain.
3. Weak enforcement and corruption: labour inspections are limited, penalties are light and some officials are bribed. Traffickers operate as organised international networks and now recruit online.
4. Vulnerability in origin countries: poverty, unemployment, conflict and lack of awareness push people to accept false job offers; debt to recruiters keeps them in bondage.

What should be done:
- Full implementation of the UN Palermo Protocol, with severe punishment for traffickers and those who knowingly use trafficked labour.
- Supply-chain laws requiring companies to check for forced labour; consumer awareness.
- Protection, shelter and legal status for victims, so they can report without fear.
- Cooperation among countries of origin, transit and destination.

Bhutan is not untouched: there have been cases of Bhutanese youth exploited through overseas employment schemes. Bhutan's Penal Code criminalises trafficking, and safe, regulated overseas employment and awareness are needed to protect our citizens. A "civilised world" must prove it by refusing to profit from human misery."""),

subj("C1", "Subjective: democracy and tolerance", """As democracy sets its foothold on Bhutan, many feel that the ugly sides of democracy have also started to take a toll on the mentality of the Bhutanese. Can the Bhutanese become more tolerant and accept diversity regarding race, religion and political views as people belonging to what the world refers to as a GNH Kingdom?""",
 [("'Ugly sides' identified: party polarisation and divisions in families and villages, mudslinging and misuse of social media during elections, regionalism, intolerance of different views", 3),
  ("Yes, Bhutanese can become more tolerant - foundations: Constitution (equality, freedom of thought and religion, Article 3 and 7), GNH values, Buddhist compassion, leadership of the Kings, 'One Nation, One People'", 4),
  ("How: civic education, responsible media and social media use, ECB rules on campaigns, respect after elections, inclusive policies; conclusion", 3)],
 """Since the first parliamentary elections in 2008, democracy has strengthened Bhutan's governance, but it has also shown some "ugly sides": divisions along party lines in families and villages, mudslinging and false rumours on social media during campaigns, occasional regional or ethnic appeals, and intolerance towards people who hold different political views. These trends worry many Bhutanese.

Yet I believe the Bhutanese can become more tolerant and accept diversity, because strong foundations exist:
- The Constitution guarantees equality before the law, freedom of thought, conscience and religion, and forbids discrimination on grounds of race, sex, language, religion or politics. Spiritual heritage is promoted while the State protects all faiths.
- Gross National Happiness values harmony, community vitality and good governance; tolerance is part of being a GNH society.
- Buddhist values of compassion, patience and interdependence, shared by most citizens, teach respect for others.
- Our Kings have repeatedly reminded the people that we are "one nation, one people" and that elections must not divide us.

How to strengthen tolerance:
1. Civic education in schools and communities on democratic values and respectful debate.
2. Responsible use of media and social media, with action against hate speech and false information.
3. Firm enforcement of the Election Commission's rules on fair campaigning, and parties that reconcile after elections.
4. Inclusive policies that give every region and group a fair share of development.

Democracy does not have to divide us. If every citizen sees differences of opinion as normal and puts the Tsawa Sum first, Bhutan can show the world a tolerant democracy worthy of the name GNH Kingdom."""),
subj("C2", "Subjective: family and career", """You can't have a happy family life and a successful career at the same time. What are your arguments for and against this concept?""",
 [("Arguments for: long working hours, transfers and travel, competing demands of time, stress carried home, missing children's important moments, especially hard for women", 4),
  ("Arguments against: balance is possible through planning, priorities, support of spouse and family, flexible work/ maternity and paternity leave, a stable family helps career success; examples", 4),
  ("Personal conclusion", 2)],
 """Arguments for the statement:
- A successful career often demands long hours, overtime, frequent travel and transfers to remote places; this leaves little time for spouse and children.
- Stress and tiredness from work can be carried home, leading to quarrels and neglect.
- Parents may miss important moments in their children's lives, and children may be left with relatives or maids.
- In Bhutan, transfers sometimes separate couples for years, and women especially struggle because they still carry most household responsibilities.
- At some point everyone must choose between a promotion or training abroad and staying with the family.

Arguments against the statement:
- Many people do have both: with good planning, time management and clear priorities, work and family can support each other.
- A happy, stable family gives the emotional strength, confidence and motivation that help a person succeed at work.
- Supportive spouses, extended families and shared household duties make balance possible.
- Policies help: six months' maternity leave, paternity leave, flexible working hours and childcare centres at some workplaces.
- Success should not be measured only by position and money; a career that leaves no time for family is not truly successful.

Conclusion: balancing family and career is difficult and sometimes requires sacrifice, but it is not impossible. I believe that with clear values, mutual support at home and family-friendly workplaces, a person can have a happy family life and a meaningful career at the same time."""),
subj("C3", "Subjective: personal qualities", """Surviving today has become an uphill task. What personal qualities do you have that help you deal with conflict, challenge, and adversity?""",
 [("At least three relevant qualities clearly named (e.g. patience and self-control, resilience/ perseverance, positive attitude, communication and listening, problem solving, empathy, adaptability, faith/ values)", 4),
  ("Each quality explained with a concrete personal example of a conflict, challenge or adversity", 4),
  ("Reflection: how these qualities will help in public service/ life; honest, coherent writing", 2)],
 """(Sample answer - candidates write about their own qualities and experiences.)

Life today brings competition for jobs, financial pressure and conflicts at home and work. Several personal qualities help me face these challenges.

1. Patience and self-control: when a conflict arises, I try not to react in anger. In my college hostel, a disagreement between roommates over cleaning duties became heated; I waited until everyone had calmed down, listened to each side and suggested a rota. Patience prevented a small quarrel from becoming a lasting break.

2. Perseverance and resilience: I did not get the results I wanted in my first attempt at an important examination. Instead of giving up, I studied my weak areas, made a timetable and tried again. I learned that failure is a lesson, not an end.

3. Good communication and empathy: I try to understand the feelings and needs of others before judging. As a volunteer during a community programme, I helped settle a dispute among villagers over water sharing by listening to each household and proposing a fair schedule.

4. A positive attitude and faith in my values: our Buddhist teachings remind me that difficulties are impermanent. Meditation, prayer and the support of my family keep me calm and hopeful.

5. Adaptability: I am willing to learn new skills and adjust to new places and people.

These qualities - patience, perseverance, empathy, positivity and adaptability - help me turn problems into opportunities, and I believe they will make me a reliable civil servant who can serve the people even in difficult situations."""),
subj("C4", "Subjective: technology and society", """Technology comes in all shapes and sizes. We all know the benefits of technology. Does technology actually connect us more, or isolate us more? What is your personal take on the development of technology with reference to the modern Bhutanese population?""",
 [("How technology connects: phones, internet and social media link families, villages and Bhutanese abroad; e-services, online learning, business; examples", 3),
  ("How technology isolates: screen addiction, less face-to-face interaction, loneliness, digital divide (rural/ elderly), cyberbullying, decline of community activities", 4),
  ("Personal stand with reference to Bhutan and suggestions for balanced use", 3)],
 """Technology both connects and isolates; the result depends on how we use it.

How technology connects us:
- Mobile phones and the internet now reach almost every gewog. A farmer in a remote village can talk to children studying or working in Thimphu, Australia or the Gulf; video calls bring families together across distance.
- Social media groups unite people for community causes, fund-raising and sharing news.
- Government services (G2C), mobile banking, online classes during the pandemic and online businesses link citizens to opportunities that were once far away.

How technology isolates us:
- Many people, especially youth, are absorbed in their phones even when sitting with family; conversations at meals and gatherings have declined.
- Excessive gaming and social media use lead to addiction, loneliness, depression and poor health.
- Online relationships can replace real friendships, and cyberbullying hurts young people.
- The elderly and poor rural households who cannot use or afford technology may feel left behind - a digital divide.
- Traditional community activities such as archery, folk songs and village gatherings receive less time.

My personal take: technology is essential for Bhutan's development - a small, landlocked, mountainous country needs it to overcome distance and to build a knowledge-based economy. But it should serve our values, not replace them. Schools should teach digital literacy and healthy screen habits; families can keep "phone-free" times for meals and prayers; and the government should extend access to rural and elderly people. Used mindfully, in the spirit of GNH, technology will connect Bhutanese more than it isolates them."""),

mcq("D1", "General knowledge: health", "World Patient Safety Day is observed on ____________________.", ["September 17", "October 17", "November 16", "December 15"], "a", "The World Health Assembly established World Patient Safety Day on 17 September in 2019."),
mcq("D2", "General knowledge: world", "How many countries are recognized by the UN as its members?", ["192", "193", "194", "195"], "b", "The United Nations has 193 member states (South Sudan joined in 2011 as the 193rd)."),
mcq("D4", "General knowledge: world", "Name the Organisation, which has recently released the 2019 Global Food Policy Report (GFPR).", ["World Food Programme", "Food and Agriculture Organization", "International Food Policy Research Institute", "International Crops Research Institute for the Semi-Arid Tropics"], "c", "The Global Food Policy Report is published every year by the International Food Policy Research Institute (IFPRI)."),
mcq("D6", "General knowledge: constitutions", "Which country was the first to prepare a constitution?", ["India", "The USSR", "The UK", "The USA"], "d", "The Constitution of the United States (1787) is the oldest written national constitution still in use; the UK has no single written constitution."),
mcq("D8", "General knowledge: world economy", "Which of the following is NOT the function of the World Bank?", ["To ensure exchange rate stability.", "To provide long term loan to the member countries.", "To provides loan mainly for productive activities.", "To provide loan to private investors belonging to member countries on its own guarantee."], "a", "Exchange rate stability is a function of the International Monetary Fund, not the World Bank."),
mcq("D10", "General knowledge: awards", "Which of the following is the highest literary award of the world?", ["Nobel Prize", "Booker Prize", "Pulitzer Prize", "Magsaysay Award"], "a", "The Nobel Prize in Literature is regarded as the world's highest literary honour."),
mcq("D11", "General knowledge: world", "Which of the following agencies related to the United Nation was in existence before the Second World War?", ["Food and Agriculture Organisation", "World Health Organisation", "International Labour Organisation", "International Monetary Fund"], "c", "The ILO was founded in 1919 under the League of Nations; FAO (1945), IMF (1945) and WHO (1948) came after the war."),
mcq("D12", "General knowledge: Bhutan history", "Gongsar Ugyen Wangchuck is usually addressed to as 'Sir Ugyen Wangchuck' because he", ["was knighted", "founded the first school", "belonged to a royal lineage", "started the Wangchuck dynasty"], "a", "Ugyen Wangchuck was made a Knight Commander of the Order of the Indian Empire (KCIE) by the British in 1905."),
mcq("D14", "General knowledge: world", "The International Day of Democracy observed on 15 September aims to:", ["provide an opportunity to review the state of democracy in the world.", "urge all governments to respect their citizens' right to active, substantive and meaningful participation in democracy.", "inform everyone that a democracy is a process which will happen only with the full participation of and support by the international community, national governing bodies, civil society, and individuals.", "All of the above."], "d", "All three are aims stated by the UN for the International Day of Democracy."),
mcq("D15", "General knowledge: books", "Which of the following political leaders was the author of \"Decision Points\"?", ["Barack Obama", "Donald Trump", "George W. Bush", "George W. Washington"], "c", "'Decision Points' (2010) is the memoir of former US President George W. Bush."),
mcq("D16", "General knowledge: science", "How many stars are there in the solar system?", ["None", "1", "2", "More than a million"], "b", "The Sun is the only star in the solar system."),
mcq("D18", "General knowledge: history", "\"One People, One State, One leader\" was the policy of:", ["Stalin", "Hitler", "Lenin", "Mussolini"], "b", "'Ein Volk, ein Reich, ein Fuehrer' was the slogan of Hitler's Nazi Germany."),
mcq("D19", "General knowledge: world", "The prevailing issue of Brexit is regarding", ["United Kingdom wanting to get out the European Union.", "Belgium wanting to get out the European Union.", "shifting the European Union headquarter away from Brussels.", "the tunnel connecting France and England."], "a", "Brexit ('British exit') is the United Kingdom's withdrawal from the European Union (completed on 31 January 2020)."),
mcq("D20", "General knowledge: Constitution of Bhutan", "In accordance with the Constitution of the Kingdom of Bhutan, which of the following is the fundamental duties of a Bhutanese citizen?", ["A Bhutan citizen shall have the duty to preserve, protect and respect the environment, culture, and heritage of the nation.", "A person shall not tolerate or participate in acts of injury, torture or killing of another person, terrorism, abuse of women, children or any other person and shall take necessary steps to prevent such acts.", "A person shall have the responsibility to provide help, to the greatest possible extent, to victims of accidents and in times of natural calamity.", "All of the above."], "d", "All three are fundamental duties under Article 8 of the Constitution (sections 2, 5 and 6)."),
# ---- new questions of the same kinds, replacing the real MCQs left out (written by Claude; check before publishing)
dict(key="N1", new=True, type=MCQ, topic="General knowledge: Bhutan monarchy", stem="In which year was His Majesty King Jigme Khesar Namgyel Wangchuck crowned as the Fifth Druk Gyalpo?",
     opts=["2006", "2007", "2008", "2009"], ans=2, exp="The coronation took place on 6 November 2008 in Thimphu (he had become King on 9 December 2006)."),
dict(key="N2", new=True, type=MCQ, topic="General knowledge: people", stem="Who was the first woman to become Prime Minister of India?",
     opts=["Sarojini Naidu", "Indira Gandhi", "Pratibha Patil", "Sonia Gandhi"], ans=1, exp="Indira Gandhi became India's first woman Prime Minister in 1966."),
dict(key="N3", new=True, type=MCQ, topic="General knowledge: Bhutan democracy", stem="Bhutan's first National Assembly elections under parliamentary democracy were held in:",
     opts=["2006", "2007", "2008", "2013"], ans=2, exp="The first National Assembly elections were held on 24 March 2008; the National Council elections took place in December 2007 and January 2008."),
dict(key="N4", new=True, type=MCQ, topic="General knowledge: Constitution of Bhutan", stem="According to the Constitution of the Kingdom of Bhutan, the National Assembly shall have a maximum of:",
     opts=["47 members", "50 members", "55 members", "60 members"], ans=2, exp="Article 12 provides for a maximum of fifty-five members; there are currently 47 constituencies."),
dict(key="N5", new=True, type=MCQ, topic="General knowledge: geography", stem="Which is the largest archipelagic (island) country in the world?",
     opts=["Indonesia", "Philippines", "Japan", "Maldives"], ans=0, exp="Indonesia, with more than 17,000 islands, is the world's largest archipelagic state."),
dict(key="N6", new=True, type=MCQ, topic="General knowledge: Bhutan-India relations", stem="The 720 MW Mangdechhu Hydroelectric Project was jointly inaugurated by the Prime Ministers of Bhutan and India in:",
     opts=["2017", "2018", "2019", "2020"], ans=2, exp="Prime Ministers Lotay Tshering and Narendra Modi inaugurated Mangdechhu on 17 August 2019."),
]
