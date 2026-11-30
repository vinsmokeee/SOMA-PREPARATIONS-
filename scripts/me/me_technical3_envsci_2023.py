"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern.
Replaced by new MCQs (marked new): 7 (all four gases have a warming effect), 9 (founding year of the NEC could not be
confirmed), 17 (biological corridors are about 8.6% of Bhutan - no option matches), 25 (more than one option defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2023, batch 1"
GROUP_TAG = "envsci2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Environmental Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"

MCQ = r"""[
{
"n": 1,
"stem": "The “Our Common Future” report was also known as which of the following?",
"opts": [
"The Sustainability Report",
"Stockholm Report",
"The Brundtland Report",
"None of the above"
]
},
{
"n": 2,
"stem": "What is the basic idea behind sustainability?",
"opts": [
"That we live in a world of limited resources.",
"That we want to keep the world as it is.",
"That we want to get maximum out of Earth’s resources.",
"All of the above."
]
},
{
"n": 3,
"stem": "Which of the following is not a Sustainable Development Goal?",
"opts": [
"Clean Water and Sanitation",
"Reducing Inequality",
"Stopping Species Extinction",
"Affordable and Clean Energy"
]
},
{
"n": 4,
"stem": "In a circular economy, how are products ideally designed?",
"opts": [
"With the whole product life cycle in mind.",
"With the amount that can be sold in mind.",
"With the benefits of the products for the user in mind.",
"All of the above."
]
},
{
"n": 5,
"stem": "Biodiversity",
"opts": [
"increases towards the equator.",
"decreases towards the equator.",
"remains same throughout the planet.",
"has no effect on change of latitude."
]
},
{
"n": 6,
"stem": "What is Greenwashing?",
"opts": [
"The practice of falsely promoting an organization’s environmental efforts.",
"Spending more resources to promote the organization as green than are spent on production of the actual product.",
"The dissemination of all information regarding an organization’s environmental strategies, goals, motivation, and actions.",
"None of the above."
]
},
{
"n": 7,
"stem": "Which of the following has positive radiative forcing or warming effect in the global climate?",
"opts": [
"Tropospheric Ozone",
"Hydrochlorofluorocarbons (HCFCs)",
"Sulphur hexafluoride (SF6)",
"Halons"
]
},
{
"n": 8,
"stem": "Which of the following is an example of ex-situ conservation?",
"opts": [
"Biological corridors",
"Wildlife Sanctuary",
"National Park",
"Seed bank"
]
},
{
"n": 9,
"stem": "The National Environment Commission was established in which of the following year?",
"opts": [
"1989",
"1990",
"1991",
"1992"
]
},
{
"n": 10,
"stem": "Water pollution can be identified by testing its",
"opts": [
"PH level",
"Biological Oxygen Demand (BOD)",
"Both (a) and (b)",
"None of the above"
]
},
{
"n": 11,
"stem": "Legumes are used for obtaining",
"opts": [
"Carbohydrates",
"Oils",
"Protein",
"Fibers"
]
},
{
"n": 12,
"stem": "Greenhouse gases are",
"opts": [
"absorbers of long-wave radiations form earth.",
"transparent to both solar radiation and long-wave radiations from earth.",
"absorbers of solar radiations for warming the atmosphere of earth.",
"transparent to emissions from earth for passage into outer space."
]
},
{
"n": 13,
"stem": "Which of the following is not a source of fresh water?",
"opts": [
"Glacial and ice sheets",
"Groundwater",
"Surface runoffs",
"Oceans"
]
},
{
"n": 14,
"stem": "What form of energy is radiated by the earth and trapped by greenhouse gases to cause global warming?",
"opts": [
"Radio wave",
"Infrared light",
"Ultraviolet light",
"Visible light"
]
},
{
"n": 15,
"stem": "Which of the following are major environmental issues involved in mining?",
"opts": [
"Air pollution",
"Water pollution",
"Noise pollution",
"All of the above"
]
},
{
"n": 16,
"stem": "Which of the following is not available in fertilizer?",
"opts": [
"Nitrogen",
"Phosphorus",
"Iron",
"Potassium"
]
},
{
"n": 17,
"stem": "What is the percentage of Biological Corridor in Bhutan?",
"opts": [
"9",
"10",
"11",
"12"
]
},
{
"n": 18,
"stem": "Which is the building block of both animals and plant tissues?",
"opts": [
"Sulfur",
"Carbon",
"Nitrogen",
"None of the above"
]
},
{
"n": 19,
"stem": "Which of the following methods is used to estimate flood discharge based on high water mark left over the past?",
"opts": [
"Slope-area method",
"Area-velocity method",
"Moving boat method",
"Ultrasonic method"
]
},
{
"n": 20,
"stem": "The species of a cat that lives and hunts in groups is",
"opts": [
"Leopard",
"Lion",
"Jaguar",
"Cougar"
]
},
{
"n": 21,
"stem": "At room temperature, most elements are in which phase of matter?",
"opts": [
"Solid",
"Liquid",
"Gas",
"Plasma"
]
},
{
"n": 22,
"stem": "The word atom is from a Greek word meaning",
"opts": [
"Small",
"Indivisible",
"Unseen",
"Visible"
]
},
{
"n": 23,
"stem": "Ozone in the upper atmosphere is produced from",
"opts": [
"Lightning",
"Electrical appliances on earth",
"Photochemical reactions",
"Model fractals"
]
},
{
"n": 24,
"stem": "Pollination by wind is called",
"opts": [
"Autogamy",
"Anemophily",
"Entomophily",
"Ornithophily"
]
},
{
"n": 25,
"stem": "Which of the following is not a major pollutant from automobiles?",
"opts": [
"Carbon monoxide",
"Unburned hydrocarbons",
"Nitrous oxide",
"Sulphur dioxide"
]
},
{
"n": 26,
"stem": "The first animal launched into orbit was a",
"opts": [
"Mouse",
"Monkey",
"Rabbit",
"Dog"
]
},
{
"n": 27,
"stem": "Which of the two gases are used to disinfect water in sewage treatment facilitates?",
"opts": [
"Helium and nitrogen",
"Ozone and chlorine",
"Oxygen and hydrogen",
"None of the above"
]
},
{
"n": 28,
"stem": "In a day light the human eye is most sensitive to which colour?",
"opts": [
"Green",
"Red",
"Blue",
"Black"
]
},
{
"n": 29,
"stem": "Compared to terrestrial environment, aquatic environments are more stable in",
"opts": [
"temperature range.",
"producer consumer distribution.",
"sunlight absorbed.",
"number of species."
]
},
{
"n": 30,
"stem": "What is Cartagena Protocol?",
"opts": [
"It deals with access to genetic resources and the fair and equitable sharing of benefits arising from their utilization.",
"It is an international agreement which aims to ensure the safe handling, transport and use of living modified organisms resulting from modern biotechnology that may have adverse effect on biological diversity, taking into account risks to human health.",
"It is an agreement among countries to take steps for reducing Ozone Depleting Substance.",
"None of the above."
]
}
]"""
FIX = {12: {"opts": ["absorbers of long-wave radiations from earth.", "transparent to both solar radiation and long-wave radiations from earth.", "absorbers of solar radiations for warming the atmosphere of earth.", "transparent to emissions from earth for passage into outer space."]},
       27: {"stem": "Which of the two gases are used to disinfect water in sewage treatment facilities?"}}
KEY = {
    1: ("c", "'Our Common Future' (1987) is the Brundtland Report."), 2: ("a", "Sustainability starts from the fact that Earth's resources are limited."),
    3: ("c", "There is no SDG called 'Stopping Species Extinction' (SDG 15 is Life on Land)."), 4: ("a", "Circular design considers the whole life cycle (reuse, repair, recycling)."),
    5: ("a", "Species richness generally increases towards the equator."), 6: ("a", "Greenwashing: misleading claims about environmental performance."),
    8: ("d", "A seed bank conserves outside the natural habitat (ex-situ)."), 10: ("c", "pH and BOD are both used to detect water pollution."),
    11: ("c", "Legumes (pulses) are rich in protein."), 12: ("a", "GHGs absorb long-wave (infrared) radiation emitted by the earth."),
    13: ("d", "Ocean water is saline."), 14: ("b", "The earth emits infrared radiation, which GHGs trap."), 15: ("d", "Mining pollutes air, water and causes noise."),
    16: ("c", "Common NPK fertilisers supply nitrogen, phosphorus and potassium, not iron."), 18: ("b", "Carbon is the basis of organic molecules."),
    19: ("a", "The slope-area method uses high-water marks to estimate past flood peaks."), 20: ("b", "Lions live and hunt in prides."),
    21: ("a", "Most elements are solid at room temperature."), 22: ("b", "Greek 'atomos' = indivisible."), 23: ("c", "Stratospheric ozone forms by photochemical reactions (UV splits O₂)."),
    24: ("b", "Wind pollination is anemophily."), 26: ("d", "Laika the dog (Sputnik 2, 1957)."), 27: ("b", "Ozone and chlorine are used for disinfection."),
    28: ("a", "In daylight the eye is most sensitive to green (about 555 nm)."), 29: ("a", "Water's high heat capacity keeps aquatic temperatures stable."),
    30: ("b", "The Cartagena Protocol on Biosafety covers safe handling and movement of living modified organisms."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which gas has the largest total contribution to human-caused global warming?", ["Carbon dioxide", "Sulphur dioxide", "Ozone in the stratosphere", "Nitrogen"], "a",
            "CO₂ accounts for the largest share of anthropogenic radiative forcing."),
    new_mcq(2, T, "Bhutan's Constitution requires that a minimum of how much of the country remain under forest cover for all time?", ["40%", "50%", "60%", "70%"], "c",
            "Article 5 of the Constitution: at least 60% forest cover for all time."),
    new_mcq(3, T, "Biological corridors in Bhutan mainly serve to", ["connect protected areas so wildlife can move between them", "mark international borders", "carry irrigation water", "separate farmland from towns"], "a",
            "Corridors link protected areas, allowing gene flow and wildlife movement."),
    new_mcq(4, T, "The main air pollutant from incomplete combustion of fuel in vehicles that reduces the blood's ability to carry oxygen is", ["carbon monoxide", "ozone", "carbon dioxide", "water vapour"], "a",
            "CO binds haemoglobin to form carboxyhaemoglobin."),
    saq(1, T, "What is a Nature-based Solution? (5 marks)",
        [("Definition (IUCN/ UNEA): actions to protect, sustainably manage and restore ecosystems that address societal challenges while benefiting people and biodiversity", 2),
         ("Societal challenges addressed: climate change mitigation/ adaptation, disaster risk, water and food security, health", 1.5), ("Examples (e.g. watershed/ spring-shed restoration, mangroves, green roofs, forest landscape restoration, bioengineering of slopes in Bhutan)", 1.5)],
        "Nature-based Solutions (IUCN; UNEA 2022) are actions to protect, sustainably manage and restore natural or modified ecosystems that address societal challenges effectively and adaptively, while providing benefits for human well-being and biodiversity. They tackle climate change mitigation and adaptation, disaster risk, water and food security and health. Examples: restoring watersheds and springsheds to secure drinking water, planting vegetation (bioengineering) to stabilise road slopes against landslides, forest landscape restoration, wetlands for flood control, urban green spaces and green roofs."),
    saq(2, T, "What is a Corporate Social Responsibility? (5 marks)",
        [("Definition: a business's voluntary commitment to operate ethically and contribute to sustainable development beyond profit and legal duties", 2),
         ("Dimensions: environmental, social/ community, economic, ethical; triple bottom line", 1.5), ("Examples and benefits (community projects, reducing pollution, employee welfare; reputation, licence to operate)", 1.5)],
        "Corporate Social Responsibility (CSR) is a company's commitment to act ethically and to contribute to the well-being of society and the environment beyond making profit and meeting legal requirements. It covers environmental responsibility (reducing pollution, waste and emissions), social responsibility (community development, health, education, fair labour), economic responsibility and ethical conduct - the 'triple bottom line' of people, planet and profit. Examples: a hydropower company funding local schools and restoring catchments; a mining firm rehabilitating mined land. Benefits include reputation, trust and a social licence to operate."),
    saq(3, T, "What is a seed bank? (5 marks)",
        [("Ex-situ facility storing seeds under controlled low temperature and humidity to conserve genetic diversity", 2), ("Purpose: back-up against loss, crop improvement/ breeding, restoration, food security; orthodox vs recalcitrant seeds", 1.5),
         ("Examples: National Biodiversity Centre gene bank (Serbithang), Svalbard Global Seed Vault; community seed banks", 1.5)],
        "A seed bank is an ex-situ conservation facility that stores seeds of crops and wild plants under controlled conditions - dried to low moisture and kept at low temperatures (about -18 °C for long-term storage) - so that they stay viable for decades. It conserves genetic diversity as insurance against loss from disasters, disease or climate change, supplies material for breeding and restoration, and supports food security. Orthodox seeds store well; recalcitrant seeds need other methods. Examples: the National Gene Bank at the National Biodiversity Centre, Serbithang; community seed banks; the Svalbard Global Seed Vault."),
    saq(4, T, "What is Cumulative Impact Assessment? (5 marks)",
        [("Assessment of combined effects of a project together with past, present and reasonably foreseeable future activities on valued environmental and social components", 2),
         ("Why: individually minor impacts add up (e.g. several hydropower projects on one river, roads in one valley)", 1.5), ("Steps: scope VECs and boundaries, baseline, identify other activities, assess combined impacts, mitigation/ management, monitoring", 1.5)],
        "Cumulative Impact Assessment examines the combined effects of a proposed project together with other past, present and reasonably foreseeable future activities on valued environmental and social components (such as a river, a species or a community). Individually small impacts can add up to significant ones - for example several hydropower projects, quarries and roads in the same river basin affecting fish, water flow and sediment. Steps: define valued components and spatial and time boundaries, describe the baseline, identify other developments, assess the combined impacts, propose shared mitigation and management, and monitor."),
]
C1 = """CASE I
In Bhutan there are few tools deployed to ensure that environmental concerns are taken into account while formulating, renewing, or modifying of a project. This is also further strengthened by the Environmental Assessment Act 2000 and the Regulation for the Environmental Clearance of Projects 2016. Development activities in Bhutan are subjected to the Environmental Assessment Process to ensure that they are socially acceptable, environmentally sound and economically feasible."""
C2 = """CASE II
Invasive Alien species (IAS) is considered to be one of the major drivers of biodiversity loss, thereby altering the ecosystem services and socio-economic conditions. Biodiversity is inextricably linked with the ecosystem services and human welfare. Globally, biodiversity is known to produce food and ensure nutritional security, provide herbal medicine and many other benefits. However, for the past several decades, the IAS have posed severe threats to the local biodiversity, ecosystem services, environmental quality and human health."""
Q += case("envsci2023", 1, T, C1, items=[
    ("1. What is an Environmental Impact Assessment?", 5,
     [("Process of identifying, predicting, evaluating and mitigating environmental (and social) effects of a proposed project before decisions are made", 3), ("Purpose/ Bhutan context: informs environmental clearance under EA Act 2000; screening, scoping, EMP", 2)],
     "An Environmental Impact Assessment (EIA) is a systematic process of identifying, predicting and evaluating the likely environmental and social effects of a proposed project before a decision is taken, and proposing measures to avoid, reduce or offset them. In Bhutan it is required under the Environmental Assessment Act 2000 and the 2016 Regulation, and leads to environmental clearance with conditions; steps include screening, scoping, baseline study, impact prediction, mitigation, public consultation, review and monitoring."),
    ("2. What is an Environmental Management Plan?", 5,
     [("Document setting out how mitigation measures identified in the EIA will be implemented during construction and operation", 2), ("Contents: impacts and mitigation, monitoring plan and indicators, responsibilities, schedule, budget, reporting, emergency/ contingency", 3)],
     "An Environmental Management Plan (EMP) is the part of the EIA that sets out how the identified impacts will be managed during construction, operation and closure. It lists each impact and its mitigation measure, monitoring parameters and frequency, responsible persons or agencies, schedule and budget, reporting arrangements, training, and emergency and contingency plans; it becomes a condition of the environmental clearance and is checked by the regulator."),
    ("3. What is the difference between Environmental Impact Assessment and Strategic Environmental Assessment?", 10,
     [("EIA: project level, reactive, specific site, after design, detailed mitigation of one project", 4), ("SEA: policies, plans and programmes, proactive and early, broader scale, considers alternatives and cumulative impacts, sets framework for later EIAs", 4), ("Example in Bhutan (e.g. SEA of hydropower master plan/ urban plan vs EIA of a single plant/ road)", 2)],
     "EIA is applied to individual projects (a road, mine or hydropower plant) at a specific site, usually after the project is designed; it is more reactive and gives detailed, site-specific mitigation. SEA is applied to policies, plans and programmes (a sector master plan, a regional or urban development plan) at an early stage; it is proactive, covers a larger area and longer time, compares strategic alternatives, addresses cumulative impacts and sustainability, and sets the framework within which later project EIAs are done. For example, an SEA of the national hydropower master plan would decide which basins to develop, while an EIA would assess a single plant."),
    ("4. Why is Public Consultation important in the Environmental Impact Assessment Process?", 10,
     [("Identifies local concerns, knowledge and impacts missed by experts; improves baseline and alternatives", 3), ("Transparency, accountability, legitimacy and trust; affected people's rights and free prior informed participation", 3),
      ("Reduces conflicts and delays; better mitigation and compensation; required by Bhutan's regulations; methods (meetings with gewog/ dzongkhag, notices, hearings)", 4)],
     "Public consultation lets affected communities and stakeholders voice concerns and share local knowledge (land use, water sources, sacred sites, wildlife) that experts may miss, improving the baseline, alternatives and mitigation. It makes the process transparent and accountable, respects people's right to be informed and involved, and builds trust and acceptance. It reduces conflicts, complaints and costly delays later, and helps agree fair compensation and benefit sharing. Bhutan's regulations require consultation with local communities and local governments (e.g. public meetings, notices and no-objection from gewogs) for many projects."),
    ("5. List both positive and negative environmental impacts associated with mining in Bhutan and explain each one of them.", 20,
     [("Positive: revenue and royalties, employment, raw materials for industry/ construction, infrastructure (roads), local business; reclamation can create usable land", 6),
      ("Negative: deforestation and habitat/ biodiversity loss, soil erosion and landslides, water pollution and siltation, dust/ air pollution, noise and blasting vibration, loss of farmland and water sources, visual/ landscape impact, social conflict, health", 10),
      ("Explanation with Bhutan examples (dolomite/ limestone/ gypsum/ coal in Samtse, Pemagatshel, Dewathang); mitigation mention", 4)],
     "Positive: mining (dolomite, limestone, gypsum, coal, quartzite - mainly in Samtse, Pemagatshel and Samdrup Jongkhar) provides government revenue and royalties, export earnings, jobs, raw materials for cement, ferro-silicon and construction industries, and roads and services in remote areas; properly reclaimed sites can become plantations or usable land. Negative: clearing forests destroys habitat and biodiversity; removal of vegetation and dumping of overburden cause soil erosion, slope instability and landslides; runoff carries silt and chemicals into streams, harming aquatic life and drinking and irrigation water; blasting, crushing and trucks produce dust (respiratory problems) and noise and vibration; farmland and springs can be lost; open pits scar the landscape; and conflicts arise with communities over compensation, damage to houses and sacred sites. These are managed through EIA conditions, benching and slope protection, settling ponds, dust suppression, progressive reclamation and monitoring."),
])
Q += case("envsci2023", 2, T, C2, items=[
    ("1. What is Invasive Alien Species?", 5,
     [("Species introduced (deliberately or accidentally) by humans outside their natural range", 2), ("that establish, spread and cause harm to biodiversity, ecosystems, economy or human health", 2), ("Example", 1)],
     "Invasive alien species are plants, animals or micro-organisms introduced by human activity - deliberately or accidentally - outside their natural range, which establish themselves, spread rapidly and cause harm to native biodiversity, ecosystem services, the economy or human health. Example: Parthenium hysterophorus (congress grass) spreading along roads in southern Bhutan."),
    ("2. List some of the negative impacts of Invasive Alien Species and describe each one of them.", 20,
     [("Biodiversity: outcompete/ displace native species, predation, hybridisation, disease transmission, local extinctions", 6), ("Ecosystem services: change soil, water and fire regimes, reduce pasture/ forest productivity, block waterways", 5),
      ("Economic: crop and livestock losses, control costs, reduced grazing land, damage to infrastructure/ tourism", 5), ("Human/ animal health: allergies and dermatitis (Parthenium), toxic plants, vectors of disease", 4)],
     "(1) Loss of native biodiversity - invasive species outcompete native plants for light, water and nutrients, prey on native animals, hybridise with them or bring diseases, leading to local extinctions. (2) Altered ecosystems - they change soil chemistry, nutrient cycles, water flow and fire regimes, form dense thickets that block regeneration, and choke wetlands and waterways (e.g. water hyacinth). (3) Economic losses - weeds invade crops and pastures and reduce yields and grazing; pests damage crops and forests; control is costly. (4) Human and animal health - Parthenium causes dermatitis, asthma and allergies; some invasive plants are toxic to livestock; invasive mosquitoes and snails spread diseases. (5) Socio-cultural and tourism losses where landscapes and medicinal plants are degraded."),
    ("3. List some of the invasive species - both plants and animals - found in Bhutan.", 10,
     [("Plants (any 4-5): Parthenium hysterophorus, Ageratina adenophora (crofton weed), Chromolaena odorata, Lantana camara, Mikania micrantha, Eichhornia crassipes, Ageratum conyzoides, Mimosa", 6), ("Animals (any 2-3): African giant snail (Achatina fulica), brown trout/ exotic fish, fall armyworm, common myna/ feral animals", 4)],
     "Plants: Parthenium hysterophorus (congress grass), Ageratina adenophora (crofton weed) and Chromolaena odorata, Lantana camara, Mikania micrantha (mile-a-minute), Eichhornia crassipes (water hyacinth), Ageratum conyzoides and Mimosa species. Animals: the giant African land snail (Achatina fulica), introduced brown trout and other exotic fish in rivers, the fall armyworm (Spodoptera frugiperda) attacking maize since 2019, and feral domestic animals."),
    ("4. Describe some methods to control invasive alien species.", 15,
     [("Prevention: biosecurity/ quarantine at borders (BAFRA), risk assessment, awareness - most cost-effective", 4), ("Early detection and rapid response; mapping and monitoring", 3),
      ("Control: mechanical/ manual (uprooting before flowering), chemical (targeted herbicides), biological (host-specific natural enemies e.g. Zygogramma beetle for Parthenium), cultural/ ecological restoration with native species; integrated management", 6), ("Policy/ community participation, national IAS strategy, research", 2)],
     "Prevention is cheapest: plant and animal quarantine and inspection at borders (BAFRA), risk assessment before importing species, and public awareness. Early detection and rapid response: survey and map new invasions and remove them before they spread. Control methods: mechanical/manual - uprooting, cutting or burning plants before they set seed, trapping animals; chemical - targeted herbicides or pesticides used carefully; biological - releasing host-specific natural enemies after testing (e.g. the Mexican beetle Zygogramma bicolorata against Parthenium); cultural and ecological - restoring native vegetation, grazing management and maintaining healthy ecosystems that resist invasion. Integrated management combining these methods, with community participation, a national IAS strategy, research and long-term monitoring, works best."),
])
PATTERN = STANDARD
