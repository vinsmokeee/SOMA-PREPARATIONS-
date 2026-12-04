"""ME General Paper II (English Language and General Knowledge), BCSE 2015 - real questions (PDF sent by the founder;
exam held 10 October 2015, 11 pages, all present). Same layout as the latest (2025) paper: Section A case study 4 x 10,
Section B any 2 of 4 x 10, Section C any 2 of 4 x 10, Section D 20 MCQ x 1 - so no marks were changed (no re-layout
needed). Joins the 2025 bank (pattern from me_general2_2025.py). No question repeats one already in the bank or in
me_general2_2018.py / me_general2_2016.py (stems checked).

Figure: Section D Q18 keeps the painting from the paper (Edvard Munch, 'The Scream', c. 1893 - public domain), cropped
from page 10 to /papers/me/gen2-2015-munch-painting.png.
Replaced by a new question of the same kind (marked new; facts checked on the web, source in the item's issues note):
- Section D Q17 ("the current Guinness record" for trees planted by a team of 100 in an hour - a record that can change)
  -> N1, the same record with its date (Bhutan, 2 June 2015, 49,672 trees).
D9 is word for word the same as a B.Ed Paper III question, so it carries the tag "(word meaning)".
Misprint corrected: D13 'Gammy' -> Grammy. Checked and kept: D14 (Ludrong Memorial Garden inaugurated 21 May 2015 - BBS),
D19 (Ngawang Pem, first woman Dzongdag, Tsirang 2012 - BBS), D20 ('Excellence in Service' - RCSC publications), D10
(7.8 magnitude, USGS moment magnitude; the paper says 'Richter scale').
Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, SUBJ, MCQ = "analytical", "long_answer", "descriptive", "mcq"

BATCH = "ME Paper II (General): BCSE 2015, batch 2"
GROUP_TAG = "2015b2"
PAPER = "me-general-2"
SUBJECT = "english-general-knowledge"
MIN_WORDS = 150
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2015 Main Examination, General category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
G = "me-general-2-2015b2-a"

PASSAGE = """Read the article below and answer ALL FOUR questions that follow.

International Relations and contemporary World Issues

By Fulvio Attina, International Relations, volume II. (c) Encyclopedia of Life Support Systems (EOLSS)

A generic way of understanding globalization is to consider it as a process of creation of a worldwide system in which no event, process or important action remains circumscribed within the geographic area in which it was born. In the same way, events, processes and actions of the global level have an impact, either deliberately or involuntarily, on all the local levels. However, the predominant image of globalization is constructed on the basis of the second meaning - namely, the impact of the global on the local - because we are instinctively led to assume that the subjects which are in a privileged position in the global system are by nature stronger than the local. Therefore, the term globalization is considered the synonym of homogenization, uniformization and also westernization or Americanization. This image generates negative attitudes in relation to globalization because it becomes the synonym of the leveling of the social world. Against this vision, there is a more balanced vision according to which the global system and the local systems have their own origins and determinant factors and are the object of the same material and ideological factors that produce their existence and complementarities. The same material and ideological causes that accelerate the process of globalization produce the process of individualization because the single subject - the individual (man/woman, microgroup, region, nation, state, culture, civilization) - is enabled by material factors and legitimated by ideological factors to promote its own autonomy and self-organization. Uniformity in the globalized world is confronted with a high number of opportunities to move and communicate. Individuals can use these opportunities to defend and promote their rights and identities. Uniformity is, therefore, accompanied by singularity, discontinuity, decentralization and other characteristics of the present world which are synthetically named as factors of fragmentation to emphasize the hostile reaction and barriers that individuals create against the uniformization. Inevitably the reaffirmation of individuality goes hand in hand with context and competition but also with emulation and the coming together of the individuals in the global system.

The material factors of globalization - i.e. the technical advancements in transportation, communication and economy - have evolved in leaps and bounds in human history. The last leaps and bounds have been the first, second, third and today the fourth industrial revolution, the electronic revolution. Since the French Revolution, the ideological factors of the globalization process (i.e. the spreading of human and people rights) have also evolved in leaps and bounds. These material and ideological factors have an effect in the world as a whole and also within the single country. They have generated the expansion of a world-wide economic market. They have created the same demands to face the same problems (environmental, social, etc.) with political decisions.

Globalization and International Politics

The long process of globalization has been strictly associated with processes taking place in the international political system. Clark (1997: 24-26) highlighted five explanations of the dependence of globalization upon international politics. The first explanation interprets globalization as "an expansion of Europe" and its most powerful states. The political unification of the world is the product of the exportation of the rules and institutions of the European states system to the whole planet. Bull and Watson (1984) have produced a wide-ranging presentation of this process of expansion of the European international society to the rest of the world and of the transformations undergone by the Asian, American and African systems in their adaptation to European expansion. Others - like Jones (1981) - have examined the reasons behind the "European miracle", i.e. the reasons why Europe has the upper hand over the other parts of the world when Europe and the other parts of the world have entered more intensively into relations among themselves, i.e. at the beginning of the modern age. The second school relates the globalization process to the fluctuation of international power. Confronted with recession and politico-economic crisis, the great powers have tried to regain international power by extending their competition to the rest of the world. The third school also interprets globalization in harmony with the logic of international power. However, it adopts the hegemonic theory rather than the theory of the balance of power. A hegemonic power created the global system taking the role of the basic provider of security in long distance relations and flows (Gilpin, 1981; Modelski, 1987). Milward (1992) presents the fourth international politics explanation of the globalization process. According to him, the contemporary international process of integration in a single world-wide economy is the result of the strategy of the nation state to keep its role as the principal political system. The fifth way to interpret the dependence of globalization upon international politics is that of Cox (1987; 1992) and Chase-Dunn (1989). The organization of the world-wide economy is guided by the forces of the market but it is never isolated from the action of the governments. On the contrary, it is supported by the military action of the states every time the great powers recognize the need to keep it forcefully in favor of their own internal economic interests.

The causal effects of international politics on the globalization process exclude neither globalization's retroactive effects on international politics nor the causal effects on globalization exercised by other factors and actors. The evolutionary explanation of the institutional change of international politics (Modelski 1987; 1990) has the merit of bringing into attention the collusion of different factors (i.e. the co-evolution of economy, politics and culture) and the synchronization of these co-evolutions that are the determinant factor of the globalization process.

These connections and synchronizations, in turn, depend on the compression of time and space that the technological progress has brought about in our era. The instantaneousness of communication and the rapidity of transportation at low costs - thanks to the progress of the applied science - have created that compression that is at the basis of the globalization process in different areas like economy, politics and culture. In the economy this means the integration of financial markets and industrial production, on a world-wide scale, of small and large companies. In politics, the compression of time and space has produced the interdependence of national legislations and policies and has deeply changed the decision-making process of the states. This means especially the transference of competences from the traditional national institutions like parliaments to new national institutions like public authorities which are able to respond more quickly to the changes produced by international interdependence. The compression of time and space has induced also the transference of governmental competences and power from the national level to the supranational level as exemplified, more than anything else, by the case of the European Union.

A "democratization effect" of globalization belongs also to the area of politics even if only in the sense of the incapacity of the dictatorial regimes to prevent, as they did in the past, the visibility of their conduct and the penetration of external help to those suffering persecution. It is this weakness of contemporary dictatorships that creates windows of opportunity to manage the problems of human rights and democracy. In culture, the compression of time and space spreads ideas instantaneously and determines inclusions (like immigration) that have inevitable consequences on the interpretation of the world and the ways of dealing with individual and collective life.

These effects of the technological progress on societies are not uniformly distributed. What is important, however, is the fact that this compression of time and space generates problems that are not contained within isolated areas. They are problems that need solutions at the global level. Globalization, in other words, necessitates institutions and capacities of global government."""


def cs(key, n, q, kp, model):
    return dict(key=key, real=True, type=CS, marks=10, topic="Case study and comprehension", group=G, pos=n,
                stem=PASSAGE + "\n\n" + q, key_points=kp, model=model)


def mcq(key, topic, stem, opts, ans, exp, **kw):
    return dict(key=key, real=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp, **kw)


def top(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=TOP, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)


def subj(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=SUBJ, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)


Q = [
cs("A1", 1, """Question 1
How, according to Fulvio Attina, is the concept of globalization generally misconstrued? What impact does this have on reactions to 'globalization'? (10 marks)""",
   [("Two meanings of globalization: local events having worldwide effect, and global events affecting all local levels", 2),
    ("The misconception: the predominant image rests only on the second meaning (global acting on the local) because the globally privileged are assumed to be stronger; so globalization is equated with homogenization, uniformization, westernization/ Americanization", 4),
    ("Impact: negative attitudes - seen as levelling of the social world; hostile reactions and barriers, 'fragmentation'; the author offers a more balanced view (global and local complementary; individualization)", 4)],
   """Attina defines globalization as a two-way process: no important local event stays confined to the place where it began, and global events affect all local levels. The common understanding is mistaken because it takes only the second meaning - the impact of the global on the local. We instinctively assume that the actors who hold privileged positions in the global system are by nature stronger than local ones. As a result, globalization is treated as a synonym for homogenization and uniformization - the making of everything the same - and even for westernization or Americanization.

Impact on reactions: this one-sided image produces negative attitudes. People see globalization as the "levelling of the social world" - the loss of their own cultures, languages and identities under a single dominant model. The reaction is hostility: individuals, groups, regions and nations raise barriers against uniformization, which the author calls factors of fragmentation.

Attina proposes a more balanced vision: the global and local systems have their own origins and are complementary. The same forces that drive globalization - better transport and communication and the spread of rights - also allow individuals and nations to assert their autonomy and identity. Seen this way, globalization need not be feared as simple domination; it also gives local actors new opportunities."""),
cs("A2", 2, """Question 2
Highlight globalization's dependence on international politics with reference to Clark's first explanation. (10 marks)""",
   [("Clark's first explanation: globalization as 'an expansion of Europe' and its most powerful states", 2),
    ("Political unification of the world through export of the rules and institutions of the European states system to the whole planet (sovereign states, diplomacy, international law)", 3),
    ("Supporting scholars: Bull and Watson (expansion of European international society and adaptation of Asian, American, African systems); Jones (the 'European miracle' - why Europe gained the upper hand at the beginning of the modern age)", 3),
    ("Explanation in own words showing how politics (power of European states) shaped globalization, e.g. colonialism", 2)],
   """Attina says that globalization has always been closely tied to developments in international politics, and he summarises five explanations given by Clark. The first explanation sees globalization as "an expansion of Europe" and of its most powerful states.

According to this view, the political unification of the world came about because European states exported their rules and institutions to the whole planet. The modern system of sovereign states with fixed borders, diplomacy, treaties and international law began in Europe and spread through exploration, trade, colonial empires and later decolonisation, when new states adopted the same model. So globalization was not a neutral process; it depended on the power and political choices of European states.

Two groups of scholars support this explanation. Bull and Watson described how European international society expanded to the rest of the world, and how Asian, American and African political systems changed as they adapted to European expansion. Jones studied the "European miracle" - why Europe gained the upper hand over other regions at the beginning of the modern age, when contacts between the regions intensified.

In my own words: the world became globally connected largely on European terms. Even today the United Nations, the nation-state and international law reflect this origin, showing how strongly globalization has depended on international politics and power."""),
cs("A3", 3, """Question 3
Discuss how the concept of globalization is related to individualization. (10 marks)""",
   [("Same causes: the material (transport, communication, economy) and ideological (human and people's rights) factors that accelerate globalization also produce individualization", 3),
    ("The individual (person, group, region, nation, state, culture, civilisation) is enabled by material factors and legitimated by ideological factors to seek autonomy and self-organisation; uses opportunities to move and communicate to defend rights and identities", 4),
    ("Result: uniformity accompanied by singularity, discontinuity, decentralisation - 'fragmentation'; individuality goes with competition but also emulation and coming together; example (e.g. Bhutan using global tools to promote GNH and its culture)", 3)],
   """Attina argues that globalization and individualization are two sides of the same process, not opposites.

1. Same causes: the material factors of globalization - advances in transport, communication and the economy - and its ideological factors - the spread of human and people's rights since the French Revolution - are the same forces that produce individualization.
2. How: by "individual" he means any single subject - a person, a small group, a region, a nation, a state, a culture or a civilisation. Material factors enable such subjects to act on their own (they can travel, communicate and organise cheaply), and ideological factors legitimise their claims (they have a recognised right to self-determination and identity). So they promote their own autonomy and self-organisation.
3. Result: the uniformity that globalization brings is matched by singularity, discontinuity and decentralisation - what he calls factors of fragmentation, as individuals resist uniformization and build barriers to protect themselves.
4. Not only conflict: reaffirming individuality comes with competition, but also with emulation and coming together within the global system.

An example is Bhutan itself: it uses the internet, international forums and tourism - tools of globalization - to promote its own identity, Gross National Happiness and its culture to the world. Globalization therefore does not simply erase differences; it also gives individuals and nations the means to assert them."""),
cs("A4", 4, """Question 4
What is the determinant factor of the globalization process? Explain how the determinant factor is influenced by the compression of time and space with reference to economy, politics and culture. (10 marks)""",
   [("The determinant factor: the co-evolution of economy, politics and culture and the synchronisation of these co-evolutions (Modelski's evolutionary explanation)", 3),
    ("Compression of time and space (instant communication, fast cheap transport through applied science) is the basis of these connections", 1),
    ("Economy: integration of financial markets and industrial production worldwide, for small and large companies", 2),
    ("Politics: interdependence of national laws and policies; competences move from parliaments to faster public authorities and to the supranational level (EU); 'democratization effect' - dictatorships cannot hide conduct", 2),
    ("Culture: ideas spread instantly; inclusions such as immigration change how people see the world and live; problems need global solutions/ institutions", 2)],
   """The determinant factor: drawing on Modelski's evolutionary explanation, Attina says the decisive factor in globalization is the co-evolution of economy, politics and culture - their developing together - and the synchronisation of these co-evolutions.

These connections and synchronisations depend on the compression of time and space produced by technological progress: instant communication and fast, cheap transport, thanks to applied science, make distance and delay far less important.

Economy: compression has integrated financial markets and industrial production on a world scale. Money moves instantly between markets, and both small and large companies produce and sell across borders through global supply chains.

Politics: national laws and policies have become interdependent, and the way states make decisions has changed. Powers move from traditional institutions such as parliaments to public authorities that can respond quickly to international changes, and from the national to the supranational level, as in the European Union. There is also a "democratization effect": dictatorships can no longer hide their conduct or keep out help to persecuted people, which opens chances to advance human rights and democracy.

Culture: ideas spread instantly, and inclusions such as immigration bring different peoples together, changing how people interpret the world and organise their personal and collective lives.

Because these effects cross borders, the problems they create need global solutions, so globalization requires institutions and capacities of global governance."""),

top("B1", "Topical issues: youth and democracy", """About 222 student representatives from 153 democracy clubs from schools across the country signed the Constitution of Bhutan Children's Parliament in the kuenray of the Punakha dzong yesterday. Kuensel, June 2, 2015 issue.

Discuss any five possible positive outcomes of the Children's Parliament.""",
 [("Five outcomes, each explained (2 marks each), e.g.: civic/ democratic education by practice; leadership and public speaking skills; children's voice in policies affecting them (rights, CRC); responsible citizenship and Tsa-Wa-Sum values; awareness of national issues and constructive debate; tolerance and teamwork across regions; future leaders for democracy", 10)],
 """The Children's Parliament can bring many benefits. Five important ones are:

1. Learning democracy by doing: members elect representatives, debate motions and pass resolutions following parliamentary procedures. This practical experience teaches how Bhutan's democracy works far better than textbooks.

2. Leadership and communication skills: preparing speeches, arguing a case, listening to others and reaching agreement build confidence, public speaking and leadership - qualities the nation needs in its future leaders.

3. A voice for children: under the UN Convention on the Rights of the Child, which Bhutan has ratified, children have a right to be heard on matters affecting them. Recommendations on issues such as education, bullying, substance abuse, the environment and online safety can inform policy-makers.

4. Responsible citizenship and national values: members learn about the Constitution, the Tsa-Wa-Sum, rights and duties, and the values of GNH, and carry this awareness back to their schools and communities.

5. Unity and tolerance: students from all dzongkhags, backgrounds and languages meet, work as a team and learn to respect differing opinions - an antidote to the divisions that party politics can create.

In addition, it can help identify talented young people and make democracy clubs in schools more active. If it is run seriously and its recommendations are considered by the adult Parliament and government, the Children's Parliament will help nurture a generation of informed, confident and responsible citizens."""),
top("B2", "Topical issues: culture and economy", """This year, Bhutan has seen substantial debate on the topic of a slaughter house fuelled by misconception between the establishment of a meat processing unit and a slaughter house. What is your opinion on the issue?""",
 [("Clear opinion stated and the difference between a slaughter house and a meat processing unit explained", 2),
  ("Arguments for a regulated facility: Bhutanese eat large amounts of meat, mostly imported - rupee outflow, hygiene and food safety of imports, unregulated slaughter at home; jobs and income for farmers; import substitution", 3),
  ("Arguments against: Buddhist values of compassion and the sanctity of life, public sentiment and religious bodies, hypocrisy concerns, environmental/ waste issues", 3),
  ("Balanced conclusion (e.g. public consultation, regulation, hygiene, focus on processing and reducing meat consumption)", 2)],
 """The debate arose because many people took a proposed meat processing unit to mean a commercial slaughter house. A slaughter house kills animals for meat, while a meat processing unit cuts, packs, stores and processes meat that may come from animals slaughtered elsewhere. The confusion shows how sensitive the subject is in a Buddhist country.

Arguments for a regulated facility:
- Bhutanese consume a lot of meat, and most of it is imported from India, draining rupee reserves.
- Imported meat often travels long distances without proper cold chains, creating risks to health; slaughter at home is not inspected at all.
- A hygienic, regulated facility would ensure food safety, give farmers a market and reduce imports.

Arguments against:
- Buddhism teaches compassion for all sentient beings; establishing an institution whose purpose is killing conflicts with the values of many citizens and religious bodies.
- Some fear it would increase killing and consumption of meat and weaken Bhutan's image as a land of compassion.
- Waste and environmental issues must be managed.

My opinion: the government should first explain clearly what is proposed and consult the public and religious institutions. A meat processing unit that improves hygiene and food safety for meat already consumed is reasonable, but Bhutan should avoid large-scale commercial slaughter. At the same time, people can be encouraged to eat less meat, in line with our values. Honest information, not rumours, should guide the debate."""),
top("B3", "Topical issues: sports", """The FIFA/Coca-Cola World Ranking provides constant intrigue through the sometimes unexpected ups and downs of teams from every corner of the globe. But while unfamiliar sides occasionally steal the show by springing surprises, few can match Bhutan who bounced off the bottom to soar a massive 46 places to 163 up the world pecking order this month on the back of their history-making victories in Asia's first round of qualifying for the 2018 FIFA World Cup Russia. http://www.fifa.com/fifa-world-ranking/news/y=2015/m=4/

What are some of the advantages of promoting football, for Bhutan as a country?""",
 [("Health and youth: physical fitness against NCDs, healthy use of youth time, alternative to drugs and alcohol, discipline and teamwork", 3),
  ("National: national pride and unity, international recognition and image (the 2015 wins), sports diplomacy and relations", 3),
  ("Economic and social: careers and jobs (players, coaches, referees), sports industry and tourism, infrastructure, women's football and inclusion; school and community sport", 3),
  ("Conclusion with a note on needs (facilities, coaching, grassroots leagues)", 1)],
 """Bhutan's victories over Sri Lanka in the 2018 World Cup qualifiers in March 2015 lifted the team 46 places in the FIFA ranking and showed what football can do for the country. Promoting football has several advantages.

1. Health: football keeps young people physically active and helps prevent obesity, diabetes and other non-communicable diseases that are rising in Bhutan.
2. Youth development: organised football gives youth a healthy way to use their time, keeps them away from alcohol, drugs and gangs, and teaches discipline, teamwork, leadership and respect for rules.
3. National pride and unity: the whole country celebrated the 2015 wins; sport brings people of all regions and backgrounds together behind the national team.
4. International recognition: success gives Bhutan positive international attention beyond GNH and tourism, and builds friendship with other countries - sports diplomacy.
5. Careers and the economy: football creates jobs for players, coaches, referees, physiotherapists and administrators; tournaments and leagues such as the Bhutan Premier League generate business, and sports tourism can grow.
6. Inclusion: women's football and school leagues give girls and children across the country equal opportunities.

To gain these benefits, Bhutan needs more grounds and indoor facilities, trained coaches, grassroots and school leagues, and support for talented players. Football is an investment in a healthy, confident and united nation."""),
top("B4", "Topical issues: work and retirement", """Retirement age: Default retirement age (formerly 65) has been phased out - most people can now work for as long as they want to. Retirement age is when an employee chooses to retire. Most businesses don't set a compulsory retirement age for their employees. If an employee chooses to work longer they can't be discriminated against. Retirement is a form of resignation - employers and employees must follow the right procedures for this: https://www.gov.uk/retirement-age

The above conveys the retirement age policy of the UK. Express your opinion on the retirement age policy of the UK. Do you suppose such a policy would be good in our context? Why?""",
 [("Opinion on the UK policy with reasons: freedom of choice, no age discrimination, uses experience, suits ageing population and longer life expectancy, pension pressures; possible drawbacks (fewer openings for young, declining performance)", 4),
  ("Bhutan context: young population, high youth unemployment, limited jobs - an open-ended retirement age would block openings and promotions; civil service has a fixed superannuation age; life expectancy and pension system (NPPF)", 4),
  ("Stand and suggestions (keep a fixed age, but allow contract extension/ re-employment for scarce skills, private sector flexibility, active ageing)", 2)],
 """The UK abolished its default retirement age in 2011. Most people may now work as long as they want, and employers cannot force them to retire because of age.

My opinion of the UK policy: it suits the UK. Britain has an ageing population, people live longer and healthier lives, and pensions and the health system are under pressure; letting willing and capable people keep working keeps their skills and experience in use, reduces dependence on pensions and respects individual choice. Treating age as a reason for dismissal is a form of discrimination. Some drawbacks exist - fewer openings for younger workers and the difficulty of managing declining performance - but employers can handle these through fair performance systems.

Would it be good for Bhutan? Not at present, in my view.
1. Bhutan has a young population, and youth unemployment is a serious problem. If senior employees, especially in the civil service and corporations, stayed on indefinitely, opportunities for recruitment and promotion of young people would shrink.
2. The civil service has a fixed superannuation age under the Bhutan Civil Service Rules, which allows planned succession; the National Pension and Provident Fund is built around these ages.
3. Our economy and pension system are different from the UK's.

However, Bhutan could borrow some elements: re-employment of retired people on contract where skills are scarce (doctors, specialists, teachers in remote areas), freedom for the private sector and the self-employed to set their own terms, and programmes that keep senior citizens active. A flexible approach, not open-ended retirement, suits our context."""),

subj("C1", "Subjective: volunteering and disasters", """In the context of disaster, decisions made on an ethical basis may have significant and lasting impacts on the communities served. Disaster Management Training Program, UNDP, DHA, 1997

Express your views on the ethics and sensibility of volunteering with reference to the disaster that hit Nepal this year. What is your opinion on the service rendered by the Bhutan Earthquake Relief Medical Unit, particularly the Desuung, as Bhutanese volunteers in the disaster?""",
 [("Ethics of volunteering: respect for dignity, culture and wishes of victims; do no harm; impartiality (need, not identity); competence and coordination with local authorities; avoiding 'disaster tourism'/ selfies, burden on scarce resources; privacy and consent", 4),
  ("Reference to Nepal 2015 earthquake (25 April, about 9,000 deaths): how ethical and unethical volunteering affected communities", 2),
  ("Opinion on the Bhutanese medical unit and De-suups: sent on His Majesty's command, self-sufficient, disciplined, treated patients and helped relief; compassion and neighbourliness; image of Bhutan; lessons", 4)],
 """Ethics of volunteering in disasters: volunteering is noble, but good intentions are not enough. Ethical volunteers respect the dignity, culture and wishes of victims; help on the basis of need, not religion, caste or nationality; do no harm by acting only within their competence; coordinate with local authorities and relief agencies; bring their own supplies so they do not consume food, water and shelter meant for victims; and respect privacy - not taking photos of suffering people for publicity. Sensible volunteering also means staying long enough to be useful and handing over properly.

Nepal 2015: the earthquake of 25 April 2015 killed about 9,000 people and destroyed hundreds of thousands of homes. Help poured in from around the world. Much of it saved lives, but there were also reports of untrained volunteers arriving without supplies, uncoordinated relief, and "disaster tourists" taking selfies - showing why ethics matter.

Bhutan's response: on the command of His Majesty the King, Bhutan sent the Bhutan Earthquake Relief Medical Unit of doctors, nurses and De-suups to Nepal. In my opinion their service was exemplary. The team was self-sufficient, worked with Nepali authorities, treated many injured patients and helped in relief work. The De-suups showed the discipline, humility and compassion their training emphasises, working long hours without seeking publicity. They represented Bhutan's values of kindness to neighbours and strengthened friendship between the two countries. Their experience also prepares Bhutan to respond to its own disasters, since we too live in an earthquake zone."""),
subj("C2", "Subjective: religion and conflict", """Since the awakening of religion, wars have been fought in the name of different gods and goddesses. Threatening the meaning of life, conflicts based on religion tend to become dogged, tenacious and brutal types of wars. When conflicts are couched in religious terms, they become transformed in value conflicts. Unlike other issues, such as resource conflicts which can be resolved by pragmatic and distributive means, value conflicts have a tendency to become mutually conclusive or zero-sum issues. They entail strong judgments of what is right and wrong, and parties believe that there cannot be a common ground to resolve their differences. Luc Reychler, The International Journal of Peace Studies, Vol 11:1

React to the statement.""",
 [("Agreement with the main idea explained: religious conflicts become value conflicts - absolute right/ wrong, identity and meaning of life at stake, zero-sum, hard to compromise, unlike resource conflicts (with examples)", 4),
  ("Critical reaction: many 'religious' wars have political, ethnic or economic roots and religion is used by leaders; religions themselves teach peace and compassion; interfaith cooperation shows common ground", 4),
  ("Conclusion: solutions (dialogue, education, separating politics from religion, tolerance) and Bhutan's example (Constitution, religion above politics, harmony)", 2)],
 """I largely agree with Reychler's statement, though with one important qualification.

Why religious conflicts are so hard: when a dispute is framed in religious terms, it stops being about land, water or money and becomes a question of truth, identity and the meaning of life. Each side believes it is defending what is absolutely right against what is absolutely wrong. Compromise then looks like betraying God or faith, so the conflict becomes "zero-sum": one side's gain is the other's loss. Resource conflicts can be solved by sharing or compensation, but sacred values cannot be divided. History confirms this: the Crusades, the Thirty Years' War in Europe, sectarian violence in parts of the Middle East and South Asia were long and brutal, and extremist groups today use religion to justify terror.

My qualification: many conflicts called "religious" have deeper political, ethnic or economic causes - power, land, poverty, injustice - and religion is used by leaders to mobilise followers. The religions themselves teach peace, compassion and tolerance, and religious leaders have often been peacemakers. Interfaith dialogue shows that common ground exists, such as shared values of kindness and the dignity of life.

Solutions include interfaith dialogue, education that teaches respect for other beliefs, addressing the real grievances behind conflicts, and keeping religion separate from politics. Bhutan is a good example: the Constitution protects freedom of religion and requires religious institutions to remain above politics, and Buddhism's teaching of compassion and interdependence supports harmony among people of different faiths."""),
subj("C3", "Subjective: reading habits", """Generally speaking, reading habits in Bhutanese is so poor. Be it in schools or home, we hardly read... Apart from television and internet, the introduction of mobile phones has made the Bhutanese lot busier than ever. http://irelatetothat.blogspot.com/2012/03/on-bhutanese-reading-habits.html

When talking of reading habits, the analysis and focus is always on students in schools and colleges. What is your opinion on the reading habits of the Bhutanese adult population? Why do you suppose it is so? How can it be further improved?""",
 [("Opinion on adult reading habits (generally weak; reading mostly for exams/ work, newspapers and social media; some exceptions)", 2),
  ("Reasons: oral culture and late modern education, many adults non-literate or literate only in one language, few public libraries and bookshops outside towns, cost of books, busy work and family life, TV, internet and mobile phones, reading seen as a school activity", 4),
  ("Improvement: public and community libraries, mobile libraries, reading campaigns (e.g. national reading year), book clubs, adults as role models for children, Dzongkha and local writing, e-books, workplaces encouraging reading", 4)],
 """In my opinion, the reading habits of most Bhutanese adults are weak. Many adults read only what work demands, a newspaper headline or posts on social media; few read books regularly for pleasure or learning. There are exceptions - devoted readers, writers and religious practitioners who read texts - but they are a minority.

Why:
1. Bhutan has a strong oral tradition; knowledge was passed on through stories, songs and teachings rather than books.
2. Modern education came late; many older adults had little schooling, and many who are literate are comfortable in only one language.
3. Reading is seen as something done for exams; once people leave school or get a job, they stop.
4. Access is limited: there are few public libraries and bookshops outside the main towns, and books are expensive.
5. Busy working and family lives, television, the internet and mobile phones fill the free time people have.

How to improve:
1. Build public and community libraries in every dzongkhag and gewog, and run mobile libraries for rural areas.
2. National reading campaigns, book fairs and book clubs at workplaces and in communities.
3. Parents and leaders as role models: when adults read, children follow.
4. Support Bhutanese writers and publishing in Dzongkha and English so that books reflect our own lives.
5. Use technology positively - e-books, audiobooks and reading apps on the phones people already carry.
6. Workplaces and the civil service can encourage reading through learning programmes.

A reading nation is a thinking nation; adults must lead the way."""),
subj("C4", "Subjective: migration and remittances", """For many countries, money transfers from citizens working abroad are a lifeline for development. When migrants send home part of their earnings in the form of either cash or goods to support their families, these transfers are known as workers' or migrant remittances. http://www.imf.org/external/pubs/ft/fandd/basics/remitt.htm

A recent World Bank report titled "Global Economic Prospects: Having Fiscal Space and Using It" reveals that remittance inflow into Bhutan is the lowest among the SAARC countries, contributing only two percent of the country's GDP. Kuensel, March 14, 2015.

Should we then facilitate movement abroad to improve remittance inflow or should the focus be on retaining human resource at home? What is your opinion?""",
 [("Case for facilitating movement abroad: remittances raise family income and foreign exchange, ease youth unemployment, skills and exposure gained, examples of Nepal/ Bangladesh", 3),
  ("Case for retaining human resources: small population, brain drain of skilled people (doctors, teachers, engineers), labour shortages, family and social costs, exploitation risks, dependence on remittances", 4),
  ("Opinion: balance - safe, regulated, temporary migration with return and skill transfer, while creating jobs at home; note of how migration and remittances have since grown", 3)],
 """Both choices have merits, so the question is one of balance.

Facilitating movement abroad:
- Remittances raise the income of families, pay for education, housing and health care, and bring in foreign currency that Bhutan badly needs.
- Working abroad eases youth unemployment at home, as countries like Nepal and Bangladesh show.
- Migrants gain skills, work discipline and exposure that they can bring back.

Retaining human resources:
- Bhutan's population is small. Losing doctors, nurses, teachers, engineers and experienced civil servants creates gaps that are hard to fill.
- Heavy emigration leaves farms, businesses and public services short of workers, while foreign labour is brought in.
- Families are separated, the elderly are left alone, and children grow up without parents.
- Migrant workers can be exploited, and an economy that depends on remittances is vulnerable to shocks abroad.

My opinion: Bhutan should not push people abroad simply to increase remittances, nor try to stop people from leaving. It should support safe, regulated and preferably temporary migration for those who cannot find work at home - with proper agents, orientation and protection - and encourage savings, investment and return so that skills and capital come back. At the same time the priority must be creating good jobs and opportunities at home, especially for skilled people, so that leaving is a choice and not a necessity. Since this question was set, large numbers of Bhutanese have moved to Australia and remittances have risen sharply, but the loss of skilled workers has become a national concern - which shows that this balance is essential."""),

mcq("D1", "General knowledge: sports", "Which of the following four major tournaments in tennis is played on a clay court?", ["Australian Open", "French Open", "US Open", "Wimbledon"], "b", "The French Open (Roland Garros) is the only Grand Slam played on clay; Wimbledon is on grass, the Australian and US Opens on hard courts."),
mcq("D2", "General knowledge: space", "Which spacecraft beamed back the image of Pluto released on 14th July 2015?", ["Enceladus", "Hubble", "New Horizons", "Voyager"], "c", "NASA's New Horizons flew past Pluto on 14 July 2015 and sent back the first close-up images."),
mcq("D3", "General knowledge: world heritage", "In which country is the UNESCO World Heritage Site, the Angkor Wat?", ["Cambodia", "Indonesia", "Mongolia", "Vietnam"], "a", "Angkor Wat, the great temple of the Khmer Empire, is in Siem Reap province, Cambodia."),
mcq("D4", "General knowledge: literature", "Who wrote the epic poem 'The Divine Comedy'?", ["Dante Alighieri", "Homer", "George Gordon Byron", "Virgil"], "a", "'The Divine Comedy' was written by the Italian poet Dante Alighieri in the early 14th century."),
mcq("D5", "General knowledge: world politics", "Which party won the General Election in United Kingdom in May, 2015?", ["Conservative Party", "Labour Party", "Liberal Democrat Party", "Scottish National Party"], "a", "The Conservative Party under David Cameron won a majority in the general election of 7 May 2015."),
mcq("D6", "General knowledge: films", "Which of the following award winning movies was inspired by the life of John Nash, the Noble laureate mathematician who died 23rd May, 2015?", ["A Beautiful Mind", "Cinderella Man", "Gravity", "The Wolf of Wall Street"], "a", "'A Beautiful Mind' (2001), which won the Oscar for Best Picture, is based on the life of John Nash."),
mcq("D7", "General knowledge: technology", "Which of the following is not acquired by Facebook?", ["Instagram", "Oculus VR", "Snapchat", "WhatsApp"], "c", "Facebook bought Instagram (2012), WhatsApp and Oculus VR (2014); Snapchat rejected Facebook's offer in 2013."),
mcq("D8", "General knowledge: health", "What is the medical specialty that focuses on health care of elderly people?", ["Geriatrics", "Obstetrics", "Nephrology", "Podiatry"], "a", "Geriatrics is care of the elderly; obstetrics is pregnancy and childbirth, nephrology the kidneys and podiatry the feet."),
mcq("D9", "English: vocabulary", "What is the collection and study of postage stamps called? (word meaning)", ["prosody", "philately", "etymology", "herpetology"], "b", "Philately is stamp collecting; prosody is the study of verse rhythm, etymology of word origins and herpetology of reptiles."),
mcq("D10", "General knowledge: disasters", "What was the magnitude of the earthquake that struck Nepal on 25th April, 2015?", ["7.3 on the Richter scale", "7.5 on the Richter scale", "7.8 on the Richter scale", "8.7 on the Richter scale"], "c", "The Gorkha earthquake of 25 April 2015 measured 7.8 (moment magnitude, USGS); the 7.3 quake was the aftershock of 12 May 2015."),
mcq("D11", "General knowledge: world affairs", "The 2015 migration crisis in South East Asia concerns which group of people fleeing Myanmar?", ["Indonesian refugees", "Malaysian refugees", "Bangladeshi refugees", "Rohingya refugees"], "d", "In 2015 thousands of Rohingya fleeing Myanmar (with migrants from Bangladesh) were stranded at sea in the Andaman Sea and Bay of Bengal."),
mcq("D12", "General knowledge: sports", "Who won the professional boxing match, termed the 'Fight of the Century', in May 2015?", ["Evander Holyfield", "Floyd Mayweather", "Joe Frazier", "Manny Pacquiao"], "b", "Floyd Mayweather Jr. beat Manny Pacquiao by unanimous decision on 2 May 2015 in Las Vegas."),
mcq("D13", "General knowledge: music", "Which artist took home four Grammy Awards in 2015 for best new artist, best pop vocal album, record of the year and song of the year?", ["Iggy Azalea", "Meghan Trainor", "Sam Smith", "Taylor Swift"], "c", "Sam Smith won these four Grammys in February 2015 (for 'In the Lonely Hour' and 'Stay with Me')."),
mcq("D14", "General knowledge: Bhutan", "When was the Ludrong Memorial Garden inaugurated?", ["2nd May, 2015", "21st May, 2015", "2nd June, 2015", "26th June 2015"], "b", "His Majesty the Fourth Druk Gyalpo and Her Majesty the Royal Grandmother inaugurated the garden at Langjophakha, Thimphu, on 21 May 2015, the Royal Grandmother's 85th birth anniversary (BBS, 22 May 2015)."),
mcq("D15", "General knowledge: Constitution of Bhutan", "Where, in the Constitution will you find the specifications of the National Flag and National Emblem of Bhutan?", ["Article 1", "Article 2", "First Schedule", "Second Schedule"], "c", "Article 1 says the National Flag and Emblem shall be as specified in the First Schedule; the Second Schedule is the National Anthem."),
mcq("D16", "General knowledge: sports", "Which country won the FIFA Women's World Cup 2015 in Canada?", ["England", "Germany", "Japan", "USA"], "d", "The USA beat Japan 5-2 in the final in Vancouver on 5 July 2015."),
mcq("D18", "General knowledge: art", "This is a picture of the most famous piece by Edvard Munch, painted around 1893. What is the name by which it is popularly known? (See the picture: a figure with a pale, open-mouthed face holds its hands to its head on a bridge under a swirling orange-red sky.)", ["The Scream", "The Outcast", "The Transfiguration", "The Persistence of Memory"], "a", "Munch's 'The Scream' (1893) is his best-known work; 'The Persistence of Memory' is by Salvador Dali.", image="/papers/me/gen2-2015-munch-painting.png"),
mcq("D19", "General knowledge: Bhutan people", "Who is Ngawang Pem?", ["The first female Gup", "The first female High Court Judge", "The first female Dzongdag of Bhutan", "The first female Supreme Court Judge"], "c", "Dasho Ngawang Pem became Bhutan's first woman Dzongdag when she was appointed to Tsirang in 2012 (BBS)."),
mcq("D20", "General knowledge: Bhutan institutions", "Which of the following is the catchphrase of the Royal Civil Service Commission?", ["Efficiency of Service", "Excellence in Service", "For Country and People", "Integrity and Loyalty in Service"], "b", "'Excellence in Service' heads the RCSC's vision and appears on its publications, such as the Bhutan Civil Service Rules."),
# ---- new question of the same kind, replacing the real MCQ left out (written by Claude; check before publishing)
dict(key="N1", new=True, type=MCQ, topic="General knowledge: Bhutan environment", stem="On 2 June 2015 Bhutan set a Guinness World Record for the most trees planted in one hour by a team of 100 people. How many trees were planted?",
     opts=["40,885", "45,792", "49,672", "50,000"], ans=2, exp="100 volunteers planted 49,672 saplings in Thimphu on Social Forestry Day, 2 June 2015, beating the earlier record of 40,885.",
     issues=["New question replacing Section D Question 17 of the 2015 paper ('the current Guinness record' - can change). Source: Guinness World Records, 'Bhutan sets its first-ever Guinness World Records title with Most trees planted in one hour', https://www.guinnessworldrecords.com/news/2015/6/bhutan-guinness-world-records-title-most-trees-planted-in-one-hour"]),
]
