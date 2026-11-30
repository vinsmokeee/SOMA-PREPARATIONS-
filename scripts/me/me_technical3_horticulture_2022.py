"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026;
RCSC file name "Hoticulture").
Standard pattern, same as the 2025 Horticulture paper (the latest), so it is ADDED to the pattern. The 2022 layout already
matches it (30 MCQ x 1, 4 SAQ x 5, two 50-mark cases): no marks changed. Part II heading says five questions but the paper
has four (x 5 marks). No figures in this paper. MCQs rebuilt by hand from the PDF text (the automatic parse failed).
Fixed: MCQ 26 'Heath' -> 'Health'.
Replaced by new MCQs (marked new): 2 (Bhutan award fact - which Japanese national received the Order of Merit (Gold) in
2014 could not be confirmed), 12 (St. George is a grape rootstock known for phylloxera/ drought tolerance, not wilt or
powdery mildew - no correct option), 13 (opinion - several crops defensible in place of apple), 20 (two statements
arguable: 'no enzyme can degrade sporopollenin' and 'viable for months because of sporopollenin'), 28 (two pairs
doubtful: 'Cauliflower - scooping' and 'Cucurbits - Metazania').
SAQ 2 (fill in the blanks): blanks b) (Rio de Janeiro variety), c) (best apple pollinizer - several accepted) and e)
(citrus flavour compound - limonene/ citral/ naringin all arguable) replaced by new blanks of the same kind; a) and d)
are the paper's own.
No repeats of questions already live for Horticulture.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2022, batch 1"
GROUP_TAG = "horti2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Horticulture", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{"n": 1, "stem": "Big data will play a greater role than ever before in transforming the horticulture industry. Following are the importance of big data in horticulture EXCEPT", "opts": ["Risk assessment", "Crop management", "Greenhouse construction", "Supply chain management"]},
{"n": 2, "stem": "_____________ is a Japanese National who has played pivotal role in Horticulture Development in the country especially in the East. He was awarded the National Order of Merit (Gold) by His Majesty the King in 2014.", "opts": ["Dasho Keiji Nishioka", "Mr. Yuichi Tomiyasu", "Mr. Watanabe Kozo", "Mr. Yoichiro Ishihara"]},
{"n": 3, "stem": "Agriculture 4.0 is future of farming technology. Which of the following is not a part of Agriculture 4.0?", "opts": ["Precision Agriculture", "Big data", "IoT", "LoI"]},
{"n": 4, "stem": "Miyazaki ____________ is one of the most expensive fruits in the world fetching up to Nu 2.5 lakhs per Kilogram.", "opts": ["Apple", "Mango", "Macadamia", "Prickly custard apple"]},
{"n": 5, "stem": "The word ‘Brix’ is related to:", "opts": ["Sunflower", "Sugarcane", "Rice", "Potato"]},
{"n": 6, "stem": "Whiptail of Cauliflower is caused due to the deficiency of:", "opts": ["Mo", "Cl", "Na", "Ca"]},
{"n": 7, "stem": "Consider the following statements:\nI. Lime is used for correcting the soil acidity.\nII. Gypsum is used for the reclamation of alkaline soils.", "opts": ["Only statement I is correct", "Only statement II is correct", "Both statements I & II are correct", "Both statements I & II are incorrect"]},
{"n": 8, "stem": "Diversification in horticulture has the following advantage(s):", "opts": ["Produce higher biomass per unit area.", "Are highly remunerative for replacing subsistence farming.", "Have potential for improvement of wastelands through planned strategies.", "All of the above"]},
{"n": 9, "stem": "Match the following and choose the correct answer.\n1. Vitamin A - A. Present in bones and teeth\n2. Vitamin D - B. Antihemorrhagics\n3. Vitamin K - C. Scurvy\n4. Ca - D. Rickets\n5. Vitamin C - E. Night blindness", "opts": ["1 and E, 2 and D, 3 and B, 4 and A, 5 and C", "1 and A, 2 and D, 3 and E, 4 and A, 5 and B", "1 and D, 2 and A, 3 and B, 4 and E, 5 and C", "1 and B, 2 and C, 3 and D, 4 and E, 5 and A"]},
{"n": 10, "stem": "Black heart of potato is caused by:", "opts": ["Algae", "Fungi", "Bacteria", "Poor ventilation in storage"]},
{"n": 11, "stem": "_______________ is the value of next best alternatives forgone.", "opts": ["Minimum cost", "Opportunity cost", "Isoquant", "Marginal cost"]},
{"n": 12, "stem": "St. George is rootstock of ____________ and resistant to ____________.", "opts": ["Grapes, Wilt", "Grapes, Powdery mildew", "Banana, Wilt", "Banana, bunchy top"]},
{"n": 13, "stem": "Apple production as well as quality has drastically reduced in the last few years. There is an urgent need to replace apples with some high value fruit crops. Which fruit crop would you recommend in place of apple?", "opts": ["Avocado", "Peach", "Almond", "Macadamia nut"]},
{"n": 14, "stem": "Inhibition of seed germination due to lack of water is known as:", "opts": ["Seed dormancy", "Seed vigour", "Quiescence", "Vernalization"]},
{"n": 15, "stem": "An oriental fungus has a long history of use for promoting health and longevity in Asian countries especially in countries like China and Japan. Off late, it is gaining popularity among the Bhutanese mushroom growers. Which mushroom is described above?", "opts": ["Tricholoma matsutake", "Lentinula edodes", "Cordyceps sinensis", "Ganoderma lucidum"]},
{"n": 16, "stem": "Under the Royal Command of His Majesty The King, the Ministry of Agriculture and Forests in partnership with the De-Suung National Service has embarked on a project which is of national importance in March, 2022. What was the project?", "opts": ["Million Tree Plantation Project", "Million Fruit Tree Plantation Project", "Million Bodhi Tree Plantation Project", "Million Cherry Plantation Project"]},
{"n": 17, "stem": "Which of the following is non-edible mushroom?", "opts": ["Shiitake", "Oyster", "Ganoderma", "None of the above"]},
{"n": 18, "stem": "Which one of the following is INCORRECT?", "opts": ["Zn - Trace mineral", "Mo - Regulate plant functions", "N - drive plant growth and grain yields", "P - Comprises 95% of plant’s tissues"]},
{"n": 19, "stem": "All of the following are the advantages of cryopreservation EXCEPT?", "opts": ["It contributes to the preservation of biological materials", "The genetic integrity of the materials is stored", "It is a new technology in Bhutan and it is difficult to implement", "The shelf life of the genetic materials can be stored for a longer time"]},
{"n": 20, "stem": "Which of the following statement is WRONG?", "opts": ["Pollen wall has cavities containing proteins", "No enzyme can degrade sporopollenin", "Pollen grains are well represented in fossil strata due to sporopollenin", "Pollen grains remain viable for several months because their outer covering is made of sporopollenin"]},
{"n": 21, "stem": "In C4 plants, the bundle sheath cells", "opts": ["have thin walls to facilitate gaseous exchange.", "have a high density of chloroplasts.", "have large intercellular spaces.", "are rich in PEP carboxylase."]},
{"n": 22, "stem": "The toughening effect of canned beans is due to:", "opts": ["Cu", "Fe", "Ca", "Tannin"]},
{"n": 23, "stem": "The horticultural crops can be propagated both sexually and asexually. Which of the following is sexual method of propagation?", "opts": ["Grafting", "Budding", "Seeds", "Cutting"]},
{"n": 24, "stem": "In an agricultural credit system, which of the following is/are the principles of credit?", "opts": ["Principle of productive purpose", "Principle of productivity", "Principle of personality", "All of the above"]},
{"n": 25, "stem": "The organic matter content of the soil varies with:", "opts": ["Vegetation", "Climate", "Biological activities", "All of the above"]},
{"n": 26, "stem": "Which of the following are principles of organic agriculture? (I: Health, II: Ecology, III: Care, IV: Supporting)", "opts": ["I, II & III", "II & III", "I, III & IV", "All of the above"]},
{"n": 27, "stem": "Given below are two statements:\nStatement I: Pinching of the terminal portion of plant minimizes apical dominance and increase side shoots.\nStatement II: Apical dominance is prominent in root crops.\nIn light of the above statements, choose an appropriate answer from the options given below", "opts": ["Statements I and II are correct", "Statements I and II are incorrect", "Statement I is correct and statement II is incorrect", "Statement I is incorrect and statement II is correct"]},
{"n": 28, "stem": "Which one of the following is NOT CORRECT?", "opts": ["Cauliflower - Scooping", "Cucurbits - Metazania", "Carrot - Carotenoids", "Radish - Whiptail"]},
{"n": 29, "stem": "Anther culture is usually used for the production of:", "opts": ["Diploid plants", "Haploid plants", "Tetraploid plants", "Triploid plants"]},
{"n": 30, "stem": "Which one is NOT a Japanese Garden?", "opts": ["Tea garden", "Flat garden", "Terrace garden", "Sand garden"]}
]"""
KEY = {
    1: ("c", "Big data helps risk assessment, crop management and supply chains; greenhouse construction is an engineering task."),
    3: ("d", "Agriculture 4.0 uses precision agriculture, big data and the Internet of Things; 'LoI' is not a technology."),
    4: ("b", "Miyazaki mango ('Taiyo no Tamago', egg of the sun) is among the most expensive fruits."),
    5: ("b", "Degrees Brix measure soluble sugar content, used for sugarcane juice (and fruit ripeness)."),
    6: ("a", "Whiptail of cauliflower is caused by molybdenum deficiency, mostly in acid soils."),
    7: ("c", "Lime corrects soil acidity; gypsum reclaims alkaline (sodic) soils."),
    8: ("d", "Diversification gives more biomass, better income than subsistence farming and can improve wastelands."),
    9: ("a", "Vitamin A - night blindness; D - rickets; K - antihaemorrhagic; Ca - bones and teeth; C - scurvy."),
    10: ("d", "Black heart is a physiological disorder from oxygen shortage (poor ventilation, high temperature) in storage."),
    11: ("b", "Opportunity cost is the value of the next best alternative forgone."),
    14: ("c", "Quiescence: a viable seed does not germinate only because conditions such as water are lacking."),
    15: ("d", "Ganoderma lucidum (reishi/ lingzhi) is the traditional health and longevity mushroom now grown in Bhutan."),
    16: ("b", "In March 2022 the Ministry and De-Suung began the Million Fruit Tree Plantation Project under Royal Command."),
    17: ("c", "Ganoderma is woody and not eaten as food (used as extract/ tea); shiitake and oyster are edible."),
    18: ("d", "Carbon, hydrogen and oxygen make up about 95% of plant dry matter, not phosphorus."),
    19: ("c", "Being new and difficult to implement is a limitation, not an advantage."),
    21: ("b", "Kranz anatomy: bundle sheath cells are thick-walled, without intercellular spaces, and rich in chloroplasts; PEP carboxylase is in the mesophyll."),
    22: ("c", "Calcium (hard water) forms calcium pectate and toughens canned beans."),
    23: ("c", "Seeds come from sexual reproduction; grafting, budding and cuttings are asexual."),
    24: ("d", "Principles of farm credit include productive purpose, personality and productivity (with phased disbursement, proper utilisation, repayment)."),
    25: ("d", "Soil organic matter depends on vegetation, climate and biological activity (also texture, drainage, management)."),
    26: ("a", "IFOAM's four principles: health, ecology, fairness and care."),
    27: ("c", "Pinching removes the apex and encourages side shoots; apical dominance is a shoot feature, not typical of root crops."),
    29: ("b", "Anther (pollen) culture gives haploid plants."),
    30: ("c", "Japanese garden styles include tea, flat (hiraniwa), hill and dry sand (karesansui) gardens; terrace garden is not one."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The Japanese agricultural expert who worked in Bhutan from 1964 until his death in 1992 and was given the title 'Dasho' is", ["Keiji Nishioka", "Masanobu Fukuoka", "Norman Borlaug", "M.S. Swaminathan"], "a",
            "Dasho Keiji Nishioka (JOCV/ Colombo Plan) introduced improved vegetable, fruit and rice farming in Paro and eastern Bhutan."),
    new_mcq(2, T, "M9 is a well-known dwarfing rootstock of", ["apple", "grape", "mango", "citrus"], "a",
            "Malling 9 (M9) is the standard dwarfing apple rootstock for high-density orchards."),
    new_mcq(3, T, "Which of the following fruit crops needs many winter chilling hours and is best suited to temperate areas?", ["Apple", "Mango", "Banana", "Papaya"], "a",
            "Apple needs winter chilling to break bud dormancy; mango, banana and papaya are tropical/ subtropical."),
    new_mcq(4, T, "The tough outer wall (exine) of the pollen grain is made mainly of", ["sporopollenin", "cellulose", "pectin", "lignin"], "a",
            "Exine is made of sporopollenin, one of the most resistant organic materials; the intine is cellulose and pectin."),
    new_mcq(5, T, "Buttoning, whiptail and riciness are physiological disorders of", ["cauliflower", "carrot", "tomato", "potato"], "a",
            "All three are well-known disorders of cauliflower curds."),
    saq(1, T, "Enlist and describe in brief the factors responsible for unfruitfulness in fruit crops. (5 marks)",
        [("Internal/ genetic: self-incompatibility, sterility (pollen/ ovule abortion, impotent pollen), dichogamy, heterostyly, embryo abortion", 2),
         ("Physiological/ nutritional: poor C:N ratio, nutrient deficiency (N, B, Zn), plant age/ excessive vigour, hormonal imbalance, alternate bearing", 1.5),
         ("External: frost/ high temperature/ rain or wind at flowering, lack of pollinators or pollinizer trees, pests and diseases, faulty pruning, water stress", 1.5)],
        "Unfruitfulness is the failure of a tree to flower, set or hold fruit. Internal (genetic) factors: self-incompatibility (e.g. many apple, pear, almond cultivars need a pollinizer); sterility from pollen or ovule abortion or impotent pollen; dichogamy (male and female parts mature at different times, e.g. avocado, walnut); heterostyly; embryo abortion. Physiological and nutritional factors: an unfavourable carbohydrate:nitrogen ratio (too much nitrogen gives vegetative growth), deficiency of nutrients such as boron and zinc, juvenility or excessive vigour, hormonal imbalance and alternate (biennial) bearing. External factors: frost, very high temperature, rain or strong wind at flowering which damage flowers or stop bee activity; lack of pollinating insects or pollinizer trees in the orchard; pests and diseases of flowers and fruit; wrong pruning (removing fruiting wood) and water stress at critical stages."),
    saq(2, T, """Fill in the blanks.
a) The process of producing several identical copies of a gene sequence is known as _________. (1 mark)
b) The gaseous plant hormone mainly responsible for fruit ripening is _________. (1 mark)
c) Development of fruit without fertilisation, giving seedless fruit, is called _________. (1 mark)
d) Application of fertilizer along with the irrigation is known as _________. (1 mark)
e) The branch of horticulture that deals with fruit growing is called _________. (1 mark)""",
        [("a) Gene cloning/ PCR (polymerase chain reaction, DNA amplification)", 1), ("b) Ethylene", 1), ("c) Parthenocarpy", 1), ("d) Fertigation", 1), ("e) Pomology", 1)],
        """a) Gene cloning - in the laboratory usually by the polymerase chain reaction (PCR), which amplifies a gene sequence into many identical copies.
b) Ethylene.
c) Parthenocarpy (e.g. banana, seedless cucumber).
d) Fertigation.
e) Pomology.""", issues=["Blanks b, c and e are new (marked new), replacing the paper's uncertain blanks (Rio de Janeiro variety, best apple pollinizer, citrus flavour compound)."]),
    saq(3, T, "Describe at least five ways a farmer can increase crop production. (5 marks)",
        [("Any five, 1 mark each with a short description: improved/ high-yielding/ hybrid varieties and quality seed or planting material; balanced and timely nutrients (soil testing, organic manure); assured irrigation (drip, sprinkler); integrated pest and disease management; good agronomy (spacing, timely planting, weeding, pruning, training); protected cultivation/ off-season production; mechanisation; crop rotation/ intercropping; soil and water conservation; post-harvest care to cut losses", 5)],
        "(1) Use improved, high-yielding or hybrid varieties and healthy certified seed or planting material suited to the agro-ecological zone. (2) Apply balanced nutrients based on soil tests, combining farmyard manure or compost with fertilisers at the right time. (3) Ensure timely irrigation, using efficient methods such as drip or sprinkler. (4) Control pests, diseases and weeds through integrated pest management. (5) Follow good practices - correct spacing and plant population, timely sowing, pruning and training of fruit trees, mulching. Others: protected cultivation (polyhouses) for off-season crops, crop rotation and intercropping, farm mechanisation to save labour, soil and water conservation on slopes, and better post-harvest handling to reduce losses."),
    saq(4, T, "Describe various cropping systems with at least one advantage each. (5 marks)",
        [("Monocropping/ sole cropping - easy management, mechanisation", 1), ("Mixed cropping and intercropping (row/ strip/ relay) - insurance against failure, better use of resources, extra income", 1.5),
         ("Sequential/ multiple cropping, crop rotation - more crops per year, soil fertility, breaks pest cycles", 1.5), ("Multi-storey/ agroforestry/ orchard-based systems (cover crops, fruit + vegetables) - uses vertical space, soil protection", 1)],
        "Monocropping (sole cropping): one crop on the same land each season - simple to manage and mechanise. Mixed cropping: two or more crops sown together without rows - insurance against total crop failure. Intercropping (row, strip or relay): two or more crops in definite rows, e.g. vegetables between young fruit trees - better use of land, light and nutrients and extra income before the orchard bears. Sequential (multiple/ double) cropping: two or more crops one after another in a year - higher cropping intensity and income. Crop rotation: different crops in succession, e.g. legumes after cereals - maintains soil fertility and breaks pest and disease cycles. Multi-storey cropping and agroforestry: crops of different heights together, e.g. areca nut with black pepper and pineapple - uses vertical space and protects the soil."),
]
C1 = """CASE I
Russia's war in Ukraine is preventing grain from leaving the "breadbasket of the world" and making food more expensive across the globe, threatening to worsen shortages, hunger, and political instability in developing countries (Aljazeera news)."""
C2 = """CASE II
Our food supply system is largely dependent on import. However, on the other hand, Bhutan has a huge area of fallow lands that can be revived for food production to meet the growing demand for food and nutrition supply."""
Q += case("horti2022", 1, T, C1, items=[
    ("1. How do you think Russia's war in Ukraine would affect essential commodity supplies to Bhutan and why or why not?", 10,
     [("Stand taken: yes, indirectly - Bhutan imports most essential foods and fuel, largely through India", 2),
      ("Effects: higher global prices of wheat, edible oil, fertiliser and fuel passed on to Bhutan; export restrictions by supplying countries (e.g. India's wheat export curbs 2022); transport cost rise; inflation", 5),
      ("Why: import dependence, small market, fuel and fertiliser link to farm costs; foreign currency (INR/ USD) pressure; vulnerable groups hit hardest", 3)],
     "Yes, mostly indirectly. Bhutan imports much of its rice, wheat flour, edible oil, pulses, fuel and fertiliser, mainly through India. Russia and Ukraine are major exporters of wheat, sunflower oil and fertiliser and Russia of oil and gas, so the war raised world prices; India and other countries imposed export restrictions to protect their own supplies, and these reach Bhutan as higher prices, occasional shortages and higher transport costs. Fuel and fertiliser costs raise the cost of farming and distribution, adding to inflation and pressure on foreign currency reserves. Poor and urban households, who buy most of their food, are hit hardest. Bhutan is not directly dependent on Ukrainian grain, so it is affected through prices and its suppliers rather than direct loss of supply."),
    ("2. Do you think Bhutan should focus on food security and food self-sufficiency?", 5,
     [("Stand: yes (or a balanced view of self-reliance plus trade)", 1), ("Reasons: high import dependence and price shocks, landlocked/ single trade route, nutrition, rural income and jobs, sovereignty; balance with comparative advantage - produce staples and vegetables, trade for the rest", 4)],
     "Yes. Bhutan depends on imports for a large share of its staples, vegetables and meat, so global shocks such as the war, the COVID-19 border closures or export bans by neighbours threaten supply and raise prices. Being landlocked with one main trade route adds to the risk. Producing more food locally improves nutrition, creates rural jobs and income, reduces the trade deficit and keeps foreign currency at home. Complete self-sufficiency in everything is not realistic, so the focus should be food security: produce staples, vegetables, fruits and livestock products where Bhutan has the land and climate, keep strategic food reserves, and trade for the rest."),
    ("3. Suggest strategies and way forward for Bhutan to tackle the challenges assuming a scenario in which the supply or export of essential commodities by the countries around the world are banned.", 20,
     [("Immediate: strategic food reserves (FCB), rationing/ fair distribution, price control, protection of vulnerable households", 4), ("Production: revive fallow land, irrigation, quality seed and planting material, farm mechanisation, protected (off-season) cultivation, high-yielding varieties, land pooling/ commercial farms", 6),
      ("Inputs and self-reliance: local seed and fertiliser (compost, biofertiliser), animal feed, renewable energy for farming", 3), ("Post-harvest and markets: storage (cold stores), processing and preservation, aggregation and transport, FCB buy-back", 3), ("Policy and people: incentives, credit, youth and De-Suung engagement, HWC control, diet diversification to local foods, research and extension", 4)],
     "Immediate measures: release and manage strategic reserves held by the Food Corporation of Bhutan, distribute fairly (rationing if needed) and control prices, with support for the poor. Increase production: bring fallow and under-used land back into use with land pooling and commercial or cooperative farms; expand irrigation; supply quality seed and planting material from national seed and nursery centres; grow high-yielding and climate-resilient varieties; use polyhouses for year-round vegetables; mechanise to overcome labour shortage; control human-wildlife conflict with electric fencing. Reduce dependence on imported inputs: produce compost, biofertilisers and local seed, and grow feed for livestock. Reduce losses: build storage and cold stores, process and preserve surplus (drying, canning, pickling), improve aggregation and transport. Policy and people: credit, subsidies and assured buy-back, engage youth and De-Suung in farming, strengthen research and extension, and promote local diets (maize, buckwheat, millet, potatoes) and kitchen gardens."),
    ("4. How would scaling up of horticulture production, both in terms of volume and area in the country, contribute towards food security as well as employment generation?", 10,
     [("Food security: more fruits and vegetables locally - availability, lower prices/ access, nutrition (vitamins, minerals), reduced imports, year-round supply", 5), ("Employment: jobs in production, nurseries, protected farming, processing, marketing, transport, input supply; agri-entrepreneurs, youth and women; export income", 5)],
     "Food security: growing more vegetables and fruits on more land increases the amount of food available within the country, reduces dependence on imports and price shocks, lowers prices so more households can afford a varied diet, and improves nutrition (vitamins, minerals and fibre that fight malnutrition and non-communicable diseases). Polyhouses and storage give a year-round supply. Employment: horticulture is labour-intensive, so larger production creates jobs in farms, nurseries, polyhouse and irrigation work, harvesting, grading and packing, processing (juice, jam, dried products), transport and marketing, and input supply; it creates opportunities for youth and women as agri-entrepreneurs, and exports of high-value crops (cardamom, oranges, avocado, apples) earn foreign currency and income for rural households."),
    ("5. Do you think we should encourage establishment of mega farms in the country?", 5,
     [("Stand taken with reasons", 1), ("For: economies of scale, mechanisation, consistent volume and quality, import substitution, jobs, use of fallow land", 2), ("Against/ conditions: steep terrain and small holdings, environmental risk, need for land pooling/ lease, market and management capacity - encourage where suitable alongside smallholders/ cooperatives", 2)],
     "Yes, where suitable, with conditions. Large commercial farms can use economies of scale and machinery, supply consistent volumes and quality for import substitution and processing, use fallow or under-used land, attract investment and create jobs. However, Bhutan's land is steep and fragmented, so suitable flat areas are limited; mega farms need land pooling or long-term lease, good management, assured markets and environmental safeguards (soil erosion, chemicals, water, wildlife). They should complement, not replace, smallholders - for example as anchor farms linked with farmer groups and cooperatives."),
])
Q += case("horti2022", 2, T, C2, items=[
    ("1. In your opinion, what are the reasons for leaving the land fallow? Describe at least five possible reasons in details.", 15,
     [("Any five, 3 marks each with explanation: human-wildlife conflict (crop damage); rural-urban migration and labour shortage; lack of irrigation water/ drying sources; small, scattered and steep land - low returns, difficult mechanisation; poor market access and low prices; absentee landowners/ land ownership and inheritance issues; climate change and natural hazards; low soil fertility; youth not interested in farming; alternative off-farm income", 15)],
     "(1) Human-wildlife conflict: wild pigs, deer, monkeys and other animals destroy crops, and guarding fields at night is exhausting, so farmers give up distant plots. (2) Rural-urban migration and labour shortage: young people move to towns for education and jobs, leaving the old who cannot farm all their land. (3) Lack of irrigation: many irrigation channels are damaged or water sources have dried, so wetland is left fallow. (4) Small, scattered, steep holdings: plots are far apart and hard to mechanise, so production costs are high and returns low. (5) Poor market access and low prices: lack of roads, storage and assured markets, and competition from cheap imports, make farming unprofitable. (6) Land ownership issues: absentee owners living in towns, disputes and inheritance splitting land. Also climate change (erratic rain, hailstorms), declining soil fertility, lack of interest among youth and better off-farm income."),
    ("2. Suggest strategies and measures to revive fallow lands in Bhutan to meet the increasing demand for food and nutrition.", 10,
     [("Address causes: HWC control (electric fencing), irrigation renovation and new schemes", 3), ("Land policies: land leasing/ pooling, contract and cooperative farming, linking absentee landowners with youth/ farmer groups", 3), ("Support: farm mechanisation (power tillers, land development), quality inputs, credit and subsidies, assured markets/ buy-back, extension; suitable crops (fruit orchards, fodder) for marginal fallow", 4)],
     "Address the causes: install and maintain electric fences and other wildlife deterrents; repair irrigation channels and build new schemes (lift, drip, water harvesting). Land arrangements: promote land leasing and land pooling so that absentee owners' land is farmed by youth groups, cooperatives or companies, and support contract farming. Support farmers: farm machinery and land development (terrace repair), quality seed and planting material, credit with low interest, subsidies and assured markets through buy-back and procurement for schools and institutions; strong extension and training. Suitable land use: grow fruit orchards, fodder or agroforestry on marginal fallow land that is too steep or dry for annual crops, and encourage youth and De-Suung programmes to farm."),
    ("3. Do you think wetland conservation is critical in Bhutan? Why or why not?", 10,
     [("Stand: yes, critical", 1), ("Food security: paddy (wetland) for rice, the staple; limited flat land; protected by Land Act/ conversion restrictions", 3), ("Ecological: water recharge, flood control, biodiversity (e.g. black-necked crane habitats - Phobjikha, natural wetlands), carbon storage", 3), ("Threats: conversion to housing/ urbanisation, fallowing, pollution, climate change - need for conservation", 3)],
     "Yes. Agricultural wetland (paddy land) is where rice, Bhutan's staple, is grown; flat irrigated land is scarce in a mountainous country, so losing it to housing, roads and urban growth (e.g. in Thimphu, Paro, Punakha valleys) directly reduces food self-sufficiency - hence restrictions on wetland conversion. Natural wetlands - marshes, bogs, high-altitude lakes and valleys such as Phobjikha and Bumdeling - recharge groundwater and springs, regulate floods, filter water, store carbon and give habitat to rare species such as the black-necked crane. They are threatened by conversion, fallowing and drying of irrigation channels, pollution, invasive species and climate change, so conservation through land-use planning, keeping paddy in production, and protection of natural wetlands is critical."),
    ("4. How will you create employment opportunities for youths in horticulture sector? How would Agriculture 4.0 attract youth to the sector?", 15,
     [("Employment: youth agri-entrepreneurship schemes, land lease/ pooling, credit/ start-up support, training and incubation, commercial/ cooperative farms, value chain jobs (nurseries, processing, marketing, export), assured markets", 7),
      ("Agriculture 4.0: smart/ precision farming (sensors, IoT, drones, automated irrigation, polyhouses), data and digital marketing/ e-commerce - reduces drudgery, raises income and status, matches youth digital skills", 8)],
     "Creating employment: provide access to land through leasing and land pooling; give low-interest credit, start-up grants and insurance; train youth in commercial horticulture, nursery management, protected cultivation and business skills through incubation centres and attachment to successful farms; support youth groups and cooperatives to run commercial farms; develop value chains so jobs exist beyond the field - nurseries, processing units, cold storage, transport, marketing, export; provide assured markets (buy-back, school feeding, hotels) and recognise successful young farmers. Agriculture 4.0: smart farming with sensors, IoT, automated drip and fertigation, climate-controlled polyhouses, drones for spraying and mapping, farm management apps and e-commerce. These reduce hard manual work and drudgery, make farming precise, productive and profitable, use the digital skills young people already have, and change the image of farming into a modern, respectable business - so more youth see it as a career."),
])
PATTERN = STANDARD
