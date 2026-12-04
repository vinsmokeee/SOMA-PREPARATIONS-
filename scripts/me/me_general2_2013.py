"""ME General Paper II (English Language and General Knowledge), BCSE 2013 - real questions (PDF sent by the founder;
exam held 13 October 2013, 11 pages plus the cover sheet, all present). Same layout as the latest (2025) paper: Section A
case study 4 x 10, Section B any 2 of 4 x 10, Section C any 2 of 4 x 10, Section D 20 MCQ x 1 - so no marks were changed
(no re-layout needed). Joins the 2025 bank (pattern from me_general2_2025.py). Stems checked against the live database.

Repeats (left out; the live question keeps the appearance):
('me-general-2', 'The 2020 Summer Olympic and Paralympic Games, held in 2021, were hosted by:', 2013, 'General Paper II 2013 Section D Q1')
('me-general-2', 'The Constitution of the Kingdom of Bhutan was adopted in:', 2013, 'General Paper II 2013 Section D Q9')

Replaced by new questions of the same kind (marked new; facts checked on the web, sources in each item's issues note):
- Section B Q3 (industries that "would develop in Bhutan by 2020" from hydropower revenue - out of date: Vision 2020 has
  ended) -> B3n, the same question without the 2020 deadline.
- Section C Q2 (Penal Code sections 213/214 criminalise homosexuality - out of date: amended by the Penal Code
  (Amendment) Act 2021) -> C2n, the same theme after the 2021 amendment.
- Section C Q4 (Syria: name the "incumbent" President, US strikes 2013 - out of date: the Assad government fell in
  December 2024) -> C4n, a peaceful path for Syria after the civil war.
- Section D Q3 (Alfred Nobel's country - flawed: Sweden is not among the options) -> N1, city where the Nobel Peace Prize
  is awarded.
- Section D Q7 ("incumbent" President of Brazil - out of date) -> N2, first woman President of Brazil, with her years.
- Section D Q8 ("present" UN Resident Coordinator in Bhutan - out of date) -> N3, UNDP headquarters.
- Section D Q12 (game "reinstated" for the 2020 Olympic programme - flawed now: wrestling was kept in September 2013, but
  baseball/softball were also added for Tokyo 2020 in 2016) -> N4, the September 2013 IOC vote.
- Section D Q13 ("new Prime Minister elect" of Australia - out of date) -> N5, the same fact with the 2013 election date.
- Section D Q17 (India's "total" assistance for the 11th FYP - two defensible keys: Rs 45 billion for the plan, or Rs 50
  billion with the Rs 5 billion stimulus package) -> N6, the size of the Economic Stimulus Package.
- Section D Q18 ("the woman judge" in the Supreme Court - out of date) -> N7, first woman Justice of the Supreme Court.
Kept with checks: D4 (Sonam won the 2013 Tour of the Dragon, 7 Sept 2013 - Canadian Cyclist, "Sandra Walter conquers Tour
of the Dragon", https://canadiancyclist.com/news/26670/sandra-walter-conquers-tour-of-the-dragon); D16 ('Thank You Sir'
best film, 12th National Film Festival, May 2013 - BBS, "Film Thank You Sir sweeps maximum awards",
https://www.bbs.bt/film-thank-you-sir-sweeps-maximum-awards); D6 (the stem's "900 million users" is the 2012 figure; the
question asks only the founding year); B1, B2, C1, C3 kept as opinion questions, model answers bring them up to date.
Misprints corrected: 'Columbia' -> Colombia, 'Kyrgzystan' -> Kyrgyzstan, 'Angela Markel' -> Angela Merkel,
'Cheryl Sandberg' -> Sheryl Sandberg, 'John Scully' -> John Sculley, 'Tony Abbot' -> Tony Abbott.
Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, SUBJ, MCQ = "analytical", "long_answer", "descriptive", "mcq"

BATCH = "ME Paper II (General): BCSE 2013, batch 2"
GROUP_TAG = "2013b2"
PAPER = "me-general-2"
SUBJECT = "english-general-knowledge"
MIN_WORDS = 150
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2013 Main Examination, General category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
G = "me-general-2-2013b2-a"

PASSAGE = """Read the article below and answer ALL FOUR questions that follow. All questions carry 10 marks each.

Mimes for Good Governance: The Importance of Culture and Morality in the Fight Against Corruption

In 1993, Antanas Mockus dropped his pants and mooned a crowd of hundreds of students at Bogotá's Universidad Nacional. Two years later, he was elected as the mayor of Bogotá. His notoriously unorthodox methods of problem solving and conflict resolution would bring unprecedented change to a city rank with corruption and violence. By focusing on the culture of corruption that was pervasive amongst its residents, Mockus accomplished in just a few years what none before him had. Between 2005 and 2010 in Kyrgyzstan, efforts to uphold a functioning democracy plagued with corruption led to political and ethnic violence. These two countries, both at war within themselves, fought for good governance in the face of internal conflict with different strategies, and their treatment of the role of society and culture in corruption played a significant role in their ultimate success or failure.

Bogotá, Colombia's capital - the fourth largest city in Latin America and home to over seven million people, is today regarded as one of the most livable cities in Latin America. Conversely, in 1993, it was called the homicide capital of the world and was regarded as one of the worst cities to live in due to its rampant murder, corruption, poverty, and paramilitary activity. Colombia is a functioning democracy, with free elections and press, and Bogotá was no exception. When Antanas Mockus ran for mayor in 1995, he faced a nation with a Corruption Perceptions Index (CPI) of 3.44. He entered a city government where party politics virtually required handouts to party members and personal friends, and supported nepotism. Not only were government funds widely misused, but elected officials, law enforcement and civil servants accepted bribes from drug cartels and paramilitary groups that Colombia had been at war with for years. Paramilitary groups, such as The Revolutionary Armed Forces of Colombia (FARC), undermined good governance in Colombia and especially in Bogotá, as the city was the center of much paramilitary activity and unrest. Although Bogotá has sufficient laws preventing corruption, the general populace and government officials had little regard for them, thus creating a culture that accepted corruption, immoral acts, crime and violence because there were seldom consequences.

Mockus, a Lithuanian immigrant, mathematician, philosopher and former rector at the Universidad Nacional, entered the mayoral race to bring good governance to Bogotá. He ran as an independent, and became the first independent mayor of Bogotá in history. His independence meant that Mockus, instead of engaging in political patronage, could fill his council with well-qualified experts in their fields. Mockus recognized that in Bogotá, there existed disparities between law, culture and morality that could not be remedied with legislation only. Garbage was thrown on the streets because it was morally acceptable. People committed crimes because they would not be punished for them. In Mockus' view public servants, like the traffic police force (which was notoriously corrupt), were vital to uphold morality in society. The traffic police in Bogotá were ineffective and accepted bribes to not record traffic violations. The result was what some called "chaos" in the streets of Bogotá, with 1300 traffic deaths in 1993 alone. Mockus' answer was to fire the 3200-man traffic police force and replace them with mimes in an attempt to change the morality of the citizens of Bogotá. The mime's job was to ridicule those who violated traffic laws - mocking jaywalkers, and pretending to push cars blocking intersections out of the way. In two months the percent of drivers following traffic laws increased from 26% to 75%. The public's fear of ridicule resulted in a culture with better morals that frowned upon not only traffic violators, but lawlessness. Continuing his philosophy of moral over legal incentives in governance, Mockus utilized legislation to create a more moral culture, which helped to reduce homicide rates by 50%, and halted the bribing of government officials and public servants. The new morality code gave meaning to anti-corruption legislation by decreasing citizens' support to paramilitary groups and, thereby, decreased the paramilitary groups' activity in the city, bringing Bogotá closer to peace.

Kyrgyzstan's history is quite different from Colombia's past. Kyrgyzstan is a Central Asian nation of about five million people. Like Colombia, it is a democracy and holds free elections although their fairness has been questionable. Kyrgyzstan possesses a widespread culture of corruption despite anti-corruption legislation, with a CPI in 2005 of 2.3 that hinders effectively dealing with internal conflict. Kyrgyzstan's recent history is marred by conflict between the ethnic Kyrgyz in the north and ethnic Uzbek in the south that approached civil war at times, creating widespread tension that was also partly fuelled by the pervasive corruption. The Kyrgyz people have incited two revolutions to end corruption in the past ten years yet a culture of lawlessness still prevails.

In 2005, the Tulip Revolution in Kyrgyzstan brought down an infamous, corrupt leader, President Askar Akayev. During his fourteen-year rule, he unjustly restricted parliament in an effort to concentrate power in the presidency. Akayev, a leader guilty of nepotism and using government revenue to fund his campaign, was overthrown in the Tulip Revolution by the Kyrgyz, who were enraged after knowing that the election was rigged in Akayev's favour. After ousting Akayev and installing a new and popular interim government led by the new President Kurmanbek Bakiyev, Kyrgyzstan believed it could finally rest with a competent leader and a victory against corruption. On July 23, 2009, after four years of rule, interim President Bakiyev won the presidential election with 85% of the vote. The Organization for Security and Co-operation in Europe deemed the election fixed and revealed to the small Central Asian country that Bakiyev was a leader just as corrupt as his predecessor. The failed election caused Kyrgyzstan's second revolution in the past 10 years, ironically, overthrowing a leader for corrupt practices whom they had initially elected to fight corruption.

Despite violent opposition to corruption in both 2005 and 2010, good governance was not evident in Kyrgyzstan due to a lack of anti-corruption culture and disregard for law. The violent discrimination against ethnic Uzbeks, and lawlessness that pervaded in Kyrgyzstan's southern region in the political turmoil post-election were prime examples of the chaos within the state. Ethnic Kyrgyz and gangs of armed gunmen beat and killed over 300 ethnic Uzbeks, and caused 75,000 Uzbek refugees to flee across the border to Uzbekistan. Although Kyrgyz committed violent acts against Uzbeks, human rights groups reported that Uzbeks far out-numbered Kyrgyz in those charged with the crimes. An attorney defending Uzbek clients said her clients were forced to confess, were never proven guilty, and that judges' decisions were politically motivated. These corrupt practices were supported by much of the Kyrgyz ethnic majority, who yelled insults at the Uzbeks during trials. Even after such opposition to corruption, Kyrgyz committed unlawful acts that supported corrupt practices like unfair trials.

Although the Kyrgyz overthrew both Bakiyev and Akayev for their incompetence in practicing good governance, they themselves disregarded rules, like refraining from bribing police and government officials, and condemning lawlessness. Reforms on corruption in Kyrgyzstan focused on ensuring fair elections through monitoring conducted by the Organization for Security and Co-operation in Europe (OSCE). Small-scale efforts by organizations, like the American Bar Association, launched attempts to reform the culture and educate the masses on their role in fighting corruption. Various reform programs, like The Street Law Program that teaches young women in Kyrgyzstan about their rights and duties under the law, have been implemented in fifty schools across Kyrgyzstan. As of October 2010, despite the reform efforts, Kyrgyzstan's CPI remained unchanged.

The success of Bogotá and Kyrgyzstan in quelling internal conflict has much to do with how the culture of corruption was treated. Kyrgyzstan and Bogotá both had the advantage of a democratic government, which, although corrupt provided the basic mechanisms for change. Such progress may not have been possible in an autocratic society. However, it was the state's treatment of the culture of corruption that played a large factor in deciding their fates. As an example of how cultural norms can overshadow legal incentives, one can look to the records of outstanding parking violations of diplomats who are not required to pay fines for violations. Their only incentive to not park in an illegal spot, then, is that they are morally against it, or it is not within their cultural norm. Indeed, Sudan has 120.6 unpaid violations, which with a score of 1.6, has the second lowest CPI of any country. The three countries with the highest CPIs, Denmark, New Zealand and Singapore respectively, have a total of 3.6 unpaid violations from diplomats combined. The overall trend is that countries with low CPIs tend to have high numbers of unpaid violations.

Mockus created a culture of model citizens concerned with upholding legal authority and good governance, while officials in Kyrgyzstan saw the effects of addressing corruption only through legislation and fair elections. Kyrgyzstan failed to address the sources feeding corruption by ignoring the power of the individual to decide the fate of its country and the integrity of its government. Third parties, like OSCE, while able to aid in surface level corruption failed to change the attitude and behaviour of citizens, a fault that culminated in an ethnic conflict with massive casualties. Corruption in elections and government offices must be addressed but those measures will not be effective if a culture of corruption persists. For nations to combat corruption, they must pay attention to Bogotá and Kyrgyzstan's experiences and have third parties and leaders institute reforms to change the behaviour and morality in their citizens to support and encourage good behaviour. This can be accomplished with the help of third parties, legislation (like Mockus'), or through promotion of good social values in the media. Antanas Mockus said, "...there is a tendency to be dependent on individual leaders. To me, it is important to develop collective leadership. Millions of people contributed to the results that we achieved." For Bogotá and Kyrgyzstan, and for the world, a culture that upholds good morals can create a world of change.

(c) Kathryn Botto, Liberal Arts and Science Academy, Austin, Texas."""


def cs(key, n, q, kp, model):
    return dict(key=key, real=True, type=CS, marks=10, topic="Case study and comprehension", group=G, pos=n,
                stem=PASSAGE + "\n\n" + q, key_points=kp, model=model)


def mcq(key, topic, stem, opts, ans, exp, **kw):
    return dict(key=key, real=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp, **kw)


def new_mcq(key, topic, stem, opts, ans, exp, issue):
    return dict(key=key, new=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp, issues=[issue])


def top(key, topic, stem, kp, model, **kw):
    return dict(key=key, real=not kw.get("new"), type=TOP, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model, **kw)


def subj(key, topic, stem, kp, model, **kw):
    return dict(key=key, real=not kw.get("new"), type=SUBJ, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model, **kw)


Q = [
cs("A1", 1, """Question 1
What kind of political situation was there in Bogotá and Kyrgyzstan in the 1990s? Discuss this as presented by the author in the article. (10 marks)""",
   [("Bogotá: functioning democracy with free elections and press, but rampant murder, corruption, poverty and paramilitary activity ('homicide capital of the world', 1993); CPI 3.44", 3),
    ("Bogotá: party politics built on handouts, patronage and nepotism; officials, police and civil servants bribed by drug cartels and paramilitary groups such as FARC; laws existed but were ignored - a culture that accepted corruption", 2),
    ("Kyrgyzstan: nominal democracy with questionable elections under President Akayev (fourteen-year rule), who restricted parliament, concentrated power, practised nepotism and misused state revenue", 3),
    ("Kyrgyzstan: widespread culture of corruption despite laws, ethnic tension between Kyrgyz north and Uzbek south; conclusion comparing the two", 2)],
   """Bogotá: in the 1990s Colombia was a functioning democracy with free elections and a free press, but Bogotá itself was in crisis. In 1993 it was called the homicide capital of the world and one of the worst cities to live in because of murder, corruption, poverty and paramilitary activity. The national Corruption Perceptions Index stood at only 3.44. City politics ran on handouts to party members and friends, with open nepotism; government funds were misused, and elected officials, police and civil servants took bribes from drug cartels and paramilitary groups such as FARC. Laws against corruption existed, but neither citizens nor officials respected them, so a culture grew in which corruption, crime and violence were accepted because there were seldom consequences.

Kyrgyzstan: through the 1990s and up to 2005 Kyrgyzstan was ruled by President Askar Akayev. Formally it was a democracy with elections, but their fairness was doubtful. During his fourteen-year rule Akayev restricted parliament to concentrate power in the presidency, practised nepotism and used government revenue for his own campaigns. Corruption was widespread despite anti-corruption laws, and tension between the ethnic Kyrgyz in the north and the Uzbeks in the south was building, fuelled partly by corruption.

In short, both places had democratic institutions on paper, but in practice they were dominated by corruption, weak respect for law and internal conflict."""),
cs("A2", 2, """Question 2
The author states "...his (Mockus') notoriously unorthodox methods of problem solving and conflict resolution would bring unprecedented change to a city rank with corruption and violence." Explain and justify how Mockus' methods of problem solving and conflict resolution were notoriously unorthodox and its impact in transforming Bogotá into one of the most livable cities in Latin America. (10 marks)""",
   [("Unorthodox methods explained: an independent mayor who refused patronage and appointed experts; treated corruption as a problem of culture and morality, not only law; fired the 3,200 corrupt traffic police and used mimes to ridicule violators; used public shame/ moral incentives rather than only punishment", 5),
    ("Impact with evidence: drivers obeying traffic laws rose from 26% to 75% in two months; homicide rate cut by 50%; bribery of officials halted; less support for paramilitary groups and less paramilitary activity; a city closer to peace and now one of the most livable", 4),
    ("Justification/ own judgement of why these methods worked", 1)],
   """Mockus' methods were unorthodox because he did not rely only on new laws, police and punishment, which is what governments usually do. He believed Bogotá's real problem was the gap between law, culture and morality: people threw garbage and broke laws because it was socially acceptable and went unpunished.

1. He ran and governed as an independent, the city's first, so he owed nothing to party patrons and could fill his council with qualified experts instead of rewarding supporters.
2. He fired the entire 3,200-strong traffic police force, which was notoriously corrupt, and replaced it with mimes. The mimes mocked jaywalkers and pretended to push cars that blocked intersections. Using humour and public ridicule instead of fines was unheard of in city government.
3. He used moral incentives and social pressure - the fear of being laughed at and the wish to be a good citizen - and used legislation to build a more moral culture rather than merely to punish.

Impact: within two months the share of drivers obeying traffic laws rose from 26% to 75%. People began to frown on lawlessness in general, homicide fell by 50%, the bribing of officials and public servants stopped, and citizens withdrew support from paramilitary groups, reducing their activity. A city once called the murder capital of the world became one of the most livable cities in Latin America.

These methods worked because they changed what people themselves believed was acceptable; once citizens policed each other, laws gained real meaning."""),
cs("A3", 3, """Question 3
Discuss the strategies adopted to quell corruption and other internal conflicts in Bogotá and Kyrgyzstan in the light of its successes in transforming these two places. (10 marks)""",
   [("Bogotá strategies: independent, merit-based administration; changing the culture/ morality of citizens (mimes, ridicule, moral incentives); legislation used to build moral culture; collective leadership", 4),
    ("Bogotá result: success - traffic compliance, homicide down 50%, bribery stopped, paramilitary support fell", 1),
    ("Kyrgyzstan strategies: popular revolutions (Tulip Revolution 2005, 2010) to remove corrupt presidents; anti-corruption laws; OSCE election monitoring; small civic education efforts (American Bar Association, Street Law Program in fifty schools)", 3),
    ("Kyrgyzstan result: failure - new leaders equally corrupt, ethnic violence against Uzbeks, unfair trials, CPI unchanged in 2010; reason: culture of corruption untouched; comparison and conclusion", 2)],
   """Bogotá: Mockus attacked corruption at its roots - the attitudes of ordinary people and public servants.
- He governed as an independent and appointed experts, ending patronage and nepotism in city hall.
- He worked on the culture: corrupt traffic police were replaced by mimes who shamed offenders, and moral incentives were used alongside law.
- He used legislation to support a moral code, so that laws were respected instead of ignored.
- He stressed collective leadership: millions of citizens took part in the change.
These strategies succeeded. Traffic compliance rose from 26% to 75%, homicides fell by half, the bribing of officials stopped, and support for paramilitary groups declined, bringing the city closer to peace.

Kyrgyzstan: the strategies were mainly political and legal.
- Citizens overthrew corrupt leaders through revolutions - Akayev in the 2005 Tulip Revolution and Bakiyev in 2010.
- Anti-corruption laws were passed, and the OSCE monitored elections to make them fair.
- Small programmes, such as the American Bar Association's work and the Street Law Program in fifty schools, tried to educate people about their rights and duties.
These efforts largely failed. Bakiyev proved as corrupt as Akayev, the 2010 turmoil brought ethnic violence in which over 300 Uzbeks were killed and 75,000 fled, trials were unfair, and the CPI did not change.

Conclusion: changing leaders and laws without changing the behaviour and values of citizens did not work in Kyrgyzstan, while Bogotá succeeded because it changed the culture of corruption itself."""),
cs("A4", 4, """Question 4
Do you believe in Mockus' philosophy of fighting corruption by emphasising more on developing a moral culture over legislation? Critically discuss this in the light of interventions initiated by the Anti-Corruption Commission of Bhutan to fight corruption in Bhutan. (10 marks)""",
   [("Clear stand with reasons: moral culture is essential because laws are ignored where corruption is accepted (Bogotá vs Kyrgyzstan); but culture alone is not enough - law, institutions and enforcement are also needed", 3),
    ("ACC interventions on the preventive/ cultural side: public education and awareness, integrity and ethics education in schools and colleges, youth integrity clubs, integrity vetting, asset declaration, gift rules, integrity pacts, corruption risk management in agencies", 3),
    ("ACC interventions on the legal side: Anti-Corruption Act of Bhutan 2011, investigation and prosecution of cases, Office of the Attorney General, courts, whistle-blower protection", 2),
    ("Critical conclusion: Bhutan's values (driglam namzha, karma, GNH) support a moral approach; both must go together; challenges (nepotism, 'small' favours seen as normal)", 2)],
   """I largely agree with Mockus. Laws are only as strong as people's respect for them. Bogotá had enough anti-corruption laws, but because society accepted corruption they were ignored; Kyrgyzstan changed presidents and laws twice and still failed. When people feel ashamed to give or take a bribe, corruption becomes hard even without a policeman watching. However, I would not choose culture over law; the two must work together, because some people will always need the deterrent of punishment.

Bhutan's Anti-Corruption Commission, set up in 2006 and given its present powers under the Anti-Corruption Act of Bhutan 2011, follows this balanced approach.

Building a moral culture (prevention and education):
- Public awareness campaigns, media programmes and integrity education in schools, colleges and the civil service, including youth integrity clubs.
- Asset declaration by public servants, rules on gifts and conflict of interest, integrity vetting before promotions and appointments, and integrity pacts in procurement.
- Helping agencies to identify and manage corruption risks, so that honesty is built into systems.

Enforcing the law:
- Investigating complaints and forwarding cases for prosecution, after which the courts convict offenders and recover assets; whistle-blower protection encourages reporting.

Critical view: Bhutan's Buddhist values, belief in karma and the GNH emphasis on good governance give a strong moral foundation, and Bhutan is consistently rated among the less corrupt countries in Asia. Yet favouritism, nepotism and "small" favours are still often seen as normal. This shows that, as Mockus argued, the deepest change has to come in the culture, while strong laws and an independent ACC make sure that those who ignore the culture still face consequences."""),

top("B1", "Topical issues: democracy and politics", """Theo-Ben Gurirab, the Speaker of the Parliament of Namibia and the then President of the Inter-Parliamentary Union (IPU) made the following comments observing the International Day of Democracy in 2010:
"Politics is a rough game. It's a competitive arena where mistakes are seldom forgiven. Advancement in the political sphere always comes from knowing how to make compromises. Politicians invariably disappoint, because they always achieve less than they promise. Politics is not a panacea for a nation's problems, but it is a necessary ingredient to promote public debate and carry out oversight."
Argue for or refute this statement in the light of the Bhutanese politics you have witnessed and observed since 2008 including the 2013 electoral processes.""",
 [("Clear stand (for or against) with an introduction", 1),
  ("Bhutanese evidence on each part of the statement: competition and harsh judgement (no ruling party re-elected in 2013, 2018, 2023-24); compromise (joint sittings, NA-NC differences); unfulfilled pledges and voter disappointment; politics not a panacea (unemployment, rupee shortage, migration persist)", 6),
  ("Positive role of politics: public debate, opposition and National Council oversight, media, free and fair elections, peaceful transfers of power", 2),
  ("Balanced conclusion", 1)],
 """I largely agree with Gurirab, and Bhutan's democratic experience since 2008 bears him out.

"A rough game where mistakes are seldom forgiven": in 2008 DPT won 45 of 47 seats, yet in 2013 the voters turned to PDP. Since then no ruling party has been re-elected - DNT came to power in 2018 and PDP again in 2024. Bhutanese voters judge governments harshly on issues such as the rupee shortage of 2012, unemployment and the cost of living.

"Advancement comes from compromise": the National Assembly and National Council have often disagreed on bills and budgets, and joint sittings have been needed to settle them. Parties have had to adjust pledges once in office.

"Politicians invariably disappoint": every election brings ambitious promises on jobs, roads, housing and incomes. Limited resources and the need for parliamentary and constitutional approval mean many pledges are only partly delivered, and people feel disappointed.

"Not a panacea, but necessary for debate and oversight": democracy has not solved youth unemployment, rural-urban migration or dependence on hydropower. But it has brought open debate in Parliament and the media, an opposition and a National Council that question the government, constitutional bodies such as the ACC, RAA and ECB that check power, and peaceful transfers of power through free elections, including the 2013 elections.

I would add one qualification: in Bhutan politics is softened by shared loyalty to the Tsa-Wa-Sum and the guidance of His Majesty, so it is less "rough" than in many democracies. Overall, the statement is a realistic description of Bhutan's young democracy."""),
top("B2", "Topical issues: rural-urban migration", """It is reported that the phenomenon of absentee landlordism or Goongtong is becoming more widespread and worrisome. The problem of rural-urban migration is attributed to 'human wildlife conflict, elderly parents going with children to urban areas, youth's reluctance to work in farmlands, lack of opportunities in the villages, and urban employment.'

The present ruling political party launches an ambitious initiative to eliminate the rural-urban migration and seeks your advice to materialize this vision in the next five years of governance. Discuss any five strategies you would advice the Government to adopt with justifications to support your recommendations.""",
 [("Five strategies, each linked to a cause in the question and justified (2 marks each), e.g.: protect crops from wildlife (electric fencing, insurance/ compensation); farm mechanisation, irrigation and markets to make farming profitable for youth; rural jobs and enterprises (agro-processing, cottage industries, eco/ farm tourism, credit); better rural services (roads, electricity, internet, schools, health); land policies to bring fallow land back into use (leasing, cooperatives); decentralised offices and incentives to work in rural areas", 10)],
 """Completely eliminating migration is unrealistic, but the government can make village life attractive enough to slow it sharply. Five strategies:

1. Reduce human-wildlife conflict. Provide solar and electric fencing to every affected chiwog, support community crop guarding and introduce crop and livestock insurance with fair compensation. When farmers do not lose their harvest to wild pigs, monkeys and elephants, they have less reason to abandon their fields.

2. Make farming profitable and modern. Invest in irrigation, farm roads and small machines such as power tillers so that work is less back-breaking; guarantee buy-back or link farmers to markets, schools and hotels; and support commercial and organic farming. Youth will farm if it gives a decent income.

3. Create non-farm opportunities in villages. Give soft loans, training and start-up support for agro-processing, dairy, poultry, weaving, homestays and farm tourism. Cooperatives can help small producers reach markets.

4. Improve rural services. Good roads, reliable electricity, internet, clean water, quality schools and health facilities make it possible for families - including elderly parents - to stay in the village instead of following children to town.

5. Bring gungtong land back into use. Allow absentee owners to lease land to others or to cooperatives, encourage land pooling and group farming, and use incentives so that fallow land is cultivated and houses are maintained.

Together these measures address the causes listed - wildlife, lack of opportunities and the pull of urban jobs - and would steadily reduce rural-urban migration within five years."""),
top("B3n", "Topical issues: hydropower and green industry", """Bhutan's low-cost, clean hydropower and the revenue it earns from electricity exports are expected to help the country build a wide range of clean industries and high-technology enterprises.

Critically discuss any five different kinds of eco-friendly industries and high-technology enterprises that Bhutan could develop with its hydropower energy and export revenues.""",
 [("Five kinds of industry/ enterprise, each explained with how hydropower helps (about 1.5 marks each), e.g.: data centres and digital/ IT services; green hydrogen or other clean-energy manufacturing; electric vehicles and clean transport; agro- and food processing (organic brands); knowledge, education and health services; clean manufacturing such as pharmaceuticals from local herbs; eco-tourism and wellness", 8),
  ("Critical points: limits - small market, skills shortage, high transport costs, need for investment and environmental safeguards; dry-season power shortages; benefits must create jobs for Bhutanese", 2)],
 """Bhutan's hydropower is renewable, relatively cheap and earns valuable foreign exchange. Used wisely, it can support many clean industries.

1. Data centres and digital services. Data centres need large amounts of reliable, green electricity and cool air - both of which Bhutan has. Software development, IT-enabled services and digital start-ups can grow alongside them and employ educated youth.

2. Green hydrogen and clean-energy products. Surplus hydropower can split water into hydrogen, a clean fuel for transport and industry, and can support the manufacture of products such as batteries or components for the clean-energy sector.

3. Electric transport. Cheap electricity makes electric buses, taxis and private vehicles economical, cutting fuel imports. Assembly, servicing and charging networks can create local businesses.

4. Agro-processing and organic products. Electricity powers cold storage, drying and packaging of fruit, vegetables, dairy and herbs, adding value to farm produce under a "Brand Bhutan" organic label.

5. Knowledge and wellness industries. Revenues can build quality universities, research centres, hospitals and wellness tourism that attract students, patients and visitors without heavy pollution.

Critically, these opportunities are not automatic. Bhutan has a small domestic market, high transport costs to the sea, a shortage of technical skills and limited capital, and power supply falls in the dry winter months. Industries must not damage the environment, as some older power-intensive factories have done, and they must create jobs for Bhutanese rather than only for foreign workers. With careful planning, skills training and investment-friendly policies, hydropower can turn into a broad, green and modern economy.""",
 new=True, issues=["New question replacing Section B Question 3 of the 2013 paper, which asked what 'would develop in Bhutan by 2020' under Vision 2020 - out of date. Written by Claude; general facts only (Bhutan's hydropower exports and clean-energy plans), check before publishing."]),
top("B4", "Topical issues: youth and leadership", """His Majesty, King Jigme Khesar Namgyal Wangchuck in his Royal Address to the Nation, on the National Day in 2007 said:

"I have always believed that a nation's future is mirrored in the quality of her youth and that it is the government's sacred duty to provide a good education and a conducive environment for young people to become strong, capable leaders for the future."

In the context of this statement, what kind of individual responsibility should the Bhutanese youth take at their own personal level to support the Royal Government's vision of building them into strong and capable leaders?""",
 [("Responsibilities explained (about 2 marks each, any five): study seriously and keep learning (skills, reading, technology); discipline, integrity and good values (driglam namzha, avoid substance abuse and crime); dignity of labour - accept all kinds of work, entrepreneurship; volunteering and community service (De-suung, clubs); civic responsibility - vote, know the Constitution, protect environment; physical and mental health; loyalty to Tsa-Wa-Sum", 8),
  ("Link to the Royal vision and conclusion", 2)],
 """His Majesty's words place a duty on the government, but leadership cannot be given; young people must also build it in themselves. At a personal level Bhutanese youth should:

1. Make the most of education. Study seriously, read widely, learn practical and digital skills, and keep learning after school. The government provides free education; using it well is the youth's part.

2. Build character and integrity. Strong leaders are honest, disciplined and respectful. Youth should follow driglam namzha, respect elders and stay away from drugs, alcohol abuse, violence and crime.

3. Value all work. Instead of waiting for white-collar jobs, youth should respect manual and technical work, take up farming or business, and be willing to start small. Self-reliance is the first step to leading others.

4. Serve the community. Volunteering through De-suung, scouts, clubs and community projects teaches teamwork, compassion and responsibility - qualities every leader needs.

5. Be responsible citizens. Know the Constitution, vote in elections, take part in public debate responsibly, protect the environment and use social media wisely.

6. Look after health. Regular exercise, healthy habits and care for mental health give the energy and balance needed to lead.

7. Stay loyal to the Tsa-Wa-Sum. Whatever their profession, young people should put the interests of King, country and people above personal gain.

If each young person takes these responsibilities, the government's investment in education will produce exactly what His Majesty envisioned: strong, capable leaders for Bhutan's future."""),

subj("C1", "Subjective: women in politics", """The participation of women in politics is still negligible in Bhutan. The first parliamentary democracy in Bhutan saw only 10 women members as against 62 men in the parliament. The women's representation in the parliament has decreased to 5 against 68 in the present government.

Suggest any FIVE interventions that Bhutan as a nation can take to encourage women to be politically active and also to eliminate any gender stereotypes and beliefs that adversely affect women's performance in politics.""",
 [("Five interventions, each explained (about 2 marks each), e.g.: leadership and political training/ mentoring for women; awareness campaigns and media to change stereotypes; parties nominating more women, possibly temporary quotas or incentives; support for candidates (campaign finance, childcare, flexible family support); gender education in schools and families; encouraging women in local government as a stepping stone; reviewing qualification rules that keep women out; role models", 10)],
 """Women make up about half of Bhutan's population and voters, yet they remain a small minority in Parliament - and the numbers have stayed low in later elections too. Five interventions:

1. Change attitudes through awareness. Many people still believe politics is "a man's job" or that a woman's place is at home. Media campaigns, radio and TV programmes, and community discussions should show women as capable leaders and challenge such stereotypes.

2. Build women's leadership skills. Training, mentoring and exposure visits - run by the Election Commission, NCWC, civil society organisations and parties - can give women confidence in public speaking, campaigning and policy.

3. Parties should field more women. Parties can set voluntary targets for women candidates, place them in winnable constituencies and give them party support. A temporary quota could be debated if voluntary steps do not work.

4. Remove practical barriers. Women carry most household and childcare duties and often have less money for campaigns. Support such as campaign funding, childcare and family-friendly sitting hours would make politics possible for more women.

5. Start at the grassroots. Encourage women to stand as tshogpas, mangmis and gups; local government experience builds a pipeline of women for national politics.

In the long run, gender equality in schools and families, and visible role models - women ministers, judges, Dzongdags and MPs - will show girls that politics is open to them, improving both the quantity and the quality of women's participation."""),
subj("C2n", "Subjective: law, society and rights", """In February 2021 the Penal Code (Amendment) Act of Bhutan came into force. It amended the old sections 213 and 214 so that homosexual relations between consenting adults are no longer a criminal offence.

What is your personal opinion of this change? Discuss how Bhutanese society can ensure that lesbian, gay, bisexual and transgender (LGBT) people are treated with dignity and without discrimination.""",
 [("Clear personal opinion on the amendment with reasons (e.g. equality and non-discrimination under the Constitution, privacy, compassion, the old law was rarely used but stigmatised)", 4),
  ("Ways society can ensure dignity: awareness and education, sensitisation of health workers, police and teachers, family and school support, anti-bullying, access to health services, role of media, religious values of compassion", 4),
  ("Balanced points: respecting different views, gradual social change; conclusion", 2)],
 """In my opinion the 2021 amendment was the right decision. Article 7 of the Constitution guarantees equal protection of the law and the right to privacy, and Article 15 forbids discrimination. A law that treated people as criminals for a private relationship between consenting adults did not fit these values. The old provisions were rarely enforced, but they still made LGBT Bhutanese feel afraid, ashamed and reluctant to seek health care or report abuse. The amendment, passed by a large majority of both houses in a joint sitting in December 2020 and granted assent in 2021, shows that Bhutan's Parliament chose compassion and equality.

How society can ensure dignity:
1. Awareness and education: honest public discussion, media stories and school lessons on diversity can reduce prejudice and myths.
2. Sensitising service providers: training for health workers, police, teachers and counsellors so that LGBT people are served respectfully and confidentially.
3. Support from families and schools: anti-bullying policies, counselling and acceptance at home protect young people from depression and self-harm.
4. Equal treatment at work and in services: no one should lose a job, a house or a service because of their identity.
5. Drawing on Buddhist values: compassion, non-harm and respect for all sentient beings support kindness rather than rejection.

People hold different personal and religious views, and social change takes time. But a GNH society that values the well-being of every citizen should make sure that no Bhutanese is excluded or humiliated because of who they are.""",
 new=True, issues=["New question replacing Section C Question 2 of the 2013 paper, which said sections 213 and 214 of the Penal Code criminalise homosexuality - out of date. Source: Human Dignity Trust, 'King's assent leads Himalayan nation of Bhutan to become latest country to decriminalise same-sex activity', https://humandignitytrust.org/news/kings-assent-leads-himalayan-nation-of-bhutan-to-become-latest-country-to-decriminalise-same-sex-activity (law in force 17 Feb 2021; joint sitting vote 10 Dec 2020)."]),
subj("C3", "Subjective: Brand Bhutan and self-reliance", """The Economic Development Policy of the Royal Government of Bhutan has identified a broad range of economic opportunities, which will be based on developing the "Brand Bhutan" in natural resources, tourism, culture, handicrafts, textiles, and agro produce.

Suggest how these "Brand Bhutan" can be developed and promoted not just in the local Bhutanese market but more so in the market overseas as one of the many strategies for achieving economic self-reliance by 2020.""",
 [("Developing the brand: quality standards, certification (organic, geographical indications, Bhutan trademark/ 'Made in Bhutan' label), authenticity and sustainability as the brand promise; value addition and packaging; support to producers and cooperatives", 4),
  ("Promoting overseas: trade fairs, embassies and missions, e-commerce and social media, tourism as a showcase, partnerships with international retailers, regional markets (India, Bangladesh, Thailand) and trade agreements, airport and tourist outlets", 4),
  ("Link to self-reliance (exports, jobs, less dependence on hydropower and aid) and note that the target goes beyond 2020", 2)],
 """"Brand Bhutan" rests on what makes Bhutan unique: a pristine environment, a living culture, GNH values and high-value, low-volume tourism. To turn this image into income:

Developing the brand:
1. Set and protect standards. Products sold as Bhutanese must be genuinely local and of high quality. Organic certification, geographical indications (for example for red rice, Bhutanese textiles or cordyceps) and a protected "Made in Bhutan" mark prevent cheap imitations.
2. Add value. Instead of exporting raw produce, process and package it - jams, juices, teas, essential oils, incense, woven goods and designer textiles - with attractive packaging that tells the story behind the product.
3. Support producers. Training, credit and cooperatives help farmers, weavers and craftspeople produce enough, on time and to a consistent standard.

Promoting it overseas:
1. Use trade fairs, Bhutan's embassies and missions and international exhibitions to introduce products to buyers.
2. Sell online through e-commerce platforms and social media, which let small producers reach customers anywhere.
3. Use tourism as a showroom: visitors who taste and buy Bhutanese products become buyers abroad, especially if products are available in hotels and at the airport.
4. Build partnerships with retailers and target nearby markets such as India, Bangladesh and Thailand, using trade agreements to reduce duties.

A strong Brand Bhutan increases exports, creates jobs in rural areas and reduces dependence on hydropower and aid. The 2020 deadline of Vision 2020 has passed, but economic self-reliance remains a national goal, so building Brand Bhutan is still as relevant as ever."""),
subj("C4n", "Subjective: international affairs", """Syria suffered a brutal civil war from 2011, in which hundreds of thousands of people died, millions became refugees, and chemical weapons were used against civilians. In December 2024 the government of President Bashar al-Assad fell and he fled the country.

Discuss who should help Syria and what should be done to bring lasting peace and recovery to the country without further military action.""",
 [("Who should help: the United Nations (Security Council, special envoy, UN agencies such as UNHCR, WFP, UNDP), regional neighbours and the Arab League, major powers with influence (US, Russia, Turkey, Iran, EU), humanitarian organisations, and above all the Syrian people themselves", 4),
  ("What should be done peacefully: inclusive political dialogue and a new constitution with free elections; protection of minorities; humanitarian aid and reconstruction; safe, voluntary return of refugees; removal of remaining chemical weapons; justice and reconciliation; lifting sanctions in step with reforms", 4),
  ("Reasoned conclusion (lessons on why military action alone failed)", 2)],
 """After more than a decade of war, Syria's future depends on rebuilding trust and institutions rather than on more fighting.

Who should help:
1. The Syrian people. Lasting peace must be owned by Syrians of all communities - Sunni Arabs, Alawites, Kurds, Christians, Druze and others.
2. The United Nations. The Security Council and the UN special envoy can support a political transition, while agencies such as UNHCR, WFP, UNICEF and UNDP provide food, shelter, health care and reconstruction support.
3. Regional states and the Arab League. Neighbours such as Turkey, Jordan, Lebanon and Iraq host refugees and share borders; their cooperation is essential to stop arms flows and support returns.
4. Major powers. The United States, Russia, the European Union and Iran, which backed different sides, should use their influence to support a peaceful settlement instead of new conflict.

What should be done:
1. Hold an inclusive national dialogue leading to a new constitution and free, fair elections under international observation.
2. Protect minorities and human rights so that no group fears revenge.
3. Provide large-scale humanitarian aid and rebuild homes, hospitals, schools, water and power.
4. Help refugees and displaced people return voluntarily and safely.
5. Destroy any remaining chemical weapons under international supervision.
6. Establish justice for war crimes alongside reconciliation, and ease sanctions step by step as reforms take place.

The war showed that bombing and armed intervention by outside powers prolonged suffering. Dialogue, aid and fair institutions offer Syria its best chance of peace.""",
 new=True, issues=["New question replacing Section C Question 4 of the 2013 paper ('name the Syrian President', US strikes in 2013 - out of date). Source: Wikipedia, 'Fall of the Assad regime' (8 December 2024), https://en.wikipedia.org/wiki/Fall_of_the_Assad_regime"]),

mcq("D2", "General knowledge: sports", "Who were the finalists of the 2013 US Open Women Tennis?", ["Martina Hingis and Serena Williams", "Maria Sharapova and Li Na", "Victoria Azarenka and Serena Williams", "Venus Williams and Anna Ivanovic"], "c", "Serena Williams beat Victoria Azarenka in the 2013 US Open women's final, as she had in 2012."),
mcq("D4", "General knowledge: Bhutan sports", "The winner of the 2013 Tour of the Dragon, a one-day Bicycle Race in Bhutan was:", ["Sonam", "Sonam Tashi", "Sonam Wangdi", "Sonam Tobgay"], "a", "A Bhutanese rider known simply as Sonam won the 268 km Bumthang-Thimphu race on 7 September 2013, defending his 2012 title.",
    issues=["Source: Canadian Cyclist, 'Sandra Walter conquers Tour of the Dragon', https://canadiancyclist.com/news/26670/sandra-walter-conquers-tour-of-the-dragon"]),
mcq("D5", "General knowledge: literature", "The Nobel Prize in Literature for 2012 was awarded to:", ["Tomas Tranströmer", "Mario Vargas Llosa", "Mo Yan", "Sir John B. Gurdon"], "c", "Chinese writer Mo Yan won the 2012 Literature prize; Tranströmer won in 2011, Vargas Llosa in 2010, and Gurdon shared the 2012 Medicine prize."),
mcq("D6", "General knowledge: technology", "\"Facebook,\" which is the world's largest social network with over 900 million users was founded by Mark Zuckerberg in:", ["2003", "2004", "2005", "2001"], "b", "Facebook was launched by Mark Zuckerberg and fellow Harvard students in February 2004. (The 900 million figure is from 2012; it now has about 3 billion users.)"),
mcq("D10", "General knowledge: literature", "Who is the author of the allegorical novel \"Animal Farm\"?", ["Robert Frost", "George Bernard Shaw", "J. K Rowling", "George Orwell"], "d", "George Orwell published 'Animal Farm', an allegory of the Russian Revolution and Stalinism, in 1945."),
mcq("D11", "General knowledge: science", "It is the scientific field that investigates how landforms are formed on Earth and other planets:", ["Geography", "Etymology", "Seismology", "Geomorphology"], "d", "Geomorphology studies the origin and evolution of landforms; seismology studies earthquakes and etymology the origin of words."),
mcq("D14", "General knowledge: Constitution of Bhutan", "Which article of the Constitution of the Kingdom of Bhutan deals with the Royal Civil Service Commission?", ["Article 26", "Article 16", "Article 25", "Article 10"], "a", "Article 26 covers the Royal Civil Service Commission; Article 25 is the Royal Audit Authority, Article 10 Parliament and Article 16 Public Campaign Financing."),
mcq("D15", "General knowledge: technology", "This person was the co-founder, chairman, and CEO of Apple Computers Inc. and died in 2011. Who was he?", ["Steve Jobs", "Sheryl Sandberg", "John Sculley", "Michael S. Dell"], "a", "Steve Jobs co-founded Apple in 1976 and died on 5 October 2011; Sculley was an earlier Apple CEO, Dell founded Dell and Sandberg was Facebook's COO."),
mcq("D16", "General knowledge: Bhutan culture", "Which of the following films won the Best Film Award in the 12th National Film Festival held in May 2013?", ["Poenlop Agay Haap", "Jarim Sarim Yeshey Tshogyel", "Thank You Sir", "Gyelsey"], "c", "'Thank You Sir' swept the 12th National Film Awards in May 2013, winning 12 of 29 awards including best film, best director and best actor.",
    issues=["Source: BBS, 'Film Thank You Sir sweeps maximum awards' (May 2013), https://www.bbs.bt/film-thank-you-sir-sweeps-maximum-awards - the 'best film' line was seen in a search summary; confirm against the article."]),
mcq("D19", "General knowledge: international days", "The International Day of Democracy is observed on:", ["December 1", "September 15", "June 5", "August 12"], "b", "The UN General Assembly set 15 September as the International Day of Democracy in 2007; 1 December is World AIDS Day, 5 June World Environment Day and 12 August International Youth Day."),
mcq("D20", "General knowledge: science", "Which of the following scientists said \"There is no heaven; it's a fairy story\" for people afraid of death?", ["Albert Einstein", "Galileo", "Thomas Edison", "Stephen Hawking"], "d", "Stephen Hawking said this in an interview with The Guardian in May 2011, describing heaven as a fairy story for people afraid of the dark."),

# ---- new questions of the same kind, replacing real MCQs left out (written by Claude; check before publishing)
new_mcq("N1", "General knowledge: awards", "The Nobel Peace Prize, founded under the will of Alfred Nobel, is presented every year in which city?", ["Stockholm", "Oslo", "Geneva", "Copenhagen"], "b",
        "The Peace Prize is awarded in Oslo, Norway, on 10 December; the other Nobel Prizes are presented in Stockholm, Sweden - Nobel's home country.",
        "New question replacing Section D Question 3 of the 2013 paper (Alfred Nobel's country - Sweden was not among the options). Source: NobelPrize.org, 'Nobel Prize award ceremonies', https://www.nobelprize.org/ceremonies/"),
new_mcq("N2", "General knowledge: world politics", "Who was the first woman to hold the office of President of Brazil (2011-2016)?", ["Dilma Rousseff", "Cristina Fernández de Kirchner", "Michelle Bachelet", "Angela Merkel"], "a",
        "Dilma Rousseff was Brazil's first woman President from January 2011 until her impeachment in 2016; Kirchner led Argentina, Bachelet Chile and Merkel Germany.",
        "New question replacing Section D Question 7 of the 2013 paper ('the incumbent President of Brazil' - out of date). Source: Encyclopaedia Britannica, 'Dilma Rousseff', https://www.britannica.com/biography/Dilma-Rousseff"),
new_mcq("N3", "General knowledge: United Nations", "The headquarters of the United Nations Development Programme (UNDP), which works in Bhutan through the UN country team, is located in:", ["Geneva", "Vienna", "New York", "Nairobi"], "c",
        "UNDP is headquartered in New York; Geneva hosts many other UN bodies, Vienna the IAEA and Nairobi UNEP.",
        "New question replacing Section D Question 8 of the 2013 paper ('the present UN Resident Coordinator in Bhutan' - out of date). Source: UNDP, 'About us', https://www.undp.org/about-us"),
new_mcq("N4", "General knowledge: sports", "In September 2013 the International Olympic Committee, meeting in Buenos Aires, voted to include which sport in the 2020 and 2024 Olympic programmes after it had been dropped earlier that year?", ["Squash", "Wrestling", "Baseball/softball", "Basketball"], "b",
        "On 8 September 2013 the IOC chose wrestling over baseball/softball and squash; baseball/softball was later added to Tokyo 2020 as an extra sport in 2016.",
        "New question replacing Section D Question 12 of the 2013 paper ('reinstated for the 2020 Olympic Program' - now ambiguous because baseball/softball was also added for Tokyo 2020 in 2016). Source: Olympics.com, 'Wrestling added to Olympic programme for 2020 and 2024', https://olympics.com/ioc/news/wrestling-added-to-olympic-programme-for-2020-and-2024"),
new_mcq("N5", "General knowledge: world politics", "Who became Prime Minister of Australia after leading the Liberal-National Coalition to victory in the federal election of 7 September 2013?", ["John Howard", "Julia Gillard", "Tony Abbott", "Kevin Rudd"], "c",
        "Tony Abbott defeated Kevin Rudd's Labor government in September 2013 and served until September 2015.",
        "New question replacing Section D Question 13 of the 2013 paper ('the new Prime Minister elect of Australia' - out of date). Source: Parliament of Australia, 'Prime Ministers of Australia', https://www.aph.gov.au/About_Parliament/Parliamentary_Departments/Parliamentary_Library/Parliamentary_Handbook/Prime_Ministers"),
new_mcq("N6", "General knowledge: Bhutan-India relations", "In 2013 India committed Rs 45 billion for Bhutan's 11th Five Year Plan. How much did it provide in addition as an Economic Stimulus Package?", ["Rs 1 billion", "Rs 5 billion", "Rs 10 billion", "Rs 15 billion"], "b",
        "India agreed to Rs 45 billion (Rs 4,500 crore) for the 11th Plan (2013-2018) and a further Rs 5 billion (Rs 500 crore) Economic Stimulus Package.",
        "New question replacing Section D Question 17 of the 2013 paper (India's 'total' assistance for the 11th FYP - Rs 45 billion or Rs 50 billion could both be argued). Source: Business Standard (PTI), 'India announces Rs 5,000 crore for Bhutan', https://www.business-standard.com/article/pti-stories/india-announces-rs-5-000-crore-for-bhutan-113083100651_1.html"),
new_mcq("N7", "General knowledge: Bhutan people", "Who became the first woman Justice of the Supreme Court of Bhutan in 2012?", ["Neten Zangmo", "Tashi Chhozom", "Ngawang Pem", "Tashi Wangmo"], "b",
        "Dasho Tashi Chhozom was appointed to the Supreme Court on 3 August 2012 and served until 2022; Ngawang Pem was the first woman Dzongdag and Neten Zangmo the first ACC chairperson.",
        "New question replacing Section D Question 18 of the 2013 paper ('the woman judge in the Royal Supreme Court' - present tense, out of date). Source: Parliament of Bhutan, 'Hon'ble Tashi Chhozom', https://parliament.bt/honble-tashi-chhozom; Wikipedia, 'Tashi Chhozom', https://en.wikipedia.org/wiki/Tashi_Chhozom"),
]
