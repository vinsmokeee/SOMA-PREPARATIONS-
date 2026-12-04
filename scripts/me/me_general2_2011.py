"""ME General Paper II (English Language and General Knowledge), BCSE 2011 - real questions (PDF sent by the founder;
exam held 29 October 2011, 10 pages, all present). Same layout as the latest (2025) paper: Section A case study 4 x 10,
Section B any 2 of 4 x 10, Section C any 2 of 4 x 10, Section D 20 MCQ x 1 - so no marks were changed (no re-layout
needed). Joins the 2025 bank (pattern from me_general2_2025.py). Stems checked against the live database and
me_general2_2013.py / me_general2_2012.py.

Repeats (left out; the live question keeps the appearance):
('me-general-2', 'The Civil Service Act of Bhutan was enacted by Parliament in the year:', 2011, 'General Paper II 2011 Section D Q1')

Replaced by new questions of the same kind (marked new; facts checked on the web, sources in each item's issues note):
- Section C Q3 (views for or against the Tobacco Control Act 2010 as "draconian" - out of date: the sales ban was lifted
  in 2021; the same Act is also the theme of the new 2012 item C1n) -> C3n, alcohol-related harm and how far the law
  should go.
- Section D Q3 (8,481 m "fourth highest mountain" - flawed: Makalu, 8,485 m, is the fifth; the fourth is Lhotse, not an
  option) -> N1, Kangchenjunga as the third highest.
- Section D Q5 (where the 17th SAARC Summit "will be held" - dated wording) -> N2, the same fact in the past tense.
- Section D Q13 ("is" His Majesty's Representative and President of the Bhutan Olympic Committee - a current
  office-holder) -> N3, year the Bhutan Olympic Committee was founded.
- Section D Q14 (the "Chairperson of the National Council" - out of date) -> N4, the first Chairperson (2008).
- Section D Q19 ("How many constituencies are there in Bhutan?" - unclear: 47 National Assembly or 20 National Council
  constituencies) -> N5, National Assembly constituencies.
Kept with checks: D4 (1995 SAARC Year of Poverty Eradication - UN document A/50/215); D17 (Kasho of 9 December 2006);
D18 (20 May 2011, opening of the 7th session); D20 (Prime Minister, Constitution Article 10(10) - National Assembly);
D16 (GNH Commission, formerly the Planning Commission; the answer notes its 2022 reorganisation); C4 (employment - a
different question from the live National Employment Policy item); the 2011 opinion questions (Arab Spring, civil
society, tourism) kept as history, model answers bring them up to date.
D2, D12, D17, N1 and N5 are word for word the same as Dzongkha-category Paper II 2011 items (me-dzongkha-2), so they
carry a short tag in brackets. Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, SUBJ, MCQ = "analytical", "long_answer", "descriptive", "mcq"

BATCH = "ME Paper II (General): BCSE 2011, batch 2"
GROUP_TAG = "2011b2"
PAPER = "me-general-2"
SUBJECT = "english-general-knowledge"
MIN_WORDS = 150
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2011 Main Examination, General category, Paper II", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
G = "me-general-2-2011b2-a"

PASSAGE = """Read the following passage and answer ALL FOUR questions that follow.

Government has to prioritize strengthening all democratic institutions

This week was all about the newly elected gups and rightly so. The emergence of the local leaders is historic because Bhutan can now boast of completing its democratic transition. It now has the last democratic institution in place in the form of local governments.

This was a cause for celebration and His Majesty giving the Tashi Delek khaddar and kabney to the first crop of democratically elected gups was a testimony in itself. The royal gesture also symbolized the assent and the blessings of the throne on the country's successful transition to democracy.

After the first democratic elections in 2008, many of us expected the local government machinery to take shape sooner. Nonetheless, the birth of grassroots governance system three years on is also an achievement.

Now that we have all the democratic institutions in place, it is imperative to take stock of how we are already faring in further consolidating these institutions, the success of which will define the course of democracy in Bhutan. His Majesty has always maintained that for democracy to succeed, we should focus on building strong institutions. There is no other way out.

The story of all the democratic institutions can be best looked at through the experiences of the elected government.

This paper has pointed out in the past that one of the first initiatives the elected government should have prioritized after assuming power was to harmonize all existing laws of the country to the then newly enacted constitution. It would have gone a long way to strengthen all the institutions. Since such an exercise was not carried out, it resulted in few complications.

Right after taking over, the first challenge was to consolidate its authority and also win the confidence of the people. It had to define and consolidate its relationship with bodies like the Druk Holding and Investments and the Royal Education Council.

It was not long after that the elected leaders were criticized for fighting for their own benefits like their salary, insignia and perks rather than for the national interest. It also came with some tension with the executive. The MPs had their share of differences with the dzongdas at the district level while a debate ensued whether the elected ministers or the government secretaries were the head of the ministries.

Under the new system, the National Assembly then started having conflicts with the National Council over its power and responsibilities and it apparently still continues. It was also debated whether the National Council and the media were assuming the role of the opposition party in light of having a weak and outnumbered opposition party.

The intentions of the elected government came under severe scrutiny after the media exposed an attempt to hide the controversial constituency development grant and the state funding of political parties hidden in the budget. The issue also led to the Election Commission describing the two as unconstitutional to which the government retorted taking the debate and the confrontation to the public forum.

The media then exposed the government's decision to hike indirect taxes on many commodities for which the opposition took the government to court. The government lost. It then questioned the rationale of verdict which pitched the government against the judiciary.

The government has also had its differences and confrontations with the media where it has been accused of being patronizing at times. The Anti Corruption Commission has also openly asked the government to step up its tempo to fight corruption.

In short, the government has found itself confronting almost all other democratic institutions. In the process, there was no consolidated effort to strengthen the democratic institutions in place. It rather fell on the individual institutions to assert its own place in the democratic set up with the government doing that only for itself.

Now, with the emergence of the local government structure, the government will also have to define its relationship with it. The local leaders also face the daunting challenge of institutionalizing the grassroots governance structure.

One of the most difficult tasks for the new local leaders would be to remain apolitical as the constitution demands it. With most of the people already affiliated to political parties in the 2008 elections, it is only a matter of time that the new local leaders are accused of favoring a party over the other.

In such a scenario, we have to take note that strengthening all the democratic institutions can only be possible with the government taking the lead to come up with all the necessary legislation to facilitate it. We already have the necessary legal framework defining the independence and the functionality of all the institutions but it is also necessary to create a platform for all these institutions to liaise and work together and it can only be done with a conscious effort of the government.

Editorial by Business Bhutan | 16 July 2011"""


def cs(key, n, q, kp, model):
    return dict(key=key, real=True, type=CS, marks=10, topic="Case study and comprehension", group=G, pos=n,
                stem=PASSAGE + "\n\n" + q, key_points=kp, model=model)


def mcq(key, topic, stem, opts, ans, exp, **kw):
    return dict(key=key, real=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp, **kw)


def new_mcq(key, topic, stem, opts, ans, exp, issue):
    return dict(key=key, new=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp, issues=[issue])


def top(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=TOP, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)


def subj(key, topic, stem, kp, model, new_issue=None):
    d = dict(key=key, type=SUBJ, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)
    if new_issue:
        d.update(new=True, issues=[new_issue])
    else:
        d.update(real=True)
    return d


Q = [
cs("A1", 1, """Question 1 (10 Marks)
The editorial above talks about His Majesty the King conferring Tashi Delek khaddar and kabney to the first crop of democratically elected Gups, symbolizing the assent and the blessings of the throne on the country's successful transition to democracy. What is the editorial alluding to in its phrase 'country's successful transition to democracy'?""",
   [("The transition: from absolute/ hereditary monarchy to democratic constitutional monarchy, initiated from the throne (Fourth King's decentralisation, DYT 1981, GYT 1991, executive powers to elected cabinet 1998, drafting of the Constitution)", 3),
    ("Milestones: adoption of the Constitution (18 July 2008), first National Council and National Assembly elections 2007-2008, elected government", 3),
    ("Completion: first local government elections 2011 - the last democratic institution in place; His Majesty's khaddar and kabney to the Gups as royal assent and blessing; peaceful, gift from the throne", 4)],
   """The phrase refers to Bhutan's peaceful change from a system in which the King held supreme power to a democratic constitutional monarchy in which power is exercised by elected representatives at every level.

This transition was unusual because it came from the throne, not from popular demand. The Fourth Druk Gyalpo began decentralisation by creating the Dzongkhag Yargay Tshogchung in 1981 and the Gewog Yargay Tshogchung in 1991; in 1998 he gave executive powers to an elected Council of Ministers; and from 2001 he commanded the drafting of a written Constitution. His Majesty the Fifth King continued the process.

The main milestones were the elections to the National Council and National Assembly in 2007-2008, the formation of the first elected government in April 2008 and the adoption of the Constitution on 18 July 2008.

The editorial says the transition was completed in 2011 with the first local government elections, because local governments were the last democratic institution required by the Constitution to be put in place. With elected gups and other local leaders, democracy now reaches from Parliament down to the gewog. When His Majesty presented the Tashi Delek khaddar and kabney to the first democratically elected gups, the gesture showed the throne's approval and blessing of the whole process. So "successful transition" means that Bhutan has peacefully and fully moved to a democratic system at the national and grassroots levels, with the support of the monarchy."""),
cs("A2", 2, """Question 2 (10 Marks)
His Majesty has always maintained that for democracy to succeed, we should focus on building strong institutions. There is no other way out. Please elaborate your understanding of this statement.""",
   [("Meaning: democracy depends not on individuals or elections alone but on strong, independent institutions that outlast governments - Parliament, judiciary, constitutional bodies (ECB, ACC, RAA, RCSC), media, local government, civil society, civil service", 4),
    ("Why: checks and balances, rule of law, accountability, prevent abuse of power and corruption, stability and public trust; weak institutions lead to conflict (as the editorial shows - government confronting other institutions)", 4),
    ("How: harmonising laws with the Constitution, independence and resources, merit, platforms for cooperation (as editorial suggests); conclusion", 2)],
   """His Majesty's statement means that elections and political parties alone do not make a democracy work. What sustains democracy is a set of strong, independent and trusted institutions that function according to the law, whoever is in power.

These institutions include Parliament (National Assembly and National Council), an independent judiciary, constitutional bodies such as the Election Commission, Anti-Corruption Commission, Royal Audit Authority and Royal Civil Service Commission, an apolitical civil service, local governments, a free media and civil society.

Why they are essential:
1. Checks and balances: each institution limits the power of others, preventing any person or party from abusing power.
2. Rule of law: courts and constitutional bodies make sure that even the government obeys the law, as when the Supreme Court ruled against the government on tax increases.
3. Accountability and integrity: audit, anti-corruption bodies and the media expose wrongdoing and keep leaders honest.
4. Continuity and stability: governments change every five years, but institutions continue, so the country is governed consistently.
5. Public trust: people believe in democracy when they see fair elections, fair courts and honest officials.

The editorial shows what happens when institutions are not yet strong - the government clashed with the National Council, the Election Commission, the judiciary and the media. To strengthen them, laws must be harmonised with the Constitution, institutions must have independence, resources and qualified people, and there must be forums where they can cooperate. "There is no other way out" means there is no shortcut: without strong institutions democracy can turn into the rule of a few or into chaos."""),
cs("A3", 3, """Question 3 (10 Marks)
The editorial highlights anecdotes of variance of their views with the government on some issues. Discuss the role of media as the fourth estate of democracy.""",
   [("Meaning of 'fourth estate': the press as an informal fourth pillar alongside legislature, executive and judiciary", 2),
    ("Roles: watchdog - exposing wrongdoing and holding power to account (examples from the editorial: hidden constituency development grant and party funding in the budget, tax hike); informing citizens; forum for public debate and diverse views; voice of the people/ feedback to government; educating voters", 6),
    ("Responsibilities/ limits: accuracy, fairness, independence from political and commercial pressure, not acting as the opposition; challenges for Bhutanese media (small market, dependence on government advertising)", 2)],
   """The term "fourth estate" describes the press as a fourth pillar of democracy, alongside the legislature, the executive and the judiciary. It has no formal power, but it shapes public opinion and holds the other pillars to account.

Roles of the media:
1. Watchdog: the media investigates and exposes abuse of power, corruption and mistakes. The editorial gives examples: the media exposed the attempt to hide the constituency development grant and state funding of parties in the budget, and the decision to raise indirect taxes, which led to a court case the government lost.
2. Informing citizens: people can only make good choices in elections and daily life if they know what the government and other institutions are doing.
3. Forum for debate: newspapers, radio, television and online platforms let different views - of the government, opposition, experts and ordinary people - be heard and compared.
4. Voice of the people: the media carries the concerns of citizens, especially in remote areas, to decision-makers.
5. Educating voters: it explains laws, policies and the electoral process, strengthening a young democracy like Bhutan's.

Responsibilities and challenges: to deserve its role the media must be accurate, fair, balanced and independent, and must not become a partisan opposition. In Bhutan, the media faces a small market, financial difficulties and dependence on government advertising, which can threaten independence. Article 7 of the Constitution guarantees freedom of the press, and a professional, responsible media is essential for the success of Bhutan's democracy."""),
cs("A4", 4, """Question 4 (10 Marks)
The Constitution of Bhutan requires elected leaders of local governments to be apolitical, which the editorial points out as being a difficult task. Discuss why it will be difficult for the elected leaders of the local government to remain apolitical?""",
   [("Constitutional requirement: local government members must be apolitical/ not belong to political parties (Article 22)", 1),
    ("Reasons it is difficult: most voters and many candidates were already affiliated to parties in 2008; small close-knit communities where party loyalties are known; local leaders depend on the central government and MPs for budgets and development activities; MPs and parties want local support/ vote banks; suspicion and accusations of favouritism; future political ambitions of local leaders; overlapping roles with MPs in constituency development", 7),
    ("Suggestions/ conclusion (clear rules, ECB monitoring, training, fair allocation of resources)", 2)],
   """Article 22 of the Constitution requires local governments to be apolitical: candidates for local government elections must not be members of political parties and must serve all residents equally. The editorial argues this will be hard in practice, for several reasons.

1. Existing party loyalties: in the 2008 elections most people registered with or openly supported a party. Gups, mangmis and tshogpas come from these same communities, and their past preferences are known to neighbours.
2. Small, close-knit communities: in a gewog everyone knows each other, so any decision - a farm road, a water supply, a job - can easily be read as favouring supporters of one party.
3. Dependence on the government and MPs: local leaders need budgets, projects and support from the central government and from the National Assembly member of their constituency. This creates pressure to align with the ruling party or with the local MP.
4. Parties seek grassroots support: political parties see local leaders as a valuable link to voters and may try to win them over before national elections.
5. Personal ambitions: some local leaders may hope to contest national elections later and may build party connections.
6. Accusations: even an honest leader may be accused of bias by those who lose out, as the editorial predicts.

To overcome this, clear rules and monitoring by the Election Commission, training for local leaders on their apolitical role, transparent and fair allocation of resources, and public awareness are necessary. Remaining apolitical is difficult, but it is vital so that local government serves all people regardless of political views."""),

top("B1", "Topical issues: tourism", """Bhutan received 40,873 high-end tourists in 2010 exceeding its own target of 35,000 tourists for the year by nearly 17%. Keeping with the Royal Government's policy of considering only high-end tourists arrival, the Tourism Council of Bhutan (TCB) has been conservative in its calculation by excluding the regional leisure tourists entering by road in the overall tourist arrivals. What are the pros and cons of growing tourism industry in Bhutan?""",
 [("Pros (about 5 marks): foreign exchange and government revenue (royalty/ SDF); jobs and businesses (hotels, guides, transport, handicrafts, homestays); rural income and market for local products; promotion of Bhutan's image, culture and GNH; incentive to conserve environment and heritage", 5),
  ("Cons (about 5 marks): pressure on environment and waste; crowding and commercialisation of festivals and sacred sites; cultural erosion; seasonality and concentration in western Bhutan; leakage of income through imports; dependence on an industry sensitive to shocks (e.g. COVID-19); infrastructure strain; need for 'high value, low volume' balance", 5)],
 """Tourism is one of Bhutan's most important industries, guided by the policy of "high value, low volume", backed today by a Sustainable Development Fee.

Pros:
1. Revenue and foreign exchange: tourists bring in convertible currency and government revenue through the royalty, now the Sustainable Development Fee, which funds health, education and conservation.
2. Employment: hotels, tour operators, guides, drivers, restaurants, handicraft shops and homestays employ thousands of Bhutanese, many of them young.
3. Rural benefits: homestays, farm stays, trekking and community-based tourism bring cash to villages and create markets for local produce and crafts.
4. Promoting Bhutan: tourism spreads awareness of Bhutan's culture, environment and GNH, strengthening its international image.
5. Incentive for conservation: because tourists come for pristine nature and living culture, tourism gives a strong economic reason to protect both.

Cons:
1. Environmental pressure: more visitors mean more waste, vehicles, water and energy use, and damage to trekking routes.
2. Cultural impact: festivals and sacred sites can become crowded and commercialised, and local values may be eroded by foreign influences.
3. Uneven benefits: most tourists visit Paro, Thimphu, Punakha and Bumthang in spring and autumn, so the east and the off-season gain little.
4. Leakage: much of what tourists consume - food, fuel, goods - is imported, so part of the earnings leaves the country.
5. Vulnerability: tourism collapses during crises, as the COVID-19 pandemic showed, so over-dependence is risky.
6. Unregulated regional tourism by road can overwhelm infrastructure, which is one reason why fees were later extended to regional tourists.

Growing tourism is good for Bhutan if it stays sustainable, spreads benefits widely and protects the culture and environment that attract visitors in the first place."""),
top("B2", "Topical issues: civil society", """Since the enactment of the Civil Society Act by the Parliament of Bhutan, about sixteen different organizations have registered with the Civil Society Organizations Authority based in Thimphu. Discuss the relevance of civil societies in Bhutan.""",
 [("Meaning of civil society organisations (CSOs): non-profit, non-governmental groups (public benefit and mutual benefit) registered under the CSO Act 2007 with the CSO Authority", 2),
  ("Relevance (any four, about 2 marks each): reach and serve vulnerable groups (persons with disabilities, women and children, youth, recovering addicts) where government cannot; complement government development and social services; voice and advocacy, informing policy; strengthen democracy and citizen participation, watchdog role; mobilise volunteers and resources (donors); protect environment and culture; examples: Tarayana Foundation, RENEW, Bhutan Nuns Foundation, Ability Bhutan Society, YDF, Chithuen Phendhey, RSPN", 8)],
 """Civil society organisations (CSOs) are non-profit, non-governmental groups formed by citizens to serve the public or their members. In Bhutan they are registered and regulated under the Civil Society Organizations Act 2007 by the CSO Authority. Since the Act, their number has grown well beyond the first sixteen to more than fifty.

Relevance:
1. Serving the vulnerable: CSOs reach groups that government programmes may miss. Tarayana Foundation works with poor rural communities, RENEW supports women and girls affected by violence, Ability Bhutan Society helps children with disabilities, and Chithuen Phendhey Association supports people recovering from addiction.
2. Complementing government: with limited resources, the government cannot do everything. CSOs add services in health, education, environment and social welfare, often at low cost and with community trust.
3. Strengthening democracy: CSOs encourage citizens to participate in public life beyond elections, provide a channel for people's concerns, and can monitor government performance - part of the checks and balances of a democracy.
4. Advocacy and policy input: through research and experience on the ground, CSOs inform policy on issues such as gender, youth, disability and the environment.
5. Mobilising resources and volunteers: they attract donor funding, volunteers and expertise that would not otherwise reach Bhutan.
6. Protecting environment and culture: organisations such as the Royal Society for Protection of Nature and the Bhutan Nuns Foundation work to conserve nature and support religious and cultural communities.

Civil society is therefore an essential partner of the government in achieving GNH. To be effective, CSOs need sustainable funding, transparency and good governance, and a cooperative relationship with the state."""),
top("B3", "Topical issues: world affairs", """In the last one year or so, a wave of pro-democracy movement which started in Tunisia has swept the Middle East and North Africa, bringing about regime change as well as new political culture in some of the countries, both peacefully and through violence. What, in your opinion, are the reasons for such popular movement and what are the likely implications of these movements on countries with autocratic government not yet affected by such uprisings?""",
 [("Reasons (about 5 marks): long-ruling authoritarian regimes; corruption and inequality; unemployment, especially of educated youth, and rising food prices; repression and lack of freedoms; young population; social media and satellite TV spreading information and organising protests; trigger - Mohamed Bouazizi in Tunisia (Dec 2010) and the domino effect (Egypt, Libya, Yemen, Syria, Bahrain)", 5),
  ("Implications for other autocracies (about 5 marks): pressure to reform (constitutional changes, more freedoms, economic concessions); or more repression and control of internet; fear of instability and civil war; external interference; lessons that legitimacy needs good governance; hindsight - mixed results (Tunisia democracy, Libya, Syria and Yemen civil wars, Egypt back to military rule)", 5)],
 """The "Arab Spring" began in December 2010 when Mohamed Bouazizi, a young Tunisian street vendor, set himself on fire after harassment by officials. Protests spread to Egypt, Libya, Yemen, Syria, Bahrain and other countries.

Reasons for the movement:
1. Long-ruling autocrats: leaders such as Ben Ali, Mubarak and Gaddafi had held power for decades without real elections.
2. Corruption and inequality: ruling families and elites became rich while ordinary people struggled.
3. Economic hardship: high unemployment among educated youth and rising food prices created deep frustration.
4. Repression: lack of free speech, police brutality and political prisoners.
5. A young, connected population: social media, mobile phones and satellite TV spread information quickly and helped organise protests.
6. Domino effect: the quick fall of Ben Ali and Mubarak showed others that change was possible.

Implications for autocracies not yet affected:
1. Pressure to reform: some rulers responded with new constitutions, elections, wage increases and subsidies to prevent unrest (for example Morocco and Jordan).
2. Greater repression: others tightened control of the media and internet and strengthened security forces.
3. Risk of instability: where regimes refused to give way, protests turned into long civil wars, as in Libya, Syria and Yemen, often with foreign intervention.
4. A lesson on legitimacy: governments must deliver jobs, fairness and dignity, not just order.

Looking back, the results were mixed. Tunisia became a democracy for a decade, but Egypt returned to military-led rule and Syria, Libya and Yemen suffered devastating wars. The movement showed both the power of people's demands and the danger of change without strong institutions - a lesson that supports Bhutan's peaceful, planned transition to democracy."""),
top("B4", "Topical issues: anti-corruption", """On 31st December, 2005 His Majesty the Fourth Druk Gyalpo issued a Kasho (Royal Decree), a paragraph of which reads as - "At a time when we are establishing parliamentary democracy in the country, it is very important to curb and root out corruption from the very beginning. Therefore, it is imperative to establish the Office of the Anti-Corruption Commission before the adoption of the Constitution and build a strong foundation for the Commission to effectively carry out its functions and responsibilities." Reflect on the Kasho and express your views on why His Majesty the Fourth Druk Gyalpo felt the need for the Office of the Anti-Corruption Commission to be established in Bhutan.""",
 [("Reflection on the Kasho: foresight - ACC set up (January 2006) before the Constitution and elections so that it would be strong and independent from the start", 2),
  ("Reasons (about 6 marks): democracy brings competition for power, campaign money and patronage that can breed corruption; corruption undermines public trust, development and GNH; growing economy, construction, procurement and business increase opportunities for corruption; small society where nepotism and favouritism are common; need for an independent watchdog beyond the government; prevention easier than cure; constitutional status (Article 27)", 6),
  ("Personal view/ conclusion: wisdom of the decision; ACC's record and continuing challenges", 2)],
 """The Kasho shows the remarkable foresight of His Majesty the Fourth Druk Gyalpo. He commanded that the Anti-Corruption Commission be set up before the Constitution was adopted and before the first elections, and the Commission began work in January 2006. It was later made a constitutional body under Article 27.

Why His Majesty felt this was necessary:
1. Democracy brings new risks: elections involve competition for power, campaign funds, promises and patronage. Without a strong check, politicians could use public office for personal or party gain.
2. Rooting it out from the beginning: it is much easier to prevent corruption from taking hold than to remove it once it becomes part of the culture, as many young democracies have found.
3. Development and a growing economy: large budgets for construction, hydropower, procurement and licences create opportunities for bribery and misuse of funds.
4. A small, close-knit society: in Bhutan, family and personal ties can lead to nepotism and favouritism, which people may not even see as wrong.
5. Public trust and GNH: corruption destroys trust in government, widens inequality and contradicts the GNH goal of good governance.
6. Independence: an anti-corruption body created before party politics began, and later protected by the Constitution, could stand above any government.

In my view the decision was wise. Since 2006 the ACC has investigated important cases involving powerful people, promoted asset declaration and integrity education, and helped Bhutan to be rated among the least corrupt countries in Asia. Corruption has not disappeared, but His Majesty's vision ensured that Bhutan's democracy began with a strong foundation of integrity."""),

subj("C1", "Subjective: happiness and development", """A resolution on happiness tabled by Bhutan in July 2011 at the United Nations General Assembly in New York was unanimously adopted. The resolution calls the pursuit of happiness as a fundamental human goal. After the adoption of the resolution, the Permanent Representative of the Kingdom of Bhutan to the United Nations in New York said that the resolution was inspired by the belief that we need to begin discussing a topic whose moment has come at the United Nations. Discuss the global relevance of happiness as an integral part of human development.""",
 [("GDP/ income alone does not measure progress: growth with inequality, environmental damage, stress and unhappiness; happiness/ well-being as the real goal of development", 3),
  ("Global relevance: sustainability and climate change, inequality, mental health, social cohesion; holistic indicators (GNH, World Happiness Report, OECD Better Life Index, HDI); UN follow-up - International Day of Happiness 20 March (2012), 2012 high-level meeting, influence on SDGs", 5),
  ("Bhutan's GNH as example (four pillars/ nine domains) and conclusion", 2)],
 """Resolution 65/309, "Happiness: towards a holistic approach to development", adopted without a vote in July 2011, recognised that GDP alone does not reflect the happiness and well-being of people. This idea is globally relevant for several reasons.

1. Growth is not enough: many countries have become richer without becoming happier. Rising incomes have come with inequality, long working hours, stress, depression, loneliness and broken communities.
2. Sustainability: growth that destroys forests, pollutes air and water and causes climate change reduces the well-being of present and future generations. A happiness approach values a healthy environment.
3. Inequality and fairness: well-being depends on fair access to health, education, jobs and justice, not on national averages.
4. Mental health and community: happiness puts attention on relationships, culture, time for family and inner peace - areas that development often neglects.
5. Better measurement: the resolution encouraged countries to develop wider measures of progress. Since then the UN declared 20 March the International Day of Happiness (2012), the World Happiness Report has been published every year, and the Sustainable Development Goals (2015) adopted a broader, more balanced idea of development.

Bhutan's Gross National Happiness offers a practical model: development is guided by four pillars - sustainable and equitable socio-economic development, environmental conservation, preservation and promotion of culture, and good governance - measured across nine domains, including psychological well-being and time use.

Happiness is therefore not a luxury but the true purpose of development. Making it part of the global agenda helps all nations pursue progress that is balanced, sustainable and centred on people."""),
subj("C2", "Subjective: foreign relations", """His Majesty the King and Mr. Pranab Mukherjee, the then Foreign Minister of India signed the India-Bhutan Friendship Treaty on February 8, 2007 in New Delhi. This event was celebrated as a significant moment in the history of relations between the two countries. In your opinion, how significant is the Treaty for Bhutan and how will it contribute to the friendship between the two countries.""",
 [("Background: replaced the 1949 Treaty of Friendship; revision of Article 2 ('guided by the advice' of India) to cooperation on national interests; signed by His Majesty (then Crown Prince/ King) and Pranab Mukherjee", 3),
  ("Significance for Bhutan: affirms sovereignty and independence in foreign policy; equality and mutual respect; freedom to import arms with conditions removed; came before democracy and Constitution - modern basis for relations", 4),
  ("Contribution to friendship: cooperation on security, development, hydropower, trade, education; free trade, perpetual peace; trust built on equal partnership; conclusion", 3)],
 """The 2007 India-Bhutan Friendship Treaty replaced the 1949 Treaty of Friendship. It was signed in New Delhi on 8 February 2007 by His Majesty Jigme Khesar Namgyel Wangchuck and India's External Affairs Minister Pranab Mukherjee.

Significance for Bhutan:
1. Sovereignty: under Article 2 of the 1949 treaty, Bhutan agreed to be "guided by the advice" of India in its external relations. The 2007 treaty replaced this with a commitment that the two countries will cooperate closely on issues relating to their national interests and will not allow their territory to be used against each other. This clearly recognises Bhutan as a sovereign state that conducts its own foreign policy.
2. Equality and respect: the new treaty reaffirms respect for each other's independence, sovereignty and territorial integrity, reflecting a relationship of equals.
3. Greater freedom: the condition on Bhutan's import of arms was relaxed, provided there is no threat to India's security.
4. Timing: it came just before Bhutan's transition to parliamentary democracy and the adoption of the Constitution, giving the new democracy a modern foundation for its most important relationship.

Contribution to friendship:
- It continues perpetual peace and friendship, free trade and commerce, and equal justice for each other's citizens.
- It provides a framework for cooperation in economic development, hydropower, education, health and culture.
- Because it is based on mutual respect, it builds trust and goodwill between the peoples, not just the governments.

In my opinion the treaty is one of the most important milestones in Bhutan's modern history: it affirmed our sovereignty while strengthening a friendship with India that continues to be vital for Bhutan's security and development."""),
subj("C3n", "Subjective: law and public health", """For many years the Ministry of Health's Annual Health Bulletin has listed alcohol-related liver disease as the leading cause of death in Bhutan. Alcohol is part of many social and religious occasions, and home-brewed ara is common in villages. Some people want much stricter laws on the sale and use of alcohol, while others say that harsh laws do not work and only create a black market.

Express your views for or against stricter laws to control alcohol in Bhutan.""",
 [("Problem described: alcohol-related liver disease the top cause of death, plus drink-driving, domestic violence, absenteeism, poverty; cultural place of alcohol (ara, offerings, celebrations)", 3),
  ("Arguments for stricter laws: limit hours, outlets and licences, higher taxes, minimum age enforcement, drink-driving penalties, controls on home-brewing for sale; protects health and families", 3),
  ("Arguments against prohibition-style laws: black markets and smuggling (lessons from the tobacco ban), cultural resistance, enforcement difficulties; need for education, treatment and community action", 3),
  ("Clear personal stand and conclusion", 1)],
 """Alcohol is a serious public-health problem in Bhutan. The Annual Health Bulletin has for years shown alcohol-related liver disease as the leading cause of death, and alcohol also contributes to road accidents, domestic violence, absenteeism, poverty and broken families. At the same time, alcohol is deeply woven into Bhutanese culture - ara is offered to guests and deities and served at festivals, weddings and rituals.

Arguments for stricter laws:
1. Lives are at stake: many deaths are preventable, and families lose breadwinners young.
2. Controls work: limiting bar hours and the number of outlets, raising taxes and prices, enforcing the minimum drinking age and punishing drink-driving have reduced harm in many countries.
3. The cost to the free health system is huge, including expensive treatment and referrals abroad.

Arguments against harsh laws:
1. Total bans rarely work. Bhutan's own experience with the tobacco sales ban showed that prohibition creates smuggling and black markets.
2. Home-brewing is widespread and part of tradition, so strict rules are hard to enforce and may be resented.
3. Laws alone do not change behaviour; people also need awareness, alternatives and help for addiction.

My view: I support stricter but sensible regulation rather than prohibition. Bhutan should tighten licensing and opening hours, raise taxes on alcohol, strictly enforce laws on drink-driving and sales to minors, and regulate the commercial sale of home-brew. Alongside this, it should expand awareness programmes, counselling and treatment services, involve religious and community leaders in promoting moderate or alcohol-free celebrations, and support families affected by drinking. This balanced approach can save lives while respecting culture and avoiding the problems of an outright ban.""",
 new_issue="New question replacing Section C Question 3 of the 2011 paper (views for or against the Tobacco Control Act 2010 - out of date: the sales ban was lifted in 2021). Sources: The Bhutanese, 'TB and alcohol-related liver diseases remain top health concerns in Annual Health Bulletin 2024', https://thebhutanese.bt/tb-and-alcohol-related-liver-diseases-remain-top-health-concerns-in-annual-health-bulletin-2024/; Wikipedia, 'Tobacco Control Act of Bhutan 2010', https://en.wikipedia.org/wiki/Tobacco_Control_Act_of_Bhutan_2010"),
subj("C4", "Subjective: employment", """His Majesty the Fourth Druk Gyalpo in His address to the Nation from Mongar on 17th December, 2004 said that 'it is an important responsibility of the Royal Government to ensure that a time does not come when Bhutanese people cannot find employment in their own country. Such a situation must never be allowed to arise.' In your opinion, has the government today succeeded in its responsibility to create employment for the people?""",
 [("Clear opinion (partly succeeded/ not yet succeeded) with evidence: overall unemployment low by international standards, but youth unemployment high and rising; many graduates waiting for civil service jobs; Bhutanese leaving to work abroad (e.g. Australia); foreign workers in construction", 4),
  ("Government efforts acknowledged: employment programmes, skills training (TTIs), overseas employment scheme, start-up loans, cottage and small industry support, hydropower and construction jobs, civil service and private sector growth", 3),
  ("Reasons for gaps and suggestions: mismatch of skills and jobs, preference for white-collar work, small private sector, dependence on hydropower; diversify economy, vocational education, entrepreneurship, dignity of labour; conclusion", 3)],
 """In my opinion, the government has partly succeeded but has not yet fully met the responsibility His Majesty described.

Achievements:
- Bhutan's overall unemployment rate has remained modest by international standards, and the economy has grown through hydropower, construction, tourism and services.
- Successive governments have run employment programmes: skills training in technical institutes, start-up and priority-sector loans, support for cottage and small industries, guaranteed employment and internship schemes, and an overseas employment programme.
- The civil service, state-owned enterprises and private sector have expanded and absorbed many school leavers and graduates.

Shortcomings:
- Youth unemployment remains high, especially among educated young people in towns. Many graduates wait years for civil service or corporate jobs.
- Large numbers of Bhutanese, including skilled workers, have gone abroad - especially to Australia - in search of better pay and opportunities, which suggests that suitable jobs at home are still too few.
- Meanwhile, construction and other sectors depend on foreign workers because Bhutanese avoid manual and technical jobs.
- The private sector is small, and the economy depends heavily on hydropower, which creates few long-term jobs.

What is needed:
1. Diversify the economy - agriculture and agro-processing, tourism, ICT, manufacturing and services.
2. Match education to the job market through vocational and technical education.
3. Support entrepreneurship with credit, mentoring and simpler regulations.
4. Promote the dignity of labour and improve wages and conditions in blue-collar jobs.

His Majesty's warning remains as important today as in 2004; the goal is not yet achieved, but it is achievable with sustained effort from the government, the private sector and young people themselves."""),

mcq("D2", "General knowledge: geography", "Which is the largest archipelago in the world? (geography)", ["The Philippines", "The Maldives", "Indonesia", "Japan"], "c", "Indonesia, with more than 17,000 islands, is the world's largest archipelago (and largest archipelagic state)."),
mcq("D4", "General knowledge: regional organisations", "Which year was designated by the South Asia Association for Regional Cooperation (SAARC) as the SAARC Year of Poverty Eradication?", ["1995", "2005", "2011", "1986"], "a", "The Eighth SAARC Summit in New Delhi (May 1995) declared 1995 the SAARC Year of Poverty Eradication.",
    issues=["Source: UN document A/50/215 (Delhi Declaration of the Eighth SAARC Summit), https://digitallibrary.un.org/record/202360"]),
mcq("D6", "General knowledge: geography", "Which geographical line divides Canada and the United States of America?", ["Maginot Line", "Durand Line", "49th Parallel", "38th Parallel"], "c", "Much of the Canada-US border follows the 49th parallel north; the Durand Line separates Afghanistan and Pakistan and the 38th parallel divided Korea."),
mcq("D7", "General knowledge: awards", "In which year was Mr. Amartya Sen awarded the Nobel Economic Prize?", ["1988", "1998", "2000", "2002"], "b", "Amartya Sen received the economics prize in 1998 for his work on welfare economics."),
mcq("D8", "General knowledge: United Nations", "Mr. Dag Hammarskjold, the second Secretary General of the United Nations was the citizen of which country?", ["Finland", "Denmark", "Austria", "Sweden"], "d", "Dag Hammarskjöld of Sweden was Secretary-General from 1953 until his death in 1961."),
mcq("D9", "General knowledge: international organisations", "In which country is the headquarters of the International Monetary Fund (IMF) located?", ["Switzerland", "Australia", "United States", "France"], "c", "The IMF is headquartered in Washington, D.C., United States, next to the World Bank."),
mcq("D10", "General knowledge: literature", "William Shakespeare was abbreviated or alternatively known as", ["Father of English Poetry", "Grand old man of Britain", "Bard of Avon", "Voltaire"], "c", "Shakespeare, born in Stratford-upon-Avon, is called the Bard of Avon; Chaucer is the Father of English Poetry."),
mcq("D11", "General knowledge: geography", "The highest land point on the earth is Mount Everest. Which is the lowest land point on the earth?", ["Dead Sea", "Caspian Sea", "Red Sea", "Arabian Sea"], "a", "The shore of the Dead Sea, about 430 m below sea level, is the lowest point on land."),
mcq("D12", "General knowledge: Bhutan history", "In which year was the Treaty of Sinchula signed between Bhutan and British India? (Bhutan history)", ["1864", "1865", "1866", "1867"], "b", "The Treaty of Sinchula was signed on 11 November 1865, after the Duar War; Bhutan ceded the Duars for an annual payment."),
mcq("D15", "General knowledge: Bhutan", "2nd June is celebrated as which day in Bhutan", ["Children's Day", "Social Forestry Day", "Anti-Tobacco Day", "Environment Day"], "b", "2 June, the Coronation Day of the Fourth Druk Gyalpo, is observed as Social Forestry Day; World Environment Day is 5 June and World No Tobacco Day 31 May."),
mcq("D16", "General knowledge: Bhutan institutions", "The Gross National Happiness Commission was erstwhile known as", ["Planning Commission", "National Development Commission", "Department of Aid & Debt Management", "Ministry of Planning"], "a", "The Planning Commission was renamed the Gross National Happiness Commission in 2008; in the 2022 reforms its secretariat's work moved to the Ministry of Finance."),
mcq("D17", "General knowledge: Bhutan history", "His Majesty the Fourth Druk Gyalpo issued the Royal Kasho of stepping down from the Golden Throne on (Bhutan history)", ["January 6, 2006", "December 6, 2005", "November 9, 2005", "December 9, 2006"], "d", "On 9 December 2006 the Fourth Druk Gyalpo issued the Kasho handing over the throne to the Crown Prince, Jigme Khesar Namgyel Wangchuck."),
mcq("D18", "General knowledge: Bhutan royal family", "His Majesty the King announced his Royal Wedding to Ashi Jetsun Pema during the 7th Session of the Parliament on", ["21st May 2011", "20th May 2011", "19th May 2011", "18th May 2011"], "b", "His Majesty announced the wedding at the opening of the seventh session of Parliament on 20 May 2011; the wedding took place in Punakha on 13 October 2011.",
    issues=["Source: OneIndia (citing Kuensel), 'Bhutan king to marry commoner in October', https://www.oneindia.com/2011/05/21/bhutanking-to-marry-commoner-inoctober-aid0126.html"]),
mcq("D20", "General knowledge: Constitution of Bhutan", "The annual 'State of the Nation' address to the Parliament of Bhutan is made by", ["The Prime Minister", "His Majesty the King", "The Finance Minister", "The Speaker of the National Assembly"], "a", "Under Article 10(10) of the Constitution, the Prime Minister presents the annual report on the State of the Nation to a joint sitting of Parliament.",
    issues=["Source: National Assembly of Bhutan, 'Prime Minister presents the annual State of the Nation report to the Parliament', https://nab.gov.bt/post/prime-minister-presents-the-annual-state-of-the-nation-report-to-the-parliament"]),

# ---- new questions of the same kind, replacing real MCQs left out (written by Claude; check before publishing)
new_mcq("N1", "General knowledge: geography", "At 8,586 metres, which is the third highest mountain in the world? (geography)", ["Kangchenjunga", "Makalu", "Nanga Parbat", "Jomolhari"], "a",
        "Kangchenjunga (8,586 m) on the Nepal-India (Sikkim) border is third after Everest and K2; Makalu (8,485 m) is fifth and Nanga Parbat (8,126 m) ninth.",
        "New question replacing Section D Question 3 of the 2011 paper ('8,481 m, the fourth highest mountain' - flawed: Makalu is 8,485 m and fifth; the fourth, Lhotse, is not an option). Source: Encyclopaedia Britannica, 'Kanchenjunga', https://www.britannica.com/place/Kanchenjunga"),
new_mcq("N2", "General knowledge: regional organisations", "The Seventeenth SAARC Summit, held in November 2011, took place in which country?", ["India", "The Maldives", "Nepal", "Bangladesh"], "b",
        "The 17th SAARC Summit was held at Addu City, Maldives, on 10-11 November 2011; Bhutan had hosted the 16th Summit in Thimphu in 2010.",
        "New question replacing Section D Question 5 of the 2011 paper (the summit 'will be held' - dated wording). Source: SAARC Secretariat, 'Summits', https://www.saarc-sec.org/index.php/about-saarc/summits"),
new_mcq("N3", "General knowledge: Bhutan sports", "In which year was the Bhutan Olympic Committee founded?", ["1972", "1983", "1991", "2002"], "b",
        "The Bhutan Olympic Committee was founded in 1983 and recognised by the IOC soon after; Bhutan first competed at the Olympics in 1984 (archery). 1972 is the year of its forerunner, the National Sports Association of Bhutan.",
        "New question replacing Section D Question 13 of the 2011 paper (who 'is' the President of the Bhutan Olympic Committee - a current office-holder). Sources: Bhutan Olympic Committee, 'About', https://bhutanolympiccommittee.org/about-2/; Olympedia, 'Bhutan Olympic Committee', https://www.olympedia.org/countries/BHU"),
new_mcq("N4", "General knowledge: Bhutan democracy", "Who was elected the first Chairperson (Thrizin) of the National Council of Bhutan in April 2008?", ["Namgye Penjore", "Sonam Kinga", "Jigme Tshultim", "Chenkyab Dorji"], "a",
        "Dasho Namgye Penjore of Punakha was elected the first NC Chairperson on 29 April 2008; Sonam Kinga succeeded him in 2013, and Jigme Tshultim was the first Speaker of the National Assembly.",
        "New question replacing Section D Question 14 of the 2011 paper ('The Chairperson of the National Council' - out of date). Sources: The Bhutanese, 'A look back at the 2008 NC Elections', https://thebhutanese.bt/a-look-back-at-the-2008-nc-elections/; Wikipedia, 'National Council (Bhutan)', https://en.wikipedia.org/wiki/National_Council_(Bhutan)"),
new_mcq("N5", "General knowledge: Bhutan democracy", "How many National Assembly constituencies (demkhongs) are there in Bhutan? (elections)", ["20", "47", "72", "205"], "b",
        "The National Assembly has 47 members, one from each demkhong; the National Council has 20 elected members, one per dzongkhag, and there are 205 gewogs.",
        "New question replacing Section D Question 19 of the 2011 paper ('How many constituencies are there in Bhutan?' - unclear: 47 National Assembly or 20 National Council constituencies). Source: Election Commission of Bhutan, Delimitation of National Assembly constituencies, https://www.ecb.bt"),
]
