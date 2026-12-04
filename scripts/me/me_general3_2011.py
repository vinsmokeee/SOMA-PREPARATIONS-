"""ME General Paper III (Bhutan: socio-political institutions; socio-economic development since 1961), BCSE 2011 -
real paper (PDF sent by the founder; 5 pages: cover + 4 numbered pages; text layer intact, no graphs or tables; exam
held 30 October 2011; 3 hours + 15 minutes reading). The header reads "Civil Service Commission Examination (CSCE),
2011 ... Part III", but it is the BCSE 2011 General Paper III and is loaded as 2011.
Joins the 2025 bank (pattern from me_general3_2025.py, ADDS_TO_PAPER).
Layout: 5 questions in Part A (any 2) and 7 in Part B (any 3), 20 marks each; sub-parts printed "1.", "2.", "3." are
loaded as a), b), c). Re-layout to the 2025 style:
  - A3 was printed 8 + 8 (4 x 2) + 4; part 3 is a repeat, so parts 1 and 2 are loaded as a) and b) re-marked 8 -> 10
    each (the four symbols in b) carry 2.5 marks each).
  - A5 was printed 4 + 8 + (4 + 4); parts 1 and 2 are repeats, so part 3 is split into a) why local government should
    stay apolitical and independent (10) and b) three challenges to its autonomy (10).
  - B3 part 2 was printed "(5 + 5 marks)"; loaded as b) challenges (5) and c) opportunities (5).
  - B5 was printed 8 + 8 + 4; part 2 is a repeat, so part 1 is loaded as a) re-marked 8 -> 10 and part 3 as b)
    re-marked 4 -> 10, with "Discuss its advantages and disadvantages for Bhutan" added so the part fits 10 marks.
Repeats (left out; the newer question keeps the appearance):
('me-general-3', 'a) He is the most well-known and influential person produced by Bhutan in its entire history%', 2011, 'General Paper III 2011 Part A Q1 1')
('me-general-3', 'b) Zhabdrung Ngawang Namgyel is revered as a great religious and political leader who created%', 2011, 'General Paper III 2011 Part A Q1 2')
('me-general-3', 'a) His Majesty, King Jigme Dorji Wangchuk, (1952-1972) ascended the throne in 1952%', 2011, 'General Paper III 2011 Part A Q2 1')
('me-general-3', 'b) His Majesty the Fourth King Jigme Singye Wangchuck%s reign from 1972 to 2006%', 2011, 'General Paper III 2011 Part A Q2 2')
('me-general-3', 'b) Article 2 (The Institution of Monarchy), clause 1 of the Constitution%', 2011, 'General Paper III 2011 Part A Q3 3')
('me-general-3', 'b) Clause 1 of the Article 22 of the constitution of Bhutan states%', 2011, 'General Paper III 2011 Part A Q5 1')
('me-general-3', 'c) In your opinion, how is Local Government important for the success of democracy%', 2011, 'General Paper III 2011 Part A Q5 2')
('me-general-3', 'c) His Majesty the King Jigme Singye Wangchuck in his thirty-four years%What is Gross National Happiness (GNH)? Please explain%', 2011, 'General Paper III 2011 Part B Q1 1-2')
('me-general-3', 'Globally, the most popular yardstick for development is Gross Domestic Product%', 2011, 'General Paper III 2011 Part B Q1 3')
('me-general-3', 'Guided by the philosophy of GNH, Bhutan has progressed well%', 2011, 'General Paper III 2011 Part B Q2')
('me-general-3', 'According to RMA%s Report as cited by Kuensel in its 30th August issue%', 2011, 'General Paper III 2011 Part B Q5 2')
('me-general-3', '%The country%s working-age (15 years and above) population is 537,728%a) Discuss reasons for high unemployment%', 2011, 'General Paper III 2011 Part B Q6 1')
('me-general-3', 'Youth unemployment has always been one of the pressing social issues in the country%', 2011, 'General Paper III 2011 Part B Q6 2')
('me-general-3', 'Since 1961, Bhutan%s development has been progressive, with commendable%', 2011, 'General Paper III 2011 Part B Q7')
  - A1 1 (Pema Lingpa's roles in religious institutions and national identity) = BCSE 2019 A2 a).
  - A1 2 (Zhabdrung's contributions to the political destiny of Bhutan) = BCSE 2023 A b).
  - A2 1 (major social and political reforms of the Third King) = BCSE 2012 A2 a)-b) (this round, me_general3_2012.py).
  - A2 2 (social and political achievements of the Fourth King's 'Golden Reign') = BCSE 2023 A b).
  - A3 3 (links between Monarchy and Democracy) = BCSE 2021 A b) (Article 2(1), role of monarchy in democracy).
  - A5 1 (powers and functions of local governments) = BCSE 2016 A3 b); A5 2 (importance of local governments for
    democracy and development) = BCSE 2016 A3 c).
  - B1 1-2 (the four pillars; the GNH Index and its domains) = BCSE 2012 A2 c) (this round: what is GNH - pillars,
    domains and Index); B1 3 (GNH or GDP?) = BCSE 2020 B (pros and cons of GNH as the yardstick).
  - B2 (current socio-economic status: health, education, macro-economy) = BCSE 2019 B (achievements and challenges).
  - B5 2 (is the debt level sustainable?) = BCSE 2018 B2 (debt-to-GDP, debt policy and implications).
  - B6 1-2 (reasons for youth unemployment; strategies) = BCSE 2019 B6 a) and BCSE 2022 B.
  - B7 1-2 (major socio-economic challenges for the 11th FYP; strategies) = BCSE 2015 B3 (pressing challenges and
    interventions).
Replaced by new parts of the same kind (marked in the question's issues):
  - A3 b): two of the four symbols - "the Royal wedding symbol or emblem" and "the Queen's crown" - could not be
    confirmed from a reliable source; replaced by "the choice of Punakha Dzong" and "His Majesty bestowing the crown of
    the Druk Gyaltsuen on the Queen" (the act of crowning, which is well reported). Marchang and thruesel ceremonies
    and the golden bumpa are kept.
  - B4 c): "poverty reduction programmes implemented at local levels during the current 10th Five Year Plan" is out of
    date -> new c) on the factors behind the fall in poverty from 23.2% (2007) to 12% (2012) and 8.2% (2017).
Kept as their own questions (different ask): A3 a)-b) (the 2011 Royal Wedding); A4 (how to attain peace, security and
prosperity, GNH and a vibrant democracy; BCSE 2019 A4 asks about the sacred bond of the Tsa-Wa-Sum); A5 (why local
governments must stay apolitical and challenges to their autonomy; BCSE 2022 A a) asks why civil servants must be
apolitical); B3 (EDP vision; the EDP 2016 keeps the vision of a green, self-reliant economy and a knowledge society
guided by GNH); B4 a)-b) (how the poverty line is set; why poverty is rural); B5 (domestic revenue; the ngultrum peg).
Dated stems kept, as history that can still be answered: A3 (the Royal Wedding, 13 October 2011, Punakha Dzong); B3
(EDP 2010 vision); B4 (PAR 2007 figures); B5 (2010-2011 grant share of 43%).
Flagged for the editor: A3 b) (the symbolic meanings follow common accounts; please check against Kuensel's 2011
coverage).
Sources: Wikipedia, Wedding of Jigme Khesar Namgyel Wangchuck and Jetsun Pema https://en.wikipedia.org/wiki/Wedding_of_Jigme_Khesar_Namgyel_Wangchuck_and_Jetsun_Pema ;
VOA, Bhutan King Marries, Crowns Queen https://www.voanews.com/amp/175235.html ; Al Jazeera, In Pictures: Bhutan royal
wedding https://www.aljazeera.com/news/2011/10/13/in-pictures-bhutan-royal-wedding ; ECB notice quoting Article 22(17)
and Election Act 2008 s.206(d) https://www.ecb.bt/?p=8576 ; Local Government Act 2007
https://oag.gov.bt/wp-content/uploads/2010/05/Local-Governance-Act-2007-English.pdf ; NSB, Poverty Analysis Report 2017
https://nsb.gov.bt/wp-content/uploads/2026/08/PAR-2017_compressed.pdf ; World Bank, Bhutan Poverty Assessment
https://www.worldbank.org/content/dam/Worldbank/document/SAR/bhutan-poverty-assessment.pdf ; ADB, Economic Development
Policy 2016 https://lpr.adb.org/resource/economic-development-policy-2016-bhutan ; EDP 2010
https://events.development.asia/system/files/materials/2023/05/202305-bhu-economic-development-policy-kingdom-bhutan-2010.pdf .
Model answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
A, B = "long_answer", "analytical"

BATCH = "ME Paper III (General): BCSE 2011, batch 2"
GROUP_TAG = "2011b2"
PAPER = "me-general-3"
SUBJECT = "bhutan-institutions-development"
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2011 Main Examination, General category, Paper III", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

Q = [
dict(key="A3", real=True, type=A, topic="Monarchy: the Royal Wedding of 2011",
 issues=["Re-laid out: parts 1 and 2 re-marked 8 -> 10 each; part 3 (links between Monarchy and Democracy, 4 marks) left out as a repeat of BCSE 2021 Part A b).",
         "Part b) partly new: 'the Royal wedding symbol or emblem' and 'the Queen's crown' could not be confirmed from a reliable source and were replaced by 'the choice of Punakha Dzong' and 'His Majesty bestowing the crown of the Druk Gyaltsuen on the Queen'. Editor: please check the symbolic meanings against Kuensel's 2011 coverage. Sources: VOA https://www.voanews.com/amp/175235.html ; Al Jazeera https://www.aljazeera.com/news/2011/10/13/in-pictures-bhutan-royal-wedding"],
 stem="""This year (2011) is very special for Bhutan. The historic Royal wedding of the Fifth Druk Gyalpo with Her Majesty the Queen Jetsun Pema Wangchuck marked the unfolding of a new era and promising future for the country and its people.

a) Symbolically, the wedding of His Majesty the King (and also crowning of the Queen) is not for himself but for the people, country and the future. Discuss the significance of the Royal wedding to the Bhutanese people and country. (10 marks)

b) The Royal wedding was conducted strictly according to the Bhutanese customs and traditions, and the ceremony symbolized more of a spiritual union of the King and Queen, sealed in the presence of Buddhist figures of the past and present. Elucidate the symbolic meaning of the following (each carries 2.5 marks): 1) Marchang and thruesel ceremonies; 2) The choice of Punakha Dzong for the wedding; 3) His Majesty bestowing the crown of the Druk Gyaltsuen on the Queen; 4) The Queen offering to the King the ambrosia of eternal life from a golden bumpa. (10 marks)""",
 key_points=[("a) Continuity of the monarchy and the Wangchuck dynasty: a Queen and future heir; security and stability of the nation", 3),
             ("a) A Queen for the nation: role in national life, social causes, role model for youth; the King's personal happiness shared by the people", 2),
             ("a) National unity and joy: the whole country celebrated; bond of Tsa-Wa-Sum; the King marrying a commoner reflects closeness to the people", 3),
             ("a) Culture and image: traditions preserved and shown to the world; positive international attention", 2),
             ("b) Marchang: traditional libation/ offering ceremony to the deities and protectors for an auspicious beginning; thruesel: purification/ cleansing ritual removing obstacles and defilements before the union", 2.5),
             ("b) Punakha Dzong: seat where the Zhabdrung's sacred remains (Machhen) are kept, where the first King was enthroned in 1907 and where the Kings receive the Dar; union blessed by the founder of the nation and in continuity with the monarchy", 2.5),
             ("b) Crowning by the King: she is proclaimed Queen (Druk Gyaltsuen) of Bhutan, shares the King's responsibility to the nation; the crown marks her new role for the people", 2.5),
             ("b) Golden bumpa of ambrosia of eternal life: wish for the King's long life and the continuity of the dynasty; her commitment to the King and the nation", 2.5)],
 model="""a) The Royal Wedding of 13 October 2011 at Punakha Dzong was a national event, not a private one.
1. Continuity and stability: the marriage gave the nation a Queen and the hope of an heir, securing the continuity of the Wangchuck dynasty, which has been the foundation of peace, unity and sovereignty since 1907.
2. A Queen for the people: Her Majesty became a partner in the King's service to the nation, taking up social causes and serving as a role model for young Bhutanese.
3. National unity and joy: the whole country celebrated with prayers and festivities; the event strengthened the sacred bond between the King, the Country and the People (Tsa-Wa-Sum). His Majesty marrying a commoner showed his closeness to the people.
4. Culture and identity: the ceremony followed Bhutanese religious traditions and showed the strength of our culture.
5. International image: the world's attention turned to Bhutan, presenting its values, culture and GNH to a global audience.
That is why it is said that the wedding was for the people, the country and the future.

b) 1) Marchang and thruesel: the marchang is a traditional libation and offering ceremony to the deities and protectors, performed at the start of important events to make the beginning auspicious. Thruesel is a purification ceremony that cleanses defilements and removes obstacles, so that the royal couple begin their union pure and blessed.
2) Punakha Dzong: the dzong holds the Machhen, the sacred remains of Zhabdrung Ngawang Namgyel, founder of the nation, and is where the first King was enthroned in 1907. Holding the wedding there placed the union under the blessing of the Zhabdrung and linked it with the history and continuity of the monarchy.
3) Bestowing the crown: by placing the crown of the Druk Gyaltsuen on her head, His Majesty proclaimed her Queen of Bhutan. The crown marks that she now shares the King's responsibility to the nation and belongs to the people.
4) The golden bumpa: the Queen offered the King the ambrosia of eternal life from a golden vase, a wish for His Majesty's long life and a sign of her commitment to him and to the continuity of the dynasty."""),

dict(key="A4", real=True, type=A, topic="National goals: peace, GNH and democracy",
 stem="""Three most important goals that His Majesty the King [5th Druk Gyalpo] always emphasizes on, and strive to achieve for Bhutan are the peace, security and prosperity, Gross National Happiness (GNH) and building a vibrant democracy. How can, in your opinion, the Bhutanese government and people attain these national goals? (20 marks)""",
 key_points=[("Peace, security and prosperity: sovereignty and good relations with neighbours, national unity, rule of law; economic growth, jobs, self-reliance; role of government and citizens", 6),
             ("GNH: policies screened for wellbeing; four pillars in action - equitable development, environment, culture, good governance; citizens living GNH values (community vitality, mindfulness, care for nature)", 6),
             ("Vibrant democracy: free and fair elections, informed participation, strong institutions (Parliament, judiciary, ECB, ACC, media), local government, civic responsibility, avoiding divisive politics", 6),
             ("Links between the three goals, own view and conclusion", 2)],
 model="""His Majesty's three goals are linked: peace and security allow prosperity; GNH gives development its purpose; and a vibrant democracy lets the people share responsibility for the nation.

1. Peace, security and prosperity
Government: protect sovereignty and territorial integrity, keep friendly relations with India, China and other countries, strengthen the rule of law and fight crime and corruption; build a strong economy by developing hydropower and other sectors, supporting the private sector, creating jobs and managing debt and reserves prudently.
People: stay united beyond regional, party or social differences; obey the law; work hard and honestly; take up skills and enterprise; serve through programmes such as Desuung.

2. Gross National Happiness
Government: screen policies and projects with GNH tools, plan through the four pillars - sustainable and equitable development, conservation of the environment, preservation of culture and good governance - and reduce poverty and inequality between regions.
People: live GNH values in daily life - care for family and community, respect for culture and Driglam Namzha, protection of the environment, balance between work and life, mindfulness and compassion.

3. A vibrant democracy
Government and institutions: hold free and fair elections, keep Parliament, the judiciary, the Election Commission, the Anti-Corruption Commission, the Royal Audit Authority and the media independent and strong, and strengthen local governments.
People: vote in every election, choose candidates on merit, take part in zomdus and local decisions, debate respectfully, avoid divisive and regional politics, and hold leaders accountable. His Majesty has reminded us that democracy is a responsibility given to the people.

Conclusion: these goals cannot be achieved by the government alone. If the government governs with integrity and vision, and every citizen fulfils his or her duties with loyalty to the Tsa-Wa-Sum, Bhutan can remain peaceful, prosperous, happy and democratic."""),

dict(key="A5", real=True, type=A, topic="Local government",
 issues=["Re-laid out: parts 1 (powers and functions, 4) and 2 (importance for democracy and development, 8) left out as repeats of BCSE 2016 Part A Q3 b)-c); part 3 (4 + 4) is split into a) and b) of 10 marks each.",
         "Sources: Constitution Article 22(17) and Election Act 2008 s.206(d), as quoted by the ECB https://www.ecb.bt/?p=8576 ; Local Government Act https://oag.gov.bt/wp-content/uploads/2010/05/Local-Governance-Act-2007-English.pdf"],
 stem=""""Local Government is not the lowest Level of Government; it is the nearest and closest level of Government for our people. For rural Bhutanese, Local Governments are indispensible avenues for participation in democracy and development. In the long run, the success of democracy in Bhutan will be determined by the success of Local Governments." (His Majesty the Fifth King, Royal Address to Local Leaders, 12 July, 2011)

a) In your opinion, why should the local government remain apolitical and independent? (10 marks)

b) Discuss at least three potential challenges for the autonomy and independence of local governments. (10 marks)""",
 key_points=[("a) Legal basis: Constitution Article 22 - candidates and members of local government shall not belong to any political party; Election Act 2008", 2),
             ("a) Reasons: serve all residents equally regardless of how they voted; prevent party divisions in small close-knit communities; protect community harmony (community vitality)", 4),
             ("a) Continuity of local development across changes of national government; decisions on local needs, not party interest; independence lets LGs plan and spend their own resources (decentralisation)", 4),
             ("b) Challenge 1 explained, e.g. party influence and politicisation during national elections (candidates and members linked with parties, campaigning)", 4),
             ("b) Challenge 2 explained, e.g. financial dependence on central grants and limited own revenue; capital share decided centrally", 3),
             ("b) Challenge 3 explained, e.g. limited capacity and staff, control by dzongkhag/ central agencies, unclear division of functions, pressure from MPs and influential people", 3)],
 model="""a) The Constitution provides that a candidate to or a member of a Local Government shall not belong to any political party (Article 22), and the Election Act 2008 bars party members from contesting local elections. Local governments should remain apolitical and independent for these reasons:
1. Serving everyone equally: a gup, mangmi or tshogpa must serve every resident fairly, whichever party they support in national elections.
2. Community harmony: Bhutanese villages are small and close-knit. Party politics at the local level would divide families and neighbours and weaken community vitality and the tradition of working together.
3. Continuity: local development - farm roads, water supply, schools - should continue smoothly whichever party forms the national government.
4. Focus on local needs: decisions should be based on what the community needs, not on party interest or reward for supporters.
5. Decentralisation: independence allows local governments to plan, decide and spend their own resources, which is the purpose of devolving power to them and makes democracy real for rural people, as His Majesty said.

b) Potential challenges:
1. Party influence: during national elections, parties may seek the support of local leaders, and local officials may show favour to one party, especially in rural areas where local leaders influence voters. This politicises local government.
2. Financial dependence: local governments raise little revenue of their own and depend on grants from the central government; if the size and use of grants are decided centrally, their autonomy is limited.
3. Limited capacity: many gewogs have few staff and limited technical and planning skills, so they rely on dzongkhag and central agencies, which can then dominate decisions.
4. Unclear functions and central control: overlapping roles with dzongkhag administrations and ministries, approval requirements and pressure from members of Parliament or influential people can reduce independence.
To address these, the election rules must be strictly enforced, fiscal decentralisation increased, capacity built and roles clearly defined."""),

dict(key="B3", real=True, type=B, topic="Economic development policy",
 issues=["Kept: the EDP 2010 was replaced by the EDP 2016, which keeps the same broad vision of a green, self-reliant economy sustained by a knowledge society guided by GNH. Sources: ADB https://lpr.adb.org/resource/economic-development-policy-2016-bhutan ; EDP 2010 https://events.development.asia/system/files/materials/2023/05/202305-bhu-economic-development-policy-kingdom-bhutan-2010.pdf",
         "Re-laid out: part 2, printed '(5 + 5 marks)', is loaded as b) challenges (5) and c) opportunities (5)."],
 stem="""The vision statement of Economic Development Policy of the Kingdom of Bhutan 2010 states 'To promote a green and self reliant economy sustained by an IT enabled knowledge society guided by the philosophy of GNH'.

a) What is your understanding of this vision statement? (10 marks)

b) What are the major challenges that Bhutan faces in ensuring sustainable economic development? (5 marks)

c) What are the major opportunities that Bhutan has in ensuring sustainable economic development? (5 marks)""",
 key_points=[("a) Green economy: growth with low environmental impact - clean hydropower, forest cover, organic farming, eco-tourism, green industries", 3),
             ("a) Self-reliant: meet development needs from own resources, less dependence on aid and imports; private sector-led growth, jobs", 3),
             ("a) IT-enabled knowledge society: ICT, education and skills, innovation, services and knowledge-based industries suited to a small landlocked country", 2),
             ("a) Guided by GNH: wellbeing, equity, culture and good governance as the purpose; balanced development", 2),
             ("b) Challenges: narrow base (hydropower), small market, landlocked, trade deficit and debt, unemployment and skills gaps, small private sector, climate risks", 5),
             ("c) Opportunities: hydropower and clean energy, high value tourism, organic and niche agriculture, ICT and services, location between India and China/ regional markets, educated young population, pristine environment and GNH brand", 5)],
 model="""a) The vision describes the kind of economy Bhutan wants:
1. Green: growth that protects the environment - based on clean hydropower, maintenance of forest cover, organic farming, nature- and culture-based tourism and non-polluting industries - so that development does not destroy the natural wealth that sustains the country.
2. Self-reliant: the economy should be able to meet the nation's development needs from its own resources, reducing dependence on foreign aid and imports, with a strong private sector creating jobs and revenue.
3. Sustained by an IT-enabled knowledge society: because Bhutan is small and landlocked, heavy industry has limits; growth should come from educated, skilled people using information and communication technology - services, innovation and knowledge-based industries that do not depend on transport or large land.
4. Guided by the philosophy of GNH: economic growth is a means to wellbeing; it must be equitable, preserve culture and be governed well.
In short, the vision is of an economy that is clean, independent, modern and in harmony with Bhutanese values.

b) Challenges: the economy depends heavily on hydropower and is narrow; the domestic market is small and the country is landlocked with high transport costs; trade deficits and high external debt create pressure; youth unemployment and skills mismatches persist; the private sector is small and access to finance limited; and climate change threatens hydropower and agriculture.

c) Opportunities: large hydropower and other clean-energy potential; high value, low volume tourism; organic and niche agricultural products; ICT and service industries; a location between two of the world's largest markets, India and China, and regional trade; a young and increasingly educated population; and a pristine environment and the GNH brand that attract investors and visitors."""),

dict(key="B4", real=True, type=B, topic="Poverty",
 issues=["Part c) is new: the real c) (poverty reduction programmes implemented at local levels during the 'current' 10th Five Year Plan) is out of date. Poverty figures: 23.2% (PAR 2007), 12% (PAR 2012), 8.2% (PAR 2017); 12.4% in 2022 uses a new poverty line and is not directly comparable. Sources: NSB PAR 2017 https://nsb.gov.bt/wp-content/uploads/2026/08/PAR-2017_compressed.pdf ; World Bank Bhutan Poverty Assessment https://www.worldbank.org/content/dam/Worldbank/document/SAR/bhutan-poverty-assessment.pdf"],
 stem="""Bhutan Poverty Analysis Report (PAR) 2007 estimated that 23.2 % of the population lived below the national poverty line, of which 98 % lived in rural areas.

a) How is Bhutan's national poverty line determined? (4 marks)

b) State the reasons for poverty in Bhutan being mainly a rural phenomenon? (6 marks)

c) Poverty fell from 23.2 percent in 2007 to 12 percent in 2012 and 8.2 percent in 2017. Discuss the main factors that contributed to this reduction. (10 marks)""",
 key_points=[("a) Cost of basic needs method by NSB from the Bhutan Living Standards Survey: food poverty line = cost of a food basket giving the minimum daily calorie requirement", 2),
             ("a) Plus an allowance for basic non-food needs (clothing, housing, education, health) = total poverty line in Nu per person per month; people whose consumption is below it are poor", 2),
             ("b) Rural livelihoods mostly subsistence farming on small, steep plots; low productivity; wildlife damage and natural hazards", 2),
             ("b) Remoteness: poor roads and market access, fewer services; few non-farm jobs; low education and skills", 2),
             ("b) Out-migration of youth leaves elderly and labour shortage; larger households; urban areas have wage jobs and services", 2),
             ("c) Growth and incomes: hydropower-led growth, rising wages, remittances; non-farm jobs", 3),
             ("c) Rural infrastructure: farm roads, rural electrification, mobile coverage linking villages to markets; commercialisation of farming", 3),
             ("c) Social services and targeted support: free health and education, targeted poverty programmes, land kidu and other kidu, local government grants (resource allocation formula); note on the 2022 figure (12.4%, new poverty line, not comparable)", 4)],
 model="""a) Bhutan's national poverty line is set by the National Statistics Bureau using the cost of basic needs method and data from the Bhutan Living Standards Survey. First a food poverty line is calculated: the cost of a basket of food that provides the minimum daily calorie requirement for a person. An allowance for basic non-food needs - clothing, housing, education, health and so on - is then added to give the total poverty line, expressed in ngultrum per person per month. A person whose household consumption per person falls below this line is counted as poor.

b) Poverty is mainly rural because:
1. Most rural people depend on subsistence farming on small, steep plots with low productivity, and suffer crop losses from wildlife, pests and natural hazards.
2. Many villages are remote, with poor roads and limited access to markets, credit and services.
3. There are few non-farm jobs in rural areas, while towns offer wage employment.
4. Education and skills levels are lower in rural areas.
5. Young people migrate to towns, leaving the elderly and a shortage of farm labour.

c) Factors behind the fall in poverty:
1. Economic growth: hydropower-led growth increased government revenue and spending, and rising wages, construction jobs and remittances from family members in towns raised household incomes.
2. Rural infrastructure: farm roads, rural electrification and mobile phone coverage reached most gewogs, linking farmers to markets and making commercial farming (for example of potatoes, vegetables and cash crops) possible.
3. Social services: free health care and education reduced household costs and raised human capital.
4. Targeted programmes: programmes for the poorest households, land kidu and other kidu granted by His Majesty, and housing and livelihood support.
5. Decentralisation: capital grants to local governments under a resource allocation formula channelled more resources to poorer gewogs.
Note: the 2022 survey reported 12.4 percent poverty, but it used a new, higher poverty line, so it is not directly comparable with earlier figures."""),

dict(key="B5", real=True, type=B, topic="Public finance and the ngultrum peg",
 issues=["Re-laid out: part 2 (is the 2010 debt level sustainable?) left out as a repeat of BCSE 2018 Part B Q2; part 1 re-marked 8 -> 10 and part 3 re-marked 4 -> 10, with 'Discuss its advantages and disadvantages for Bhutan' added. Kept as history: the 2010-2011 grant share. GST: BBS, Bhutan rolls out GST https://www.bbs.bt/237285/ ; ICTD, Bhutan's GST rollout https://www.ictd.ac/publication/from-law-to-practice-bhutans-gst-rollout-and-lessons-for-small-digitalising-economies/"],
 stem="""a) Bhutan continues to depend on donor assistance to finance the socio-economic development programmes. During 2010-2011, about 43 % of the total expenditure was covered by grant. Suggest possible options to enhance domestic revenues and reduce donor dependence? (10 marks)

b) What are your views on the pegging of Bhutanese Ngultrum to Indian Rupees? Discuss its advantages and disadvantages for Bhutan. (10 marks)""",
 key_points=[("a) Tax measures: widen the tax base, reform and simplify taxes (e.g. a broad consumption tax such as the 5% GST, in force from 1 January 2026), better collection and fewer exemptions, reduce evasion", 4),
             ("a) Non-tax and sector revenue: hydropower exports, dividends from state-owned enterprises, tourism (sustainable development fee), mining royalties", 3),
             ("a) Grow the economy and private sector to enlarge the base; control recurrent spending and improve efficiency", 3),
             ("b) What the peg is: one ngultrum = one Indian rupee since 1974; INR circulates freely in Bhutan", 2),
             ("b) Advantages: stability and predictability for trade and investment with India (main partner), low exchange risk, imported low inflation, confidence, simplicity for a small economy", 4),
             ("b) Disadvantages: no independent monetary/ exchange-rate policy, imported Indian inflation and shocks, need for large INR reserves (rupee shortages), USD debt risk when INR falls; reasoned view", 4)],
 model="""a) Options to enhance domestic revenue and reduce donor dependence:
1. Tax reform: widen the tax base and simplify taxes; introduce a broad-based consumption tax (Bhutan's 5 percent Goods and Services Tax came into force on 1 January 2026, replacing sales tax); reduce unnecessary exemptions; strengthen tax administration and use digital systems to reduce evasion.
2. Hydropower: complete and commission projects on time so that electricity exports bring more revenue and dividends.
3. State-owned enterprises: improve their efficiency so they pay higher dividends and taxes.
4. Tourism and natural resources: earn more from high value tourism through the sustainable development fee, and from mining royalties and other resource rents managed sustainably.
5. Broaden the economy: support the private sector, cottage and small industries, agriculture and exports, so that incomes and the tax base grow.
6. Expenditure discipline: control recurrent spending, avoid waste and prioritise projects, so that revenue goes further.
Together these would reduce the share of spending financed by grants.

b) The ngultrum has been pegged one-to-one to the Indian rupee since it was introduced in 1974, and the rupee circulates freely in Bhutan.
Advantages:
1. India is Bhutan's largest trading partner and source of aid, loans and hydropower revenue, so a fixed rate removes exchange-rate risk and makes trade and investment simple and predictable.
2. It gives stability and confidence in the ngultrum for a small economy with limited capacity to manage a floating currency.
3. Hydropower export earnings and rupee loans match the currency of most imports.
Disadvantages:
1. Bhutan cannot run its own monetary and exchange-rate policy; Indian inflation and economic shocks pass directly into Bhutan.
2. The peg requires adequate rupee reserves; when they fall, as in 2012, the economy suffers a rupee shortage.
3. When the rupee weakens against the US dollar, Bhutan's dollar debt and imports from other countries become more expensive.
My view: for now the advantages outweigh the costs, because of the close economic ties with India; but Bhutan must manage reserves prudently, control credit and diversify exports to keep the peg sustainable."""),
]
