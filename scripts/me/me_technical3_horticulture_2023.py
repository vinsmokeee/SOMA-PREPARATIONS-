"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Horticulture paper (the latest), so it is ADDED to the pattern.
Figure from the paper: MCQ 19 (mushroom photo). Part II heading says five questions but the paper has four (x 5 marks).
Replaced by new MCQs (marked new): 6 (germination temperature differs by crop), 7 (the national flower is now named
Meconopsis gakyidiana, not among the options), 15 (no clearly 'de-prioritised' phase), 26 (hydroponics and vertical
gardening both defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2023, batch 1"
GROUP_TAG = "horti2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Horticulture", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{
"n": 1,
"stem": "All of the following are the branches of Horticulture EXCEPT (I) Pomology, (II) Oenology, (III) Olericulture, (IV) Orthology",
"opts": [
"I only",
"II and III",
"IV only",
"I and III"
]
},
{
"n": 2,
"stem": "What is Agriculture 4.0?",
"opts": [
"Use of IoT and other precision technologies in Agriculture",
"Use of only IoT in Agriculture",
"Use of Engineering in Agriculture",
"Use of fast-growing nutrients in Agriculture"
]
},
{
"n": 3,
"stem": "Which of the following is best Ethylene absorbers used in fruit packing?",
"opts": [
"Zinc thiosulphate",
"Potassium thiosulphate",
"Sugar thiosulphate",
"Potassium Permanganate"
]
},
{
"n": 4,
"stem": "Which best defines the term ‘Apomixes’ in horticulture?",
"opts": [
"It is an asexual reproduction that occurs without fertilization but producing embryo and seed.",
"It a sexual reproduction that occurs with fertilization producing embryo and seed.",
"It is combination of both sexual and asexual reproduction producing embryo and seed.",
"None of the above"
]
},
{
"n": 5,
"stem": "The red color in tomato is due to",
"opts": [
"Anthocyanin",
"Lycopene",
"Xanthophylls",
"None of the above"
]
},
{
"n": 6,
"stem": "The optimum temperature requirement for seed germination of horticultural crop is in between:",
"opts": [
"80C to 150C",
"250C to 350C",
"200C to 250C",
"350C to 450C"
]
},
{
"n": 7,
"stem": "The National flower of Bhutan is:",
"opts": [
"Meconopsis merakensis",
"Meconopsis bhutia",
"Meconopsis grantis",
"Meconopsis napaulensis"
]
},
{
"n": 8,
"stem": "Which one of the following is not a temperate horticultural crop?",
"opts": [
"Almond",
"Cherry",
"Persimmon",
"Macadamia nut"
]
},
{
"n": 9,
"stem": "Which country is largest almond producing country in 2021/2022?",
"opts": [
"India",
"China",
"USA",
"Russia"
]
},
{
"n": 10,
"stem": "Which of the following is not a factor that affects the productivity of horticultural crops?",
"opts": [
"Size of the farm",
"Water quality in the farm",
"Soil fertility of a farm",
"Crop variety grown in a farm"
]
},
{
"n": 11,
"stem": "Choose the CORRECT description related to horticulture industry:",
"opts": [
"Truck Gardening is a type of gardening where broken trucks are used for growing vegetables",
"Black garlic is processed by placing Allium sativum in a warm, moist, controlled environment over the course of several weeks",
"De-suckering is practiced in commercial beans production",
"Wild ginseng is a short-lived herbaceous perennial plant"
]
},
{
"n": 12,
"stem": "Choose the correct Hardy-Weinberg’s law equation used in plant genetics to calculate allele frequencies in a population.",
"opts": [
"p2 + pq + q² = 1.",
"p² + 4pq + q² = 1.",
"p² + 3pq + q² = 1.",
"p² + 2pq + q² = 1."
]
},
{
"n": 13,
"stem": "Choose the special characteristics of dry land horticultural crops?",
"opts": [
"Deep-rooted and perennial in nature",
"Drought resistant",
"Hardy & tolerant to rigorous monsoon",
"All of the above"
]
},
{
"n": 14,
"stem": "Match the vegetables with the right nutrient deficiency symptom",
"opts": [
"Nitrogen-------------The leaves of the vegetables become dark green and then black",
"Iron---------------Yellowing of plant leaves while the tissue close to the leaf veins remains green",
"Phosphorus-----------Leaves become light yellow and then decay",
"Zinc--------------------Stems thick and woody with vegetative growths retarded"
]
},
{
"n": 15,
"stem": "As a manager in one the commercial horticulture farm projects, you are assigned to develop a project concept. Which phase of the project you would de-prioritize in the concept?",
"opts": [
"Planning",
"Implementation",
"Maturity",
"Closing"
]
},
{
"n": 16,
"stem": "What is an approximate gross return from an acre of avocado orchard if productivity is 35 Kg/tree @ plantation rate of 110 plants/acre? The current market price for avocado is Nu. 250/Kg.",
"opts": [
"Nu. 925,500",
"Nu. 962,500",
"Nu. 972,500",
"Nu. 935,500"
]
},
{
"n": 17,
"stem": "Which of the following is not a part of seed testing?",
"opts": [
"Flavor test",
"Purity test",
"Germination test",
"Seed moisture test"
]
},
{
"n": 18,
"stem": "Which of the following element is necessary in grapes to translocate sugar?",
"opts": [
"Mg",
"Bo",
"Ca",
"Cu"
]
},
{
"n": 19,
"stem": "Identify the mushroom in the photo?",
"opts": [
"Amanita rubrovolvata",
"Russula Emetica",
"Ganoderma lucidium",
"Russula fragrantissima"
]
},
{
"n": 20,
"stem": "The best season to propagate the plants through cutting is in ___________season.",
"opts": [
"Winter",
"Summer",
"Autumn",
"Spring/growing"
]
},
{
"n": 21,
"stem": "Which of the following chemical is allowed to use in Organic Agriculture?",
"opts": [
"2-4-D sprays",
"Sulphur sprays",
"Sulphuric acid sprays",
"Hydrochloric acid sprays"
]
},
{
"n": 22,
"stem": "The blossom end rot of tomato is a ________disorder caused due to Ca deficiency",
"opts": [
"Chemical",
"Mechanical",
"Physiological",
"None of the above"
]
},
{
"n": 23,
"stem": "The zero energy cold store functions based on the principle of",
"opts": [
"Passive evaporative cooling.",
"Passive transpirative cooling",
"Passive hydro-cooling",
"Passive sand and water cooling"
]
},
{
"n": 24,
"stem": "All of the following are principles of food preservation EXCEPT",
"opts": [
"Exclusion of air.",
"Removal of moisture",
"Maintenance of temperature.",
"Addition of micro-organisms"
]
},
{
"n": 25,
"stem": "Which of the following are not fat-soluble vitamins?",
"opts": [
"Vitamin A",
"Vitamin D",
"Vitamin E",
"Vitamin C"
]
},
{
"n": 26,
"stem": "In a situation where land is an issue to grow adequate quantity of crops to feed the ever-growing population, one of the best options for food production in urban setting is:",
"opts": [
"Hydroponics",
"Rock gardening",
"Vertical gardening",
"Underground gardening"
]
},
{
"n": 27,
"stem": "Which of the following is incorrect with their centre of origin?",
"opts": [
"Pear-----------------------------China",
"Apple---------------------------Bhutan",
"Rose----------------------------Central Asia",
"Chilli pepper------------------Central/South America"
]
},
{
"n": 28,
"stem": "___________gardens differ from other styles in that most of the plants chosen require a level of shade tolerance. Avoid planting in lines or formal designs and aim for a mix of interesting textures, forms and colors. Which garden is described above?",
"opts": [
"Japanese gardens",
"English gardens",
"Mughal gardens",
"Woodland gardens"
]
},
{
"n": 29,
"stem": "In horticulture, radioisotopes are used for the study of the following, EXCEPT",
"opts": [
"Nutritional studies of trace elements",
"Metabolism in plants",
"Plant pathology",
"Fruit color"
]
},
{
"n": 30,
"stem": "The main difference between SI and CI engine is",
"opts": [
"the SI engine ignition process is carried out with the help of a spark plug whereas Compression Ignition (CI) engine works on the basis of Diesel cycle or Constant pressure heat addition cycle.",
"the SI engine operated machines are imported ones where as CI engine are locally produced and manufactured.",
"the SI engine uses more fuel comparing to the CI Engines.",
"there is no main difference between SI and CI engines as they are both machines."
]
}
]"""
FIX = {12: {"opts": ["p² + pq + q² = 1", "p² + 4pq + q² = 1", "p² + 3pq + q² = 1", "p² + 2pq + q² = 1"]},
       18: {"opts": ["Mg", "B", "Ca", "Cu"]},
       19: {"opts": ["Amanita rubrovolvata", "Russula emetica", "Ganoderma lucidum", "Russula fragrantissima"], "image": "/papers/me/tech3-horti-2023-mushroom.jpg"}}
KEY = {
    1: ("c", "Pomology, olericulture and oenology (wine science, with viticulture) are counted in horticulture; 'orthology' is not."),
    2: ("a", "Agriculture 4.0 uses IoT, sensors, data and precision technologies."), 3: ("d", "Potassium permanganate oxidises ethylene."),
    4: ("a", "Apomixis: seed formation without fertilisation."), 5: ("b", "Lycopene gives tomatoes their red colour."),
    8: ("d", "Macadamia is a subtropical crop."), 9: ("c", "The USA (California) produces most of the world's almonds."),
    10: ("a", "Farm size does not determine productivity (yield per unit area)."), 11: ("b", "Black garlic is made by ageing garlic bulbs under warm, humid, controlled conditions for weeks."),
    12: ("d", "p² + 2pq + q² = 1."), 13: ("d", "Dryland fruit crops are deep-rooted perennials, drought resistant and hardy."),
    14: ("b", "Iron deficiency: interveinal chlorosis with green veins."), 16: ("b", "35 × 110 × 250 = Nu 962,500."), 17: ("a", "There is no flavour test in seed testing."),
    18: ("b", "Boron is needed for sugar translocation."), 19: ("c", "The shiny red-brown, kidney-shaped bracket fungus grown on bags is Ganoderma (reishi)."),
    20: ("d", "Cuttings root best in spring/ the active growing season."), 21: ("b", "Sulphur sprays are permitted in organic farming."),
    22: ("c", "Blossom end rot is a physiological disorder."), 23: ("a", "Zero energy cool chambers use evaporative cooling."),
    24: ("d", "Adding micro-organisms is not a preservation principle (except controlled fermentation)."), 25: ("d", "Vitamin C is water-soluble."),
    27: ("b", "Apple originated in Central Asia (Kazakhstan), not Bhutan."), 28: ("d", "Woodland gardens use shade-tolerant plants in informal mixes."),
    29: ("d", "Radioisotopes are not used to study fruit colour."), 30: ("a", "SI engines use a spark plug; CI engines ignite fuel by compression (diesel cycle)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Seeds of most warm-season vegetables such as tomato and chilli germinate best at about", ["5-10 °C", "20-30 °C", "40-45 °C", "50-55 °C"], "b",
            "Warm-season vegetables germinate best around 20-30 °C; germination is slow below 15 °C."),
    new_mcq(2, T, "The national flower of Bhutan is the", ["blue poppy (Meconopsis)", "rhododendron", "orchid", "lotus"], "a",
            "The blue poppy (Meconopsis gakyidiana, earlier called M. grandis) is the national flower."),
    new_mcq(3, T, "In the project cycle, the phase in which a horticulture project's feasibility, objectives and budget are first defined is", ["identification/ concept and planning", "implementation", "monitoring", "closure"], "a",
            "Feasibility, objectives and budgets are set in the identification and planning phase."),
    new_mcq(4, T, "Growing plants in nutrient solution without soil is called", ["hydroponics", "rock gardening", "terrace farming", "mulching"], "a",
            "Hydroponics supplies nutrients in water; it suits limited urban space."),
    saq(1, T, "What are the critical stages of irrigation requirement for fruit crops? Explain in brief any four different types of irrigation system in horticultural crops. (5 marks)",
        [("Critical stages: flowering, fruit set, fruit development/ enlargement, (and early establishment, before dormancy/ after harvest in some)", 2),
         ("Four systems briefly: surface/ basin/ ring-basin, furrow, sprinkler, drip/ trickle (also micro-sprinkler, subsurface, pitcher)", 3)],
        "Critical stages: water stress at flowering, fruit set and fruit enlargement/development causes flower and fruit drop and small fruit; young plants after planting also need regular water. Systems: (1) basin or ring-basin irrigation - water applied in a basin around each tree, simple and cheap; (2) furrow irrigation - water runs in furrows between rows, suits vegetables and orchards on gentle slopes; (3) sprinkler irrigation - water sprayed like rain, suits uneven land, can also protect from frost; (4) drip (trickle) irrigation - water delivered drop by drop to the root zone through emitters, saving 30-60% water, allowing fertigation and suiting Bhutan's slopes; also micro-sprinklers and pitcher irrigation."),
    saq(2, T, "Elaborate GAP and define it. Explain in brief the principles/pillars of GAP. (5 marks)",
        [("GAP = Good Agricultural Practices: practices on-farm and post-production that give safe, healthy food and non-food products while being economically, environmentally and socially sustainable (FAO); Bhutan GAP/ certification", 2),
         ("Pillars: food safety, environmental management, worker health/ safety/ welfare, produce quality; plus traceability and record keeping", 3)],
        "GAP stands for Good Agricultural Practices: a set of principles for on-farm production and post-production processes that result in safe and healthy food and non-food products, while being economically viable, environmentally sustainable and socially acceptable (FAO). Bhutan has a national GAP standard and certification (BAFRA). Pillars: (1) food safety - safe water, pesticide and fertiliser use, hygiene during harvest and handling; (2) environmental protection - soil and water conservation, integrated pest management, biodiversity; (3) worker health, safety and welfare - training, protective equipment; (4) produce quality; supported by record keeping and traceability."),
    saq(3, T, "What is agro-meteorology? Explain in brief any four major practical application of agro-meteorology in horticulture production. (5 marks)",
        [("Agro-meteorology: study of weather and climate in relation to agriculture/ horticulture, applying meteorological knowledge to crop production", 1), ("Four applications: crop planning/ zoning and variety choice; sowing/ planting and harvest timing; irrigation scheduling (ET); pest/ disease forecasting and spray timing; frost/ hail/ heat warnings and protection; agro-advisories", 4)],
        "Agro-meteorology is the study of weather and climate and their effects on crops, livestock and farming operations, and the use of this knowledge to improve production. Applications: (1) agro-climatic zoning - choosing suitable crops and varieties for each altitude zone (e.g. apples in temperate, mandarins in subtropical areas); (2) timing of planting, spraying, harvesting and drying according to forecasts; (3) irrigation scheduling based on rainfall and evapotranspiration; (4) forecasting pest and disease outbreaks (e.g. late blight, apple scab) so sprays are timely; (5) early warning of frost, hail, heavy rain and heat so protective measures (hail nets, smudging) can be taken - delivered through agro-met advisories from the National Centre for Hydrology and Meteorology."),
    saq(4, T, "What are the basic principles of experimental design? Describe in brief four different types of experimental design. (5 marks)",
        [("Principles: replication, randomisation, local control (blocking) (R.A. Fisher)", 1.5), ("Four designs: CRD - homogeneous conditions; RCBD - blocks for one gradient; Latin square - two gradients; factorial/ split-plot - two or more factors (also augmented/ lattice)", 3.5)],
        "Basic principles (R.A. Fisher): replication - repeating each treatment to estimate experimental error; randomisation - assigning treatments randomly to avoid bias; local control (blocking) - grouping similar plots to reduce error. Designs: (1) Completely Randomised Design - treatments assigned at random to all units; for uniform conditions such as laboratories and greenhouses; (2) Randomised Complete Block Design - field divided into blocks along one gradient (e.g. slope or fertility), each treatment once per block; most common in field trials; (3) Latin Square Design - controls two sources of variation (rows and columns); (4) factorial and split-plot designs - study two or more factors together (e.g. variety × fertiliser), split-plot when one factor needs large plots (e.g. irrigation)."),
]
C1 = """CASE I
"Most of Bhutan's vulnerable farming communities reside either close to protected areas (parks and biological corridors) or in reserved forests. Finding the balance between the dual objectives of economic development and conservation is therefore a critical challenge. The loss of crops and livestock in poor rural areas can have a devastating impact to households, while the retaliatory killing of wildlife is a challenge to long term conservation and maintenance of national biodiversity. Human-wildlife conflict (HWC) is one of the biggest challenges for crop and livestock production (WWF)." In connection to the HWC, answer the following questions."""
C2 = """CASE II
'Entrepreneurship is seen as the tool to fasten up the rural development processes and is considered as a key strategy not only to reduce rural-urban migration but also instrumental in enhancing income and creation of employment opportunities. A horticulture entrepreneur backed up by proper guidance and support can lead to a successful life. Therefore, Government must nurture horticulture entrepreneurs so that they become entrepreneur in true sense to create wealth and employment opportunities' (publishingindia.com). In connection to the Entrepreneurship, answer the following questions."""
Q += case("horti2023", 1, T, C1, items=[
    ("1. Explain in details the Human-wildlife conflict issues in Bhutan. What are the strategies and technologies would you use/recommend to resolve human-wildlife conflict?", 20,
     [("Issues: crop damage by wild boar, deer, monkeys, elephants, porcupines, bears; livestock predation by tiger, leopard, wild dog; guarding labour (night guarding), fallowing (gungtong), income/ food loss, human injury, retaliatory killing", 8),
      ("Strategies: electric/ solar fencing, compensation/ insurance schemes (GECDP), community-based HWC management, crop choice/ less palatable crops, land consolidation, guarding huts, livestock corrals/ herding", 7), ("Technologies: solar fences, early-warning alarms/ sensors/ camera traps, AI/ drones, repellents, deterrent lights/ sounds; research and monitoring", 5)],
     "Issues: wild pigs, barking deer, sambar, monkeys, porcupines, bears and, in the south, elephants damage crops such as maize, rice, potatoes and fruit; tigers, leopards and wild dogs kill cattle. Farmers lose food and income, spend nights guarding fields, and many leave land fallow (gungtong); there are human injuries, and some retaliate by killing wildlife, threatening conservation. Strategies: electric (solar) fencing, now widespread in Bhutan; community-managed endowment funds and insurance or compensation schemes for livestock losses; growing crops less attractive to wildlife near forests, consolidated and cluster farming; improved livestock corrals and herding; land-use planning; involving communities in management. Technologies: solar electric fences, sensor- and camera-based early-warning alarms that alert farmers by SMS, lights and sound deterrents, drones and AI to detect animals, repellents; monitoring and research to target hotspots."),
    ("2. How do you relate human-wildlife conflict with rural-urban migration?", 10,
     [("HWC lowers farm income and food security and raises labour (guarding), pushing youth to towns", 4), ("Migration leaves fallow land and fewer people, which lets forests and wildlife move closer, increasing conflict for those remaining - vicious cycle", 4), ("Policy link: addressing HWC helps retain rural population and food self-sufficiency", 2)],
     "Human-wildlife conflict reduces harvests and income and forces farmers to spend nights guarding crops, making farming hard and unattractive; many households, especially young people, give up and migrate to towns. As people leave, more land becomes fallow and forest and shrubs return close to villages, giving wildlife cover and food, so the conflict increases for the remaining households, who in turn are more likely to leave - a vicious cycle (gungtong). Reducing HWC is therefore key to keeping rural communities viable and to Bhutan's food self-sufficiency goals."),
    ("3. Write a brief concept note to implement human-wildlife management activities. Your project concept should contain the major components.", 20,
     [("Title, background/ problem statement with data, rationale", 4), ("Goal and objectives; target area and beneficiaries", 4), ("Components/ activities: fencing, early warning, compensation/ insurance, alternative crops, awareness/ training, community institutions, monitoring/ research", 6),
      ("Implementation arrangements, partners (MoAL, DoFPS, WWF, gewog), timeline, budget, M&E with indicators, sustainability and risks", 6)],
     "Title: Community-based Human-Wildlife Conflict Management in X Gewog. Background: farmers lose about X% of crops to wild pigs and monkeys and Y cattle per year to predators; fallowing is rising. Goal: reduce crop and livestock losses while conserving wildlife. Objectives: cut crop damage by 70% in three years; reduce retaliatory killing to zero; improve household income. Components: (1) installation and maintenance of solar electric fences by user groups; (2) early-warning alarms and camera-trap monitoring; (3) livestock insurance/endowment fund and improved corrals; (4) promotion of less palatable cash crops and cluster farming; (5) awareness, training in fence maintenance and safe practices; (6) research and monitoring of hotspots. Implementation: Ministry of Agriculture and Livestock with Department of Forests and Park Services, gewog administration, NGOs (WWF, BTFEC) and farmer groups. Timeline 3 years; budget by component; M&E indicators (area protected, losses reported, incidents, income); sustainability through user-group funds and maintenance; risks such as fence damage and floods with mitigation."),
])
Q += case("horti2023", 2, T, C2, items=[
    ("1. Write in details the concept of Entrepreneurship, characteristics and process of entrepreneurship development in horticulture.", 20,
     [("Concept: identifying opportunities, mobilising resources and taking risk to create a business/ value", 5), ("Characteristics: innovation, risk-taking, vision, self-confidence, hard work, decision making, leadership, flexibility, market orientation", 6),
      ("Process: idea/ opportunity identification, feasibility/ market study, business plan, resource mobilisation (finance, land, inputs), setting up, production and marketing, growth/ expansion; support - training, credit, incubation", 9)],
     "Entrepreneurship is the process of identifying an opportunity, organising resources (land, labour, capital, technology) and taking risks to create a business that produces value and profit - in horticulture, e.g. a nursery, mushroom farm or fruit-processing unit. Characteristics of entrepreneurs: innovation and creativity, willingness to take calculated risks, vision and goal orientation, self-confidence, hard work and persistence, good decision making, leadership, flexibility, market orientation and networking. Process: (1) idea generation and opportunity identification (market gaps such as imported vegetables); (2) feasibility study - market, technical and financial; (3) business plan; (4) mobilising resources - credit (BDBL, REDCL, priority sector lending), land lease, inputs, skills; (5) launching production; (6) marketing and sales; (7) growth and diversification - value addition, exports. Support from training, incubation centres, extension and cooperatives speeds up development."),
    ("2. Do you think there is scope for horticulture enterprise development in Bhutan? What types of horticulture enterprise development would you recommend and why?", 10,
     [("Yes - diverse agro-climatic zones, organic/ Brand Bhutan image, import substitution (vegetables, fruits), export markets (India, Bangladesh), tourism demand, government support", 4), ("Recommended enterprises with reasons: protected vegetable farming, nurseries, mushrooms, fruit processing (juice, jam, dried), cardamom/ ginger/ avocado, floriculture, agro-tourism, cold storage/ aggregation", 6)],
     "Yes. Bhutan's range of climates from subtropical to temperate allows many crops; the country imports large amounts of vegetables and fruit, so import substitution is possible; 'Brand Bhutan' and organic image attract premium markets in India, Bangladesh and beyond; tourism and hotels create demand; and the government supports enterprises with credit and policies. Recommended: greenhouse and off-season vegetable production near towns (reduces imports); certified fruit and vegetable nurseries (planting material is in short supply); mushroom cultivation (shiitake, oyster - quick returns); processing of fruits into juice, jam, dried and frozen products (reduces glut losses and adds value); high-value crops such as cardamom, ginger, avocado and kiwi for export; cut flowers; agro-tourism; and cold storage and aggregation services."),
    ("3. Write down in details the meaning, types/forms, features and functions of business advertisement.", 10,
     [("Meaning: paid, non-personal communication by an identified sponsor to inform and persuade customers", 2), ("Types: print, broadcast (TV, radio), outdoor (billboards), digital/ social media, point-of-sale, product vs institutional", 3),
      ("Features: paid, non-personal, identified sponsor, persuasive, mass reach", 2), ("Functions: inform, persuade, remind, build brand image, increase sales, introduce new products, educate consumers", 3)],
     "Advertisement is any paid form of non-personal presentation and promotion of ideas, goods or services by an identified sponsor. Types: print (newspapers such as Kuensel, magazines, leaflets), broadcast (TV, radio), outdoor (billboards, posters), digital and social media (Facebook, WeChat, websites), point-of-purchase displays; product advertising versus institutional advertising. Features: it is paid for, non-personal, has an identified sponsor, is persuasive and reaches a mass audience. Functions: informs customers about products, prices and where to buy; persuades them to buy; reminds them of the brand; builds brand image and trust (e.g. organic Bhutanese produce); introduces new products; supports sales staff; and increases sales and market share."),
    ("4. Is leadership and communication skills important in running horticulture enterprise? Why/why not?", 10,
     [("Yes - stand taken", 1), ("Leadership: vision and planning, motivating workers, decision making under risk, managing change, resolving conflicts", 4.5), ("Communication: with workers, customers, buyers, suppliers, banks, government; negotiation, marketing, teamwork, feedback", 4.5)],
     "Yes, they are essential. Leadership gives the enterprise a clear vision and plan, motivates and organises workers, makes sound decisions under risk (weather, prices, pests), manages change and new technology, and resolves conflicts. Good communication lets the owner instruct and train workers clearly, build relationships with customers, buyers and suppliers, negotiate prices and contracts, convince banks and government agencies to provide finance and support, market products effectively and receive feedback to improve. Without these skills even a technically sound horticulture farm will struggle with poor teamwork, lost customers and missed opportunities."),
])
PATTERN = STANDARD
