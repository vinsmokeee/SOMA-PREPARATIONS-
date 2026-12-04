"""ME General Paper III (Bhutan: socio-political institutions; socio-economic development since 1961), BCSE 2015 -
real paper (PDF sent by the founder; 5 pages, text layer intact, no graphs or tables; exam held 11 October 2015; 3 hours
+ 15 minutes reading). Joins the 2025 bank (pattern from me_general3_2025.py, ADDS_TO_PAPER).
Layout: 5 questions in Part A (any 2) and 7 in Part B (any 3), 20 marks each as 10 + 10 parts - marks as printed, no
re-marking needed. Only Part B questions are loaded: every Part A question repeats a newer live question.
Repeats (left out; the newer live question keeps the appearance):
('me-general-3', 'a) Father Cacella wrote: "He was the King and at the same time the Chief Lama", combining%', 2015, 'General Paper III 2015 Part A Q1 a)')
('me-general-3', "a) He is known as the 'Divine Madman' or the 'Maverick Saint'%", 2015, 'General Paper III 2015 Part A Q1 b)')
('me-general-3', 'a) He is the most well-known and influential person produced by Bhutan in its entire history%', 2015, 'General Paper III 2015 Part A Q2 a)')
('me-general-3', 'Lama Jangchub Tsondru, root teacher of Jigme Namgyel, foretold%', 2015, 'General Paper III 2015 Part A Q2 b)')
('me-general-3', 'His Majesty the King always mentions about the need to maintain a sacred bond%', 2015, 'General Paper III 2015 Part A Q3 a)')
('me-general-3', 'Although our Constitution provides a legal framework to foster the growth%', 2015, 'General Paper III 2015 Part A Q3 b)')
('me-general-3', 'b) His Majesty the King pronounced the mandates of successive governments%', 2015, 'General Paper III 2015 Part A Q4 a)')
('me-general-3', "a) Despite its importance in making Bhutan's democracy ever vibrant%", 2015, 'General Paper III 2015 Part A Q4 b)')
('me-general-3', "b) His Majesty the Fourth King Jigme Singye Wangchuck's reign from 1972 to 2006%", 2015, 'General Paper III 2015 Part A Q5')
('me-general-3', "Since 1961, Bhutan's development has been progressive, with commendable%", 2015, 'General Paper III 2015 Part B Q3')
('me-general-3', "%The country's working-age (15 years and above) population is 537,728%a) Discuss reasons for high unemployment%", 2015, 'General Paper III 2015 Part B Q4')
('me-general-3', "Hydropower is the mainstay of Bhutan's economy and has been driving growth%", 2015, 'General Paper III 2015 Part B Q7 a)')
  - A1 a) (how Zhabdrung shaped the political regime) = BCSE 2022 A a) (Zhabdrung as architect of the political system).
  - A1 b) (Drukpa Kunley's contribution to social and cultural life) = BCSE 2024 A a).
  - A2 a) (Pema Lingpa's cultural and religious contributions) = BCSE 2019 A2 a) (also close to BCSE 2023 A a)).
  - A2 b) (events leading to the Hereditary Monarchy in 1907, role of Jigme Namgyel) = BCSE 2024 A (events that led to
    the installation of Ugyen Wangchuck; also close to BCSE 2022 A a)).
  - A3 a) (challenges to the Tsa-Wa-Sum bond and how to keep it strong) = BCSE 2019 A4.
  - A3 b) (Article 9: changing family and community relationships, extended family, community vitality) = BCSE 2023 A
    (almost the same words).
  - A4 a) (strengthening democracy in accordance with GNH) = BCSE 2019 A2 b) (almost the same words).
  - A4 b) (three constraints of media organisations and remedies) = BCSE 2022 A a).
  - A5 (legacies of the Fourth King) = BCSE 2023 A b) (accomplishments of the Fourth King's 'Golden Era').
  - B3 (constraints on implementing development plans and policy recommendations) = BCSE 2022 B (pressing challenges
    and interventions).
  - B4 (reasons for unemployment and measures) = BCSE 2019 B6 a) (reasons for high youth unemployment and measures).
  - B7 a) (should Bhutan keep building hydropower?) = BCSE 2022 B (pros and cons of dependence on hydropower); also the
    same theme as BCSE 2018 B1 b), itself left out for the same reason.
Replaced by new parts of the same kind (marked in the question's issues):
  - B6 a) "Discuss three targeted intervention programs being implemented to reduce the poverty in rural areas" - out
    of date (the 2015 programmes of the 11th FYP have ended or changed) -> new a) on multidimensional poverty and kinds
    of support for the poorest rural households. Poverty figures: NSB Poverty Analysis Report 2022 (12.4%)
    https://www.nsb.gov.bt/2022-poverty-analysis-report-bhutan .
  - B7 a): repeat (see above) -> new a) on how tourism benefits communities and other sectors.
Kept as their own questions (different ask): B1 a) (how GNH differs from other development paradigms; BCSE 2020 B asks
pros and cons of GNH as a yardstick); B6 b) (practical measures to reverse rural-urban migration; BCSE 2019 B7 b) is
built on census graphs).
Dated stems kept, as history that can still be answered: B2 (11th FYP 2013-2018 goal), B5 (the 2012-2014 rupee
shortage, asked "in retrospect"), B7 b) (tourism in 2014; 1,488 MW installed capacity as printed).
Sources: ADB, Bhutan's Indian Rupee Shortage: Macroeconomic Causes and Cures https://www.adb.org/publications/bhutan-indian-rupee-shortage-macroeconomic-causes-and-cures ;
IDSA, The Rupee Crunch and India-Bhutan Economic Engagement https://idsa.in/publisher/issuebrief/the-rupee-crunch-and-india-bhutan-economic-engagement ;
NSB Poverty Analysis Report 2022 https://www.nsb.gov.bt/2022-poverty-analysis-report-bhutan ; GNH Centre Bhutan,
The 9 domains of GNH https://gnhcentrebhutan.org/?p=8118 ; Centre for Bhutan Studies, GNH https://bhutanstudies.org.bt/gross-national-happiness .
Model answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
A, B = "long_answer", "analytical"

BATCH = "ME Paper III (General): BCSE 2015, batch 2"
GROUP_TAG = "2015b2"
PAPER = "me-general-3"
SUBJECT = "bhutan-institutions-development"
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

Q = [
dict(key="B1", real=True, type=B, topic="GNH and development planning",
 stem=""""Gross National Happiness is more important than Gross National Product". His Majesty the Fourth Druk Gyalpo Jigme Singye Wangchuck

a) Bhutan's development is guided by the philosophy of Gross National Happiness (GNH). In your opinion, how is GNH different from other development paradigms? (10 marks)

b) Sustainable and equitable socio-economic development is one of the four pillars of GNH. Elucidate with examples how is this pillar integrated in the overall socio-economic development planning? (10 marks)""",
 key_points=[("a) Other paradigms: GDP/ growth-centred (income, consumption), basic needs, human development (HDI) - mainly material and measurable", 3),
             ("a) GNH differs: holistic wellbeing and happiness as the goal; growth only a means; four pillars and nine domains (psychological wellbeing, health, education, time use, culture, good governance, community vitality, ecology, living standards); balance of material and spiritual; GNH Index and policy screening; collective and future generations", 7),
             ("b) Meaning of the pillar: growth that lasts and is shared fairly (equity among people and regions)", 2),
             ("b) Integration: FYP objectives and NKRAs, GNH policy/ project screening tools, resource allocation formula for LGs (poverty, area, population), decentralisation, targeted poverty programmes, free health and education, rural infrastructure (farm roads, electricity), CSI and employment programmes, environmental safeguards (EIA, forest cover)", 8)],
 model="""a) Most development paradigms measure progress mainly by material output. The growth paradigm uses GDP and income per person; the basic-needs approach focuses on food, shelter and services; the human development approach adds health and education (HDI). All of these are useful, but they focus on what can be produced and consumed.
GNH is different in several ways:
1. Goal: the purpose of development is the happiness and wellbeing of people; economic growth is only a means, not the end.
2. Holistic: it balances material and spiritual needs through four pillars - sustainable and equitable socio-economic development, conservation of the environment, preservation and promotion of culture, and good governance - and nine domains, including psychological wellbeing, time use, community vitality and cultural diversity, which GDP ignores.
3. Measurement and policy: Bhutan measures wellbeing through the GNH Index and screens policies and projects with GNH tools before approval.
4. Sustainability and the collective: it considers future generations and the community, not only individual consumption today.
5. It accepts limits: for example, keeping forest cover and limiting tourism numbers even if that means less income.

b) This pillar means that the economy should grow in a way that can be sustained over time and that its benefits are shared fairly among people and regions.
How it is integrated into planning:
1. Five Year Plans set objectives and national key result areas for growth, jobs, poverty reduction and reduced inequality, and every plan and project is screened with GNH tools.
2. Equitable distribution: the resource allocation formula gives local governments capital grants according to population, area, poverty and other factors, so poorer and remote gewogs receive more; decentralisation lets communities choose their own priorities.
3. Social services for all: free basic health care and education ensure that everyone can share in development.
4. Rural infrastructure: farm roads, rural electrification, water supply and mobile coverage reach remote villages.
5. Targeted poverty programmes for the poorest households and kidu for the vulnerable.
6. Employment and enterprise programmes, support for cottage and small industries and priority sector lending.
7. Sustainability: environmental impact assessments, the constitutional 60 percent forest cover, and prudent debt management so that growth does not harm future generations."""),

dict(key="B2", real=True, type=B, topic="Self-reliance and the Five Year Plans",
 issues=["Kept as history: the 11th Five Year Plan ran 2013-2018; the concepts asked are still taught."],
 stem="""The overarching goal of the 11th Five Year Plan is to achieve "self-reliance and inclusive green socio-economic development".
a) What do you understand by 'self-reliance', 'inclusive development' and 'green development'? Explain clearly with relevant examples. (10 marks)
b) In your opinion, what circumstances motivated Bhutan to accord high importance to pursue the self-reliance objective? (10 marks)""",
 key_points=[("a) Self-reliance: ability to meet national development needs from own resources, at minimum domestic revenue covering recurrent expenditure; example - hydropower and tax revenue, less aid dependence", 4),
             ("a) Inclusive development: benefits reach all - poor, rural, women, youth, disabled; examples - targeted poverty programmes, rural roads, free services, LG grants", 3),
             ("a) Green development: growth with low environmental impact; examples - clean hydropower, forest cover, carbon neutrality, organic farming, electric vehicles, high-value low-volume tourism", 3),
             ("b) Circumstances: heavy dependence on grants and loans (India and other partners), aid expected to decline as income rose and LDC graduation approached, rising public debt from hydropower loans, the 2012 rupee shortage and trade deficit", 6),
             ("b) Also: sovereignty and security (small landlocked country), dignity and freedom to follow own GNH path, sustainability for future generations; Royal vision of standing on our own feet", 4)],
 model="""a) Self-reliance means the ability of a nation to meet its development needs with its own resources and to take its own decisions without depending on others. The 11th Plan defined it in practical terms as at least being able to meet recurrent (current) expenditure from domestic revenue. Examples: revenue from hydropower exports and taxes paying for salaries and services; domestic production of food reducing imports.
Inclusive development means growth whose benefits reach every section of society - the poor, rural people, women, youth, persons with disabilities and remote regions - so that no one is left behind. Examples: farm roads and electricity to remote villages, free health and education, targeted support for the poorest households, and capital grants to every gewog.
Green development means growth that conserves the environment and uses resources sustainably, keeping emissions and waste low. Examples: clean hydropower, the constitutional 60 percent forest cover, Bhutan's carbon-neutral commitment, organic farming, electric vehicles and 'high value, low volume' tourism.

b) Several circumstances made self-reliance a high priority:
1. Aid dependence: since 1961 Bhutan's plans had been financed largely by grants from India and other partners; a nation that depends on others for its budget is vulnerable.
2. Declining aid: as Bhutan's income rose and it approached graduation from the LDC category, grants and concessional loans were expected to fall.
3. Rising debt: large loans for hydropower projects increased public debt, and repayments would need domestic revenue.
4. The rupee shortage of 2012 and the persistent trade deficit showed how dependent the economy was on imports and outside money.
5. Sovereignty and security: for a small, landlocked country, economic independence is part of political independence.
6. Dignity and GNH: self-reliance allows Bhutan to follow its own development path and values; His Majesty has spoken of the need for Bhutan to stand on its own feet.
7. Responsibility to future generations, so that they do not inherit debt and dependence."""),

dict(key="B5", real=True, type=B, topic="The Indian rupee shortage",
 issues=["Sources: ADB, Bhutan's Indian Rupee Shortage: Macroeconomic Causes and Cures https://www.adb.org/publications/bhutan-indian-rupee-shortage-macroeconomic-causes-and-cures ; IDSA https://idsa.in/publisher/issuebrief/the-rupee-crunch-and-india-bhutan-economic-engagement"],
 stem="""Although the situation of Indian Rupee (INR) reserve has significantly improved lately the shortage of INR in the last three years has especially impacted the growth of private sector.
a) What, in your opinion, were the main causes of the INR shortfall in Bhutan? (10 marks)
b) In retrospect, what monetary, fiscal and other measures could have reduced the shortage of INR in the country? (10 marks)""",
 key_points=[("a) Structural: most imports from India, small export base, persistent trade deficit with India; ngultrum pegged to INR", 3),
             ("a) Credit boom: rapid growth of bank credit for housing, vehicles and trade, fuelling imports; excessive monetary growth", 3),
             ("a) Hydropower construction imports and government spending; hydropower revenue lagging; inflation differential; reserve management (INR reserves mostly from India, USD not easily converted)", 4),
             ("b) Monetary: tighter credit and prudential limits earlier, control of credit to import-heavy consumption, managing liquidity, better reserve management", 4),
             ("b) Fiscal: restraint in government spending, especially import-intensive; taxes on vehicles and luxury imports; borrowing arrangements (INR line of credit)", 3),
             ("b) Other: import substitution and export promotion (CSIs, agriculture), better data and coordination between RMA and MoF, early warning", 3)],
 model="""a) Bhutan's ngultrum is pegged one-to-one to the Indian rupee, and India is its main trading partner. The rupee shortage of 2012-2014 had several causes:
1. Structural trade deficit: Bhutan imports most of its food, fuel, vehicles, construction materials and consumer goods from India, while its exports apart from electricity are small, so more rupees leave than come in.
2. Credit boom: bank lending grew very fast, much of it for housing, vehicles and trade; this credit was spent largely on imports from India. Excessive monetary growth increased demand for rupees.
3. Hydropower construction: large projects imported equipment and services from India before they began earning revenue.
4. Government spending: high public expenditure, much of it import-intensive, added to the demand.
5. Reserve management: Bhutan's reserves held a large share in US dollars and other currencies, while rupee inflows depended on Indian grants, loans and electricity sales; converting dollars to rupees was costly.
6. An inflation gap with India also affected competitiveness.

b) In retrospect, these measures could have reduced the shortage:
Monetary measures: the Royal Monetary Authority could have tightened credit growth earlier, set prudential limits on lending for vehicles, housing and trade before the crisis, managed liquidity actively and kept a larger buffer of rupee reserves. (In 2012 banks suspended housing and vehicle loans, but only after reserves had fallen sharply.)
Fiscal measures: the government could have restrained import-intensive spending, raised taxes on vehicles, fuel and luxury imports, and arranged rupee credit lines with India in advance rather than in an emergency.
Other measures: promote import substitution (food, construction materials, CSIs) and exports other than electricity; encourage tourism and other foreign-exchange earners; improve data on balance of payments and coordinate RMA and Ministry of Finance policy; and set up an early-warning system so that falling reserves are noticed in time. Careful, timely and targeted action would have avoided the sudden import bans and credit freeze that hurt the private sector."""),

dict(key="B6", real=True, type=B, topic="Poverty and rural-urban migration",
 issues=["Part a) is new: the real a) (three targeted poverty intervention programmes 'being implemented' in 2015) is out of date. Source for poverty figures: NSB, Poverty Analysis Report 2022 (12.4% in 2022) https://www.nsb.gov.bt/2022-poverty-analysis-report-bhutan"],
 stem="""During the fourth SAARC ministers' meeting on poverty alleviation in Thimphu, the Prime Minister of Bhutan declared that the government has identified 3,154 poorest households in the country. Poverty is a multidimensional issue requiring concerted efforts from many actors.
a) Explain why poverty is described as multidimensional, and discuss three kinds of support that can help the poorest rural households move out of poverty. (10 marks)
b) Unchecked rural-urban migration has led to ancestral farmlands fallow and homes empty (goongtong) in some parts of our country. Suggest three practical measures to reverse rural-urban migration in the country. (10 marks)""",
 key_points=[("a) Multidimensional: poverty is more than low income - also deprivation in health, education, housing, water and sanitation, assets, access to services and voice; measured by income poverty line and Multidimensional Poverty Index; Bhutan's poverty rate 12.4% in 2022 (NSB PAR 2022), higher in rural areas", 4),
             ("a) Three kinds of support, e.g.: livelihoods (land, inputs, irrigation, livestock, skills and credit); access to services (roads, housing, water, health and education, scholarships); social protection (kidu, allowances for elderly/ disabled) and community/ CSO partnerships; explained", 6),
             ("b) Measure 1 explained (e.g. making farming profitable - irrigation, mechanisation, markets, wildlife protection, insurance)", 3),
             ("b) Measure 2 explained (e.g. rural services and infrastructure - roads, internet, schools, health, water)", 3),
             ("b) Measure 3 explained (e.g. non-farm rural jobs - CSIs, agro-processing, rural tourism, decentralised offices, incentives for youth; land leasing of fallow land)", 4)],
 model="""a) Poverty is multidimensional because it is not only a lack of income. Poor households also suffer deprivations in health, nutrition, education, housing, safe water and sanitation, assets, access to roads and markets, and a voice in decisions. Bhutan therefore measures poverty both by an income (consumption) poverty line and by a Multidimensional Poverty Index. According to the NSB Poverty Analysis Report 2022, 12.4 percent of the population lived below the national poverty line in 2022, with poverty much higher in rural areas. Because the causes are many, the remedies must come from many actors - government, local governments, CSOs, the private sector and communities.
Three kinds of support for the poorest rural households:
1. Livelihood support: land (including land kidu), seeds, livestock, irrigation, fencing against wildlife, skills training and small credit so families can earn more from farming and small businesses.
2. Access to services and infrastructure: farm roads, safe housing, drinking water, electricity, and free health care and education, with scholarships so children of poor families complete school and break the cycle of poverty.
3. Social protection and community support: kidu and allowances for elderly, disabled and destitute people, insurance against crop and livestock losses, and partnership with CSOs such as Tarayana Foundation that work directly with poor villages.

b) Three practical measures to reverse rural-urban migration:
1. Make farming profitable and attractive: irrigation, farm mechanisation and labour-saving tools, protection from wildlife, crop insurance, cooperatives, cold storage and assured markets, so that young people can earn a good living on the land. Fallow land could be leased to youth groups and cooperatives.
2. Bring services and infrastructure to villages: good roads, reliable internet, water, quality schools and health facilities - the lack of these is a major reason people leave.
3. Create non-farm jobs in rural areas: cottage and small industries, agro-processing, rural tourism and homestays, and decentralised government offices and institutions, with start-up incentives and credit for youth who settle or return to their villages.
Together these measures would make rural life a choice rather than something to escape."""),

dict(key="B7", real=True, type=B, topic="Tourism",
 issues=["Part a) is new: the real a) (should Bhutan keep building hydropower projects?) was left out as a repeat of BCSE 2022 Part B (pros and cons of dependence on hydropower)."],
 stem="""Hydropower and Tourism are two of the Five Jewels of our economy.
a) Explain how tourism benefits local communities and other sectors of Bhutan's economy, with examples. (10 marks)
b) Tourism is the second largest revenue earner for the country in 2014. It also generates significant employment. However, it is evident that most of the visitors are largely concentrated in the western part of Bhutan. Suggest appropriate strategies to promote tourism beyond the western region in the country. (10 marks)""",
 key_points=[("a) Foreign exchange and government revenue (Sustainable Development Fee), funding for social services", 2),
             ("a) Jobs and incomes: guides, hotels, drivers, cooks; homestays and farm stays for rural households", 3),
             ("a) Linkages: agriculture (food supply), handicrafts and textiles, transport and aviation, construction, cultural events and festivals; preservation of culture and environment as assets", 3),
             ("a) Examples and note on fair sharing of benefits", 2),
             ("b) Reasons for concentration: airport at Paro, roads and travel time, facilities, marketing of western sites, itineraries", 2),
             ("b) Strategies: infrastructure (domestic airports - Yonphula, Bumthang, Gelephu; roads, hotels), new products (festivals, trekking, birding, cultural trails, Trans Bhutan Trail), entry via Samdrup Jongkhar/ Gelephu, incentives (lower fees/ discounts for east and south), community-based tourism and homestays, marketing, training local people", 8)],
 model="""a) Tourism benefits Bhutan in many ways:
1. Foreign exchange and revenue: tourists pay in foreign currency, and the Sustainable Development Fee and taxes add to government revenue, which funds free health care, education and conservation.
2. Jobs and incomes: tourism employs guides, drivers, hotel and restaurant workers, cooks and tour operators, many of them young people. Rural households earn from homestays and farm stays, pack animals on treks and selling local products.
3. Links with other sectors: hotels buy vegetables, dairy and meat from farmers; tourists buy handicrafts, textiles and souvenirs, supporting weavers and artisans; transport, aviation and construction grow with tourism.
4. Culture and environment: because tourists come to see festivals, dzongs and nature, tourism gives communities a reason and resources to preserve their culture and environment. Examples include the tshechus of Paro and Bumthang, homestays in Haa and Phobjikha, and trekking routes such as the Snowman and Druk Path.
To be fair, the benefits should reach rural communities, not only a few operators in the main towns.

b) Visitors concentrate in the west because the only international airport is at Paro, the main roads and hotels are in Paro, Thimphu and Punakha, travel to the east takes many days, and marketing focuses on western sites.
Strategies to spread tourism:
1. Infrastructure: improve domestic air services to Bumthang, Yonphula and Gelephu, upgrade roads, and develop quality accommodation in central, eastern and southern dzongkhags.
2. Entry points: promote travel through Samdrup Jongkhar and Gelephu so tourists can start or end in the east and south.
3. New products: eastern festivals, textiles of Khoma and Radhi, birding in Zhemgang and the south, trekking, cultural and spiritual trails, community-based ecotourism and heritage routes.
4. Incentives: lower fees, discounts or longer stays for visits to eastern and southern dzongkhags, and incentives for operators who develop products there.
5. Community-based tourism: homestays and local guiding so that villagers benefit directly.
6. Marketing and training: promote these regions abroad and train local people in hospitality and guiding.
These steps would spread benefits more evenly and reduce pressure on western sites."""),
]
