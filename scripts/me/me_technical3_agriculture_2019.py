"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2019 - real paper (PDF sent by the founder; exam held 13 Oct 2019).
Standard pattern, same as the 2024 Agriculture paper (the latest). The 2019 layout already matches it: 30 MCQs, 4 short
answers x 5, two 50-mark cases (Case I 5 + 10 + 35; Case II re-marked, see below). No figures.
Repeats (same question already live for Agriculture, recorded as 2019 appearances, NOT loaded and not padded):
MCQ 4 (smallest order of class Insecta), MCQ 28 (which is not a PRA tool), Case II Q1 (what is digital agriculture).
So Part I has 28 MCQs here, and Case II is re-marked to total 50 without Q1: Q2 precision farming 5, Q3 third green
revolution 5, Q4 conditions for digital transformation 5 -> 10, Q5 opportunities and challenges 30.
Replaced by new MCQs of the same kind (marked new): 1 (a susceptible variety: options b and d both fit), 6 (crop with the
largest area in Bhutan, Agriculture Statistics 2017: figure could not be confirmed), 8 (genetically purest seed: textbooks differ between nucleus and
breeder seed), 20 (share of employment in agriculture, Labour Force Survey 2018: figure could not be confirmed), 22 (Yangtsipa:
Bhutanese variety could not be confirmed), 27 (drip irrigation: 'all of the above' is not a clear key), 29 (number of
agriculture research centres in Bhutan: changed over the years).
Case II questions are renumbered 1-4 after the repeat was dropped. Fixes: MCQ 18 'Hardy wienberg' -> 'Hardy-Weinberg'; MCQ 23 'aetivum' -> 'aestivum'.
Short answer 3 asks the same terms as the live MCQ 'Cropping pattern is defined as' but as a written answer: kept.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2019, batch 1"
GROUP_TAG = "agri2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Agriculture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

MCQ = r"""[
{
"n": 1,
"stem": "A susceptible variety is",
"opts": [
"which shows some range of damage done by pests.",
"which shows average or more than average damage.",
"which shows little or no resistance.",
"All of the above."
]
},
{
"n": 2,
"stem": "The Principle of SRI methods are",
"opts": [
"rice field soil is kept moist, and anaerobic condition is minimized.",
"rice field soil is kept saturated, and anaerobic condition is maximized.",
"21 days old seedlings are transplanted with just 3 leaves.",
"both (b) and (c)."
]
},
{
"n": 3,
"stem": "The hypothesis of “No difference” is known as",
"opts": [
"Simple hypothesis",
"Null hypothesis",
"Composite hypothesis",
"Alternative hypothesis"
]
},
{
"n": 4,
"stem": "Which of the following is the smallest order of class insecta?",
"opts": [
"Hemiptera",
"Odonata",
"Zeroptera",
"Coleoptera"
]
},
{
"n": 5,
"stem": "The quickest method of plant breeding is",
"opts": [
"Introduction",
"Selection",
"Hybridization",
"Mutation breeding"
]
},
{
"n": 6,
"stem": "As per the agriculture Statistic 2017, the maximum area in Bhutan is under which of the following crops?",
"opts": [
"Rice",
"Maize",
"Potato",
"Wheat"
]
},
{
"n": 7,
"stem": "Golden Rice is rich in",
"opts": [
"Vitamin A",
"Vitamin B",
"Vitamin C",
"Vitamin K"
]
},
{
"n": 8,
"stem": "Genetically most pure seed is",
"opts": [
"Certified seed",
"Breeder seed",
"Nucleus seed",
"Foundation seed"
]
},
{
"n": 9,
"stem": "Generally, standards in ‘Organic Farming’ are designed to encourage the use of",
"opts": [
"manmade substances.",
"synthetics substances.",
"natural substances.",
"genetically modified substances."
]
},
{
"n": 10,
"stem": "What are the three pillars of sustainable development?",
"opts": [
"Economic growth + Fair judicial systems + Education for everyone.",
"Social equity + Economic growth + Environmental protection.",
"Environmental protection + Eradicating poverty + Education for everyone.",
"None of the above."
]
},
{
"n": 11,
"stem": "When was FAO established?",
"opts": [
"1945",
"1950",
"1963",
"1971"
]
},
{
"n": 12,
"stem": "Transpiration is least in",
"opts": [
"good soil moisture.",
"high wind velocity.",
"dry environment.",
"high atmospheric humidity."
]
},
{
"n": 13,
"stem": "Gibberellins promote",
"opts": [
"seed germination.",
"fruit colour.",
"leaf fall.",
"root elongation."
]
},
{
"n": 14,
"stem": "Which one of the following increases in the absence of light?",
"opts": [
"Uptake of minerals.",
"Uptake of water.",
"Elongation of internodes.",
"Ascent of sap."
]
},
{
"n": 15,
"stem": "The agricultural price support programme is an example of",
"opts": [
"Price ceiling.",
"Price floor.",
"Equilibrium pricing.",
"None of the above."
]
},
{
"n": 16,
"stem": "Which of the following best defines price discrimination?",
"opts": [
"Charging different price on the basis of race.",
"Charging different price for goods with different cost of production.",
"Charging different price based on cost of service differences.",
"Selling a certain product of given quality and cost per unit at different prices to different buyers."
]
},
{
"n": 17,
"stem": "The law of demand states that",
"opts": [
"as the quantity demanded rises, the price rises.",
"as the price rises, the quantity demanded rises.",
"as the prices rises, the quantity demanded falls.",
"as the supply rises, the demand rises."
]
},
{
"n": 18,
"stem": "Population genetics is based on",
"opts": [
"principle of population control.",
"Mendel’s law.",
"Hardy wienberg’s law.",
"genotype-environment inter action."
]
},
{
"n": 19,
"stem": "True Potato seed is the",
"opts": [
"potato tuber used for propagation.",
"seed developed within the fruit of potato.",
"certified potato tuber sold by seed company.",
"any plant part used for potato propagation."
]
},
{
"n": 20,
"stem": "What percentage of employed population is engaged in agriculture sector as per the 2018 Labour Force Survey Report of Bhutan?",
"opts": [
"75%",
"69%",
"54%",
"45%"
]
},
{
"n": 21,
"stem": "Fagopyrum esculentum is the botanical name of",
"opts": [
"Quinoa",
"Finger millet",
"Buckwheat",
"Horse gram"
]
},
{
"n": 22,
"stem": "Yangtsipa is a popular Bhutanese variety of",
"opts": [
"Potato",
"Maize",
"Paddy",
"Chilli"
]
},
{
"n": 23,
"stem": "Triticum aetivum, the common bread wheat is",
"opts": [
"Diploid",
"Haploid",
"Hexaploid",
"Tetraploid"
]
},
{
"n": 24,
"stem": "What was the first transgenic crop?",
"opts": [
"Cotton",
"Tobacco",
"Rice",
"Maize"
]
},
{
"n": 25,
"stem": "Light reaction of photosynthesis converts light energy to chemical energy in the form of",
"opts": [
"ATP",
"ATP & NADPH",
"NADPH",
"ATP & NADH"
]
},
{
"n": 26,
"stem": "Malus sieversii is the wild species of",
"opts": [
"Peach",
"Plum",
"Wood apple",
"Apple"
]
},
{
"n": 27,
"stem": "Which is more important in drip irrigation?",
"opts": [
"Valves",
"Emitters",
"Pipes",
"All of the above."
]
},
{
"n": 28,
"stem": "Which one of the following is not a PRA tool?",
"opts": [
"Transect walk",
"Resource mapping",
"Venn Diagram",
"Mind mapping"
]
},
{
"n": 29,
"stem": "There are ___________ Agriculture Research Centres in Bhutan.",
"opts": [
"nine",
"seven",
"four",
"five"
]
},
{
"n": 30,
"stem": "Isothiocyanate is the cause of pungency in",
"opts": [
"Onion",
"Garlic",
"Radish",
"Chilli"
]
}
]"""
FIX = {18: {"opts": ["principle of population control.", "Mendel's law.", "Hardy-Weinberg law.", "genotype-environment interaction."]},
       23: {"stem": "Triticum aestivum, the common bread wheat, is"}}
KEY = {
    2: ("a", "SRI keeps the soil moist (not continuously flooded) so roots get air and anaerobic conditions are reduced; it uses very young (8-12 day) single seedlings, so (c) is wrong."),
    3: ("b", "The null hypothesis (H0) states that there is no difference or no effect."),
    5: ("a", "Introduction of a variety already developed elsewhere is the quickest and simplest way to get a new variety; hybridisation, selection and mutation need years of work."),
    7: ("a", "Golden Rice is genetically engineered to make beta-carotene, the precursor of vitamin A."),
    9: ("c", "Organic standards encourage natural substances (manure, compost, biological control) and prohibit synthetic chemicals and GMOs."),
    10: ("b", "The three pillars of sustainable development are social (equity), economic and environmental."),
    11: ("a", "FAO was established on 16 October 1945."),
    12: ("d", "High atmospheric humidity reduces the vapour pressure gradient, so transpiration is lowest."),
    13: ("a", "Gibberellins break seed dormancy and promote germination (and stem elongation)."),
    14: ("c", "In the dark plants become etiolated: internodes elongate rapidly."),
    15: ("b", "A support (minimum) price set above the market price is a price floor."),
    16: ("d", "Price discrimination = selling the same product at different prices to different buyers, not based on cost differences."),
    17: ("c", "Law of demand: price and quantity demanded move in opposite directions, other things equal."),
    18: ("c", "Population genetics rests on the Hardy-Weinberg law: gene and genotype frequencies stay constant in a large randomly mating population with no selection, mutation or migration."),
    19: ("b", "True potato seed (TPS) is the botanical seed formed in the potato berry (fruit), not a tuber."),
    21: ("c", "Fagopyrum esculentum is common buckwheat."),
    23: ("c", "Bread wheat (2n = 6x = 42, AABBDD) is hexaploid."),
    24: ("b", "The first transgenic plant was tobacco (1983), with an antibiotic-resistance gene."),
    25: ("b", "The light reaction produces ATP and NADPH, which the dark reaction uses to fix CO2."),
    26: ("d", "Malus sieversii of Central Asia is the main wild ancestor of the cultivated apple."),
    30: ("c", "Isothiocyanates cause the pungency of radish and mustard (family Brassicaceae); onion/ garlic get theirs from sulphur compounds and chilli from capsaicin."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A crop variety that is not attacked at all by a particular pest or disease is described as", ["immune", "tolerant", "moderately resistant", "susceptible"], "a",
            "Immune = never infected or damaged; resistant varieties suffer less damage; tolerant ones are attacked but yield well; susceptible ones are badly damaged."),
    new_mcq(2, T, "Which of the following crops is a legume that fixes atmospheric nitrogen through root nodules?", ["Soybean", "Maize", "Potato", "Wheat"], "a",
            "Soybean (family Fabaceae) has Rhizobium nodules that fix nitrogen; maize, potato and wheat do not."),
    new_mcq(3, T, "The seed produced from foundation seed and sold to farmers for commercial crop production is called", ["certified seed", "nucleus seed", "breeder seed", "wild seed"], "a",
            "The seed multiplication chain is nucleus -> breeder -> foundation -> certified seed, and certified seed goes to farmers."),
    new_mcq(4, T, "In economics, a cost that does not change with the level of output, such as land rent, is called a", ["fixed cost", "variable cost", "marginal cost", "opportunity cost"], "a",
            "Fixed costs stay the same however much is produced; variable costs (seed, labour, fertiliser) change with output."),
    new_mcq(5, T, "Which plant hormone is mainly responsible for the ripening of fruits?", ["Ethylene", "Auxin", "Cytokinin", "Gibberellin"], "a",
            "Ethylene is the gaseous ripening hormone: it triggers softening, colour change and aroma development."),
    new_mcq(6, T, "Which irrigation method applies water as a spray, like rainfall, through nozzles?", ["Sprinkler irrigation", "Drip irrigation", "Furrow irrigation", "Basin irrigation"], "a",
            "Sprinklers spray water under pressure from nozzles; drip delivers drops at the root zone, furrow and basin are surface methods."),
    new_mcq(7, T, "Which of the following is a micronutrient needed by plants in small amounts?", ["Zinc", "Nitrogen", "Phosphorus", "Potassium"], "a",
            "Zinc is a micronutrient; nitrogen, phosphorus and potassium are primary macronutrients."),
]
Q += [
    saq(1, T, "What is sustainable development? (5 marks)",
        [("Definition: development that meets the needs of the present without compromising the ability of future generations to meet their own needs (Brundtland Report, 1987)", 2),
         ("Three pillars/ dimensions: economic, social and environmental (balanced and interdependent)", 1.5),
         ("Meaning in practice/ examples: sustainable use of land, water and forests; equity; SDGs (2015-2030); Bhutan's Gross National Happiness and constitutional forest cover commitment", 1.5)],
        """Sustainable development is development that meets the needs of the present generation without compromising the ability of future generations to meet their own needs (Brundtland Commission, 1987). It balances three pillars: economic growth (income, jobs, food), social equity (fair access to education, health, land and opportunities) and environmental protection (soil, water, air, forests and biodiversity). In agriculture it means producing enough food while conserving soil fertility, water and biodiversity, using inputs efficiently and sharing benefits fairly. Globally it is guided by the 17 Sustainable Development Goals of the 2030 Agenda; in Bhutan it is reflected in the philosophy of Gross National Happiness and the Constitution's commitment to maintain at least 60% of the country under forest cover."""),
    saq(2, T, """Answer the following on climate change.
a) What do you understand by climate change? (2 marks)
b) Share your view on how climate change is affecting the agriculture sector in Bhutan. (3 marks)""",
        [("a) Long-term change (decades or more) in average temperature, rainfall and weather patterns, mainly from greenhouse-gas emissions of human activity (fossil fuels, land-use change), on top of natural variation", 2),
         ("b) Erratic and changing rainfall/ monsoon, dry spells and drought, water shortage and drying springs/ irrigation sources", 1),
         ("b) Extreme events (flash floods, landslides, windstorms, hailstorms, GLOFs) damaging crops, terraces and irrigation channels; new pests and diseases and invasive species (e.g. fall armyworm); shifts in crop zones and yield loss", 2)],
        """a) Climate change is a long-term change in the average temperature, rainfall and other weather patterns of a region over decades or longer. Today it is driven mainly by greenhouse gases from burning fossil fuels, deforestation and agriculture, added to natural variation.
b) Bhutanese farming depends mostly on rain-fed, small terraced fields, so it is very exposed. Farmers report erratic or delayed monsoon rains, long dry spells and drying springs, which cut rice transplanting and irrigation water; heavy rain, flash floods, landslides, windstorms and hail damage crops, terraces and irrigation channels; warmer temperatures bring new and more severe pests and diseases, including invasive pests such as fall armyworm, and push crop growing zones to higher altitudes; and shortages of water and labour make it harder to farm. Adaptation includes drought-tolerant varieties, water-saving irrigation, rainwater harvesting, soil and water conservation, crop diversification and early warning/ agro-met advisories."""),
    saq(3, T, """Answer the following on farming and cropping systems.
a) Define farming systems, cropping systems and cropping pattern. (3 marks)
b) Describe any one of the major cropping systems of Bhutan. (2 marks)""",
        [("a) Farming system: the whole farm as a unit - mix of crops, livestock, trees, fish etc., with resources, household and their interactions", 1),
         ("a) Cropping system: crops and crop sequences and the way they are managed on a field/ farm (e.g. mono-cropping, rotation, intercropping, mixed cropping), including the practices used", 1),
         ("a) Cropping pattern: the yearly sequence and spatial arrangement of crops on a given area (which crops, in what order, and area under each)", 1),
         ("b) One system described: e.g. rice-based system (paddy in the warm valleys, followed by wheat, mustard, vegetables or potato/ fallow in winter) or maize-based system (maize with beans, millet, vegetables in the mid-hills); where it is practised, crops, and management", 2)],
        """a) Farming system: the whole farm run as one unit - the combination of crops, livestock, trees, fish and other enterprises, the resources they use (land, labour, water, capital) and how they interact, e.g. a mixed crop-livestock system. Cropping system: the crops grown in a field or farm over time and the way they are managed - for example mono-cropping, crop rotation, intercropping, mixed cropping - together with the practices used. Cropping pattern: the yearly sequence and spatial arrangement of crops in an area, i.e. which crops are grown, in what order and on how much land.
b) Rice-based cropping system: in the low-altitude warm valleys (e.g. Punakha-Wangdue, Paro, Sarpang) paddy is the main summer crop, grown in irrigated, bunded terraces from transplanting in May-June to harvest in October-November. After harvest the fields are left fallow or sown with winter crops such as wheat, mustard, vegetables or potato where water or residual moisture allows. Management: puddling and transplanting, water management, weeding and fertiliser/ farmyard manure, with livestock used for draught and manure."""),
    saq(4, T, """Answer the following on organic farming.
a) What is organic farming? (1 mark)
b) Briefly describe four principles of organic farming. (4 marks)""",
        [("a) Production system that relies on ecological processes, biodiversity and natural inputs and avoids synthetic fertilisers, pesticides, GMOs and growth regulators", 1),
         ("b) Principle of health: sustain and enhance the health of soil, plants, animals, humans and the planet as one and indivisible", 1),
         ("b) Principle of ecology: based on living ecological systems and cycles; work with, emulate and sustain them", 1),
         ("b) Principle of fairness: relationships that ensure fairness for the common environment and life opportunities", 1),
         ("b) Principle of care: managed in a precautionary and responsible manner to protect the health and well-being of present and future generations and the environment", 1)],
        """a) Organic farming is a production system that relies on ecological processes, biodiversity and natural inputs - compost, manure, green manure, crop rotation and biological pest control - and avoids synthetic fertilisers, pesticides, growth regulators and genetically modified organisms.
b) The four principles of organic agriculture (IFOAM): (1) Health - organic agriculture should sustain and enhance the health of soil, plants, animals, humans and the planet as one and indivisible. (2) Ecology - it should be based on living ecological systems and cycles, work with them, emulate them and help sustain them. (3) Fairness - it should build relationships that ensure fairness with regard to the common environment and life opportunities, for farmers, workers, traders and consumers, and for animals. (4) Care - it should be managed in a precautionary and responsible manner to protect the health and well-being of current and future generations and the environment."""),
]
C1 = """CASE I
Rice is a major staple for the Bhutanese population and currently Bhutan is approximately 45% self-sufficient in rice. During the 12th Five Year Plan, the Ministry of Agriculture and Forests set up an ambitious plan to increase the sufficiency level to 60%.
In this context, answer the following:"""
C2 = """CASE II
The use of digital technologies in agriculture has been increasing at a rapid pace worldwide, because it provides tremendous value and opportunities to improve the way we farm and conduct agriculture business. However, application of digital technologies in Bhutanese agriculture is limited.
In relation to promoting digital technologies in agriculture, answer the following:"""
Q += case("agri2019", 1, T, C1, items=[
    ("1. Define the following: (i) Food security; (ii) Food self-sufficiency.", 5,
     [("(i) Food security: all people, at all times, have physical, social and economic access to sufficient, safe and nutritious food that meets dietary needs and food preferences for an active and healthy life (FAO, 1996)", 3),
      ("(ii) Food self-sufficiency: the extent to which a country meets its food needs from its own domestic production (production as a share of consumption, without imports)", 2)],
     "(i) Food security exists when all people, at all times, have physical, social and economic access to sufficient, safe and nutritious food that meets their dietary needs and food preferences for an active and healthy life (FAO). Its dimensions are availability, access, utilisation and stability. (ii) Food self-sufficiency is the ability of a country to meet its food needs from its own domestic production, without relying on imports; it is measured as domestic production divided by domestic consumption (the self-sufficiency ratio). A country can be food secure by buying food, but is not self-sufficient."),
    ("2. The 'Global Food Policy Report 2019' of the International Food Policy Research Institute (IFPRI) was recently launched in Bhutan, and the report emphasises rural revitalisation as the key to food security. Briefly explain what you understand by rural revitalisation and why it is important for food security.", 10,
     [("Meaning: improving rural economies, services, infrastructure, jobs and living conditions so that rural areas thrive and people, especially youth, are not forced to migrate", 4),
      ("Importance for food security: most poor and food-insecure people live in rural areas; higher farm and non-farm income and productivity improve availability and access; infrastructure (roads, markets, irrigation, electricity, mobile connectivity) cuts losses and links farmers to markets", 4),
      ("Other: stops rural-urban migration and farm labour shortage, keeps land under cultivation, better nutrition/ health/ education services; relevance to Bhutan", 2)],
     "Rural revitalisation means renewing and strengthening rural areas by creating better livelihoods and living conditions: more farm and off-farm jobs and income, better roads, markets, irrigation, electricity, internet, health, education and other services, and an attractive environment for young people to stay. It matters for food security because most food-insecure and poor people live in rural areas and depend on farming. Higher productivity and incomes improve both the availability of food and people's ability to buy it; good rural infrastructure reduces post-harvest losses and connects farmers to markets and inputs; services improve nutrition and health. It also slows rural-to-urban migration and the loss of farm labour, so fields are kept under cultivation. In Bhutan, where many villages are losing young people and farmland is fallow, revitalising rural areas is essential for raising rice and other food production."),
    ("3. Discuss in detail the strategies for the Ministry to enhance rice production to achieve the targeted sufficiency level of 60%.", 35,
     [("Raise yield: high-yielding, climate-resilient, pest-resistant and good-quality varieties; quality seed supply; improved practices such as SRI/ line transplanting, balanced fertiliser, organic manure, weed and pest management", 8),
      ("Water and land: irrigation development and maintenance of channels, water-saving methods; bring fallow land back into production, land consolidation, terrace maintenance, land development", 7),
      ("Labour and mechanisation: farm machinery (power tillers, transplanters, harvesters, threshers), custom hiring, labour-saving technology, youth and commercial farmers, farm groups/ cooperatives", 7),
      ("Post-harvest and market: reduce losses (storage, milling), price support/ assured market, value addition, rice promotion and local rice branding, cooperatives", 5),
      ("Risk and enabling: manage wildlife and pests, climate adaptation, credit and incentives, research, extension and training, policy and monitoring of targets", 8)],
     """The Ministry should raise production by increasing yield, expanding the area under rice and cutting losses, supported by policy and services.
1. Increase productivity: release and promote high-yielding, climate-resilient, pest- and disease-resistant and good-quality rice varieties for each agro-ecological zone; produce and distribute quality seed through seed multiplication and certification; promote improved practices - line transplanting and the System of Rice Intensification, balanced use of fertiliser with farmyard manure and compost, integrated weed and pest management, timely operations; strengthen research, extension and farmer field schools.
2. Water and land: build, repair and maintain irrigation schemes and channels, promote efficient water use and water harvesting; bring fallow and abandoned wetland back into cultivation, consolidate fragmented plots, and maintain and improve terraces and drainage.
3. Labour and mechanisation: farm labour is scarce, so promote suitable machinery (power tillers, mini-transplanters, reapers, threshers) and custom hiring centres; support farmer groups and cooperatives to share labour and machines; attract youth through incentives and commercial farming.
4. Post-harvest and marketing: reduce losses with proper harvesting, drying, storage and milling; ensure a fair and assured market and price, brand and promote local red and white rice and add value; support cooperatives and marketing channels so that farmers have a reason to grow rice.
5. Risk management and enabling environment: protect crops from wildlife, pests and climate hazards (fencing, early warning, drought and flood adaptation, insurance); credit, subsidies and input supply; clear targets, monitoring and coordination between agencies and local governments; also promote consumption of local rice and reduce imports gradually, while keeping the nutrition balance with other crops."""),
])
Q += case("agri2019", 2, T, C2, items=[
    ("1. Define precision farming.", 5,
     [("Management of spatial and temporal variability in the field using information technology: GPS, GIS, remote sensing, sensors, variable-rate technology", 3),
      ("Aim: apply the right input in the right amount at the right place and time, to raise yield and profit and lower cost and environmental harm", 2)],
     "Precision farming (precision agriculture) is a management approach that uses information technology - GPS, GIS, remote sensing, sensors, drones and variable-rate machinery - to observe and respond to variation in soil, crops and weather within a field. Instead of treating the whole field the same, inputs such as seed, fertiliser, water and pesticide are applied in the right amount, at the right place and at the right time. The aim is higher yield and income, lower input cost, less waste and less harm to the environment."),
    ("2. Following the success of the past green revolution, which used plant breeding to develop high-yielding varieties and more inputs, a third green revolution is taking over agriculture. Briefly discuss what you understand by the third green revolution.", 5,
     [("First green revolution: HYVs of wheat and rice with fertiliser, irrigation and pesticides (1960s-70s)", 1),
      ("Third green revolution: use of modern science and technology - biotechnology and genetic engineering/ genome editing, digital technology (sensors, big data, AI, drones, robots, IoT), precision agriculture", 2.5),
      ("Aim: raise productivity sustainably with fewer inputs, adapt to climate change, improve nutrition and resource use; some concerns (cost, access, GMO safety, data ownership)", 1.5)],
     "The first green revolution (1960s-70s) raised cereal yields with high-yielding wheat and rice varieties, fertiliser, irrigation and pesticides; the second extended it to more crops and regions, with its environmental costs. The third green revolution is the current wave in which advanced science and technology are used to produce more food sustainably: biotechnology, genetic engineering and genome editing for crops that are resistant to pests, drought and heat or more nutritious; and digital technology - sensors, remote sensing, drones, big data, artificial intelligence, robotics and the internet of things - for precision farming and smart decisions. It aims to raise productivity with fewer inputs and less environmental damage and to help farmers adapt to climate change. Challenges are cost, access for smallholders, safety and acceptance of GMOs and data ownership."),
    ("3. There are some basic conditions that must exist for the use of digital technologies, and therefore for digital transformation of the agriculture and food sector. List and briefly describe the basic conditions required for digital transformation in the agriculture sector.", 10,
     [("Connectivity and infrastructure: mobile network, internet, electricity, devices, roads", 2.5),
      ("Skills and awareness: digital literacy of farmers and extension staff, training, local-language content", 2.5),
      ("Data and platforms: reliable, open, shared data (soil, weather, market), digital platforms/ apps relevant to farmers, standards, data protection", 2.5),
      ("Policy, institutions and investment: supportive policy and regulation, funding, public-private partnerships, research and innovation; affordability and farmer buy-in", 2.5)],
     """Basic conditions for digital transformation of agriculture:
(1) Connectivity and infrastructure - reliable mobile network and internet coverage in rural areas, electricity, affordable smartphones and other devices, and roads and logistics.
(2) Skills and awareness - digital literacy among farmers, extension agents and youth; training and demonstrations; content in local languages that is easy to use.
(3) Data and digital platforms - good-quality, accessible data (soil, weather, prices, pests) and useful, affordable apps and platforms; data standards, sharing and protection of privacy.
(4) Enabling policy and institutions - a national digital agriculture strategy, supportive regulation, coordination among agencies, investment and public-private partnerships, support for research and start-ups.
(5) Affordability and trust - technology that is low-cost, proven to pay off and adapted to small, hilly farms, with farmer groups or service providers to help smallholders adopt it."""),
    ("4. List and discuss in detail the opportunities and challenges of promoting digital technologies in Bhutanese agricultural systems.", 30,
     [("Opportunities (about 15): market information and e-marketing, weather and agro-advisory by mobile/ SMS/ apps, pest and disease diagnosis and early warning, precision tools and drones/ remote sensing, farm records and traceability for organic/ GI products, e-extension and training, youth engagement, better planning with GIS data, mobile payments and finance, high mobile and internet penetration", 14),
      ("Challenges (about 14): small, fragmented and terraced fields on steep slopes; limited rural connectivity and electricity; low digital literacy and ageing farmers; cost of equipment and limited finance; lack of local-language and locally relevant content/ data; weak data systems and coordination; limited technical capacity and maintenance; cyber/ data security; slow policy and institutional support", 14),
      ("Way forward/ conclusion: pilot and scale, capacity building, partnerships, supportive policy", 2)],
     """Opportunities: (1) Market information - prices and demand through apps, e-commerce and online platforms so farmers can sell directly, with mobile payments. (2) Weather forecasts and agro-advisories by SMS, voice and apps for timely sowing, irrigation and spraying. (3) Pest, disease and nutrient-deficiency diagnosis and early warning through smartphone photos and expert platforms. (4) Remote sensing, GIS and drones for mapping land, monitoring crop health, fallow land and wildlife and disaster damage - useful in rugged terrain. (5) Farm records and traceability to support organic, geographical-indication and export products. (6) E-extension, video training and online farmer networks that reach remote villages at low cost. (7) Attractive and productive farming that can engage the youth and reduce labour shortage (sensors, small machinery, smart irrigation). (8) Better government planning and monitoring using data. (9) Bhutan's high and rising mobile and internet use and government digitalisation drive.
Challenges: (1) Small, fragmented, terraced fields on steep slopes limit the use of many precision tools and machines. (2) Poor connectivity and unreliable electricity in remote areas. (3) Low digital literacy, language barriers and an ageing farming population. (4) High cost of devices and technology and limited finance for smallholders. (5) Shortage of locally relevant, accurate, shared data and of content in Dzongkha and local languages. (6) Limited technical capacity for installation, maintenance and support; few service providers. (7) Weak coordination between agencies and slow policy, regulation and standards; data privacy and security concerns. (8) Farmers' trust and uncertain return on investment.
Way forward: start with simple, proven tools (mobile advisories, e-marketing), pilot and scale up, train farmers and extension staff, improve rural connectivity, build shared data platforms, involve the private sector and youth, and provide supportive policy and incentives."""),
])
PATTERN = STANDARD
