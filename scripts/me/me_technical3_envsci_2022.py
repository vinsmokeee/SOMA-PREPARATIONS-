"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern; no re-layout was needed
(30 MCQs, 4 short answers x 5, two 50-mark cases, as printed).
Repeats (same question already live for Environmental Science, recorded as 2022 appearances, NOT loaded and not padded):
MCQ 18 (gases to disinfect sewage), 20 (aquatic environments more stable), 24 (environmental issues of mining),
26 (one-way ecological cycle). So Part I has 26 MCQs here.
Replaced by new MCQs (marked new): 7 (option c is not an effect of reusing or recycling - 'all of the above' is flawed),
8 (year SEA was formally established in Bhutan could not be confirmed), 16 (more than one option defensible: CO2 and
'nitrous oxide' are both arguable), 17 (radioactivity and thermal pollution both defensible), 29 (wording about 'the repair'
does not fit Environmental Risk Assessment; no clean answer).
Fixes: MCQ 21 'dependent of' -> 'dependent on'; MCQ 25 'Word' -> 'World'; short answer 4 'thy' -> 'they'.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2022, batch 1"
GROUP_TAG = "envsci2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Environmental Science", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following levels of organization is arranged in the correct sequence from most to least inclusive?",
"opts": [
"Ecosystem, community, population, individual.",
"Community, ecosystem, individual, population.",
"Individual, population, community, ecosystem.",
"Individual, community, population, ecosystem."
]
},
{
"n": 2,
"stem": "Which one of the following is the environmental Mitigation hierarchy?",
"opts": [
"Prevent, control and remedy.",
"Avoid, minimize and mitigate.",
"Collect data, monitor and enforce.",
"Consider alternative, choose and prepare Environmental Management Plan."
]
},
{
"n": 3,
"stem": "Strategic Environmental Assessment can be understood as a",
"opts": [
"systematic process for evaluating the environmental consequences of a proposed policy, program or projects.",
"systematic process for evaluating the environmental consequences of policy, plan or projects.",
"systematic process for evaluating the environmental consequences of policy, plan or program.",
"None of the above."
]
},
{
"n": 4,
"stem": "Which of the following is the most responsible for world water crisis?",
"opts": [
"Dams",
"Floods",
"Drought",
"Population growth"
]
},
{
"n": 5,
"stem": "Which of the following is a biodegradable waste?",
"opts": [
"Plastics",
"Polythene",
"Non-woven bags",
"None of the above"
]
},
{
"n": 6,
"stem": "The pollution which does not cause persistent harm to life supporting system is__________.",
"opts": [
"noise pollution",
"radiation pollution",
"organochlorine pollution",
"none of the above"
]
},
{
"n": 7,
"stem": "Reusing or recycling old items instead of buying new ones helps shrink your carbon footprint by",
"opts": [
"eliminating the need for new packaging to be created.",
"cutting out the carbon dioxide when transporting new products to the store.",
"making sure you don’t buy more than you need.",
"All of the above"
]
},
{
"n": 8,
"stem": "Strategic Environmental Assessment in Bhutan was formally established in Bhutan________.",
"opts": [
"2000",
"2001",
"2002",
"2007"
]
},
{
"n": 9,
"stem": "Measure of biodiversity of an area is",
"opts": [
"the number of species found there.",
"the range of different life forms.",
"Both (a) and (b).",
"None of the above."
]
},
{
"n": 10,
"stem": "Which of the following factor(s) is/are responsible for degradation of soil?",
"opts": [
"Chemical fertilizers",
"Landslides",
"Floods",
"All of the above"
]
},
{
"n": 11,
"stem": "A type of plastic that is biodegradable has been in the news. The ingredient that makes it biodegradable is__________________.",
"opts": [
"Vegetable oil",
"Petroleum",
"Cornstarch",
"None of the Above"
]
},
{
"n": 12,
"stem": "The science of weights and measures is called________________.",
"opts": [
"Metrology",
"Meteorology",
"Mineralogy",
"Morphology"
]
},
{
"n": 13,
"stem": "Some technique (s) for removing particulates from flue gas produced from the combustion of coal is/are __________________________.",
"opts": [
"electrostatic precipitation",
"fabric filter or baghouse",
"wet scrubbers",
"All of the above"
]
},
{
"n": 14,
"stem": "The most commercial nuclear power plants worldwide are cooled by:",
"opts": [
"Sodium",
"Mercury",
"Helium",
"Water"
]
},
{
"n": 15,
"stem": "The study of poisons is called:",
"opts": [
"Oncology",
"Toxicology",
"Phrenology",
"None of the above"
]
},
{
"n": 16,
"stem": "Which of the following is NOT a major pollutant from automobiles?",
"opts": [
"Carbon dioxide",
"Unburned hydrocarbons",
"Nitrous oxide",
"Sulfur dioxide"
]
},
{
"n": 17,
"stem": "The most serious environmental pollution from a nuclear reactor is:",
"opts": [
"Radioactivity",
"Particulate formation",
"Thermal pollution",
"None of the above"
]
},
{
"n": 18,
"stem": "Which two gases are used to disinfect water in sewage treatment facilities?",
"opts": [
"Helium and nitrogen",
"Ozone and chlorine",
"Oxygen and hydrogen",
"Nitrogen and chlorine"
]
},
{
"n": 19,
"stem": "The estrogen and androgen hormones which regulate sexual development and function are structurally related to:",
"opts": [
"Beta carotene",
"Ethanol",
"Adrenaline",
"Cholesterol"
]
},
{
"n": 20,
"stem": "Compared to terrestrial environment, aquatic environments are more stable in",
"opts": [
"temperature range.",
"producer consumer distribution.",
"sunlight absorbed.",
"number of species."
]
},
{
"n": 21,
"stem": "Evaporation from water surfaces exposed to air is not dependent of the",
"opts": [
"velocity of the wind.",
"humidity.",
"temperature.",
"depth of the water."
]
},
{
"n": 22,
"stem": "The phenomenon of occurrence of additional species in the ecotone or transitional zone between adjoining ecosystems is known as:",
"opts": [
"Edge effect",
"Root effect",
"Coolidge effect",
"None of the above"
]
},
{
"n": 23,
"stem": "What is a set of organisms that resemble one another in appearance and behavior called?",
"opts": [
"Exons",
"Prions",
"Species",
"All of the above"
]
},
{
"n": 24,
"stem": "Which of the following are major environmental issues associated with mining?",
"opts": [
"Air pollution",
"Water pollution",
"Soil degradation",
"All of the above"
]
},
{
"n": 25,
"stem": "In Bhutan, Word Environment Day is celebrated every year on_____________",
"opts": [
"22nd May.",
"4th June.",
"5th June.",
"16th September."
]
},
{
"n": 26,
"stem": "An example of one-way ecological cycle is:",
"opts": [
"Carbon dioxide cycle",
"Water cycle",
"Energy cycle",
"All of the above"
]
},
{
"n": 27,
"stem": "Bhutan designated its first protected area in",
"opts": [
"1961",
"1964",
"1966",
"1974"
]
},
{
"n": 28,
"stem": "The National Biodiversity Strategies and Action Plan was published in",
"opts": [
"2012",
"2013",
"2014",
"2020"
]
},
{
"n": 29,
"stem": "The main purpose of the Environmental Risk Assessment is to",
"opts": [
"ensure maximum local employment on the project.",
"eliminate any disruption to the environment during repair.",
"minimize the number of people likely to object to the project.",
"balance any environmental damage against the benefit of the repair."
]
},
{
"n": 30,
"stem": "What is Nagoya Protocol?",
"opts": [
"It deals with access to genetic resources and the fair and equitable sharing of benefits arising from their utilization.",
"It is an international agreement which aims to ensure the safe handling, transport and use of living modified organisms resulting from modern biotechnology that may have adverse effect on biological diversity, taking into account risks to human health.",
"It is an agreement among countries to take steps for reducing Ozone Depleting Substance.",
"None of the above."
]
}
]"""
FIX = {21: {"stem": "Evaporation from water surfaces exposed to air is not dependent on the"},
       25: {"stem": "In Bhutan, World Environment Day is celebrated every year on_____________"}}
KEY = {
    1: ("a", "From most to least inclusive: ecosystem > community > population > individual."),
    2: ("b", "The mitigation hierarchy: first avoid impacts, then minimise them, then mitigate (restore/ offset) what remains."),
    3: ("c", "SEA applies to policies, plans and programmes; project-level assessment is EIA."),
    4: ("d", "Population growth drives rising demand for water and is the main cause of the global water crisis."),
    5: ("d", "Plastics, polythene and non-woven (polypropylene) bags are all non-biodegradable."),
    6: ("a", "Noise stops when the source stops; it leaves no persistent residue in air, water or food chains."),
    9: ("c", "Biodiversity is measured both by the number of species (richness) and the variety of life forms."),
    10: ("d", "Over-use of chemical fertilisers, landslides and floods all degrade soil."),
    11: ("c", "Biodegradable plastics such as PLA are made from cornstarch."), 12: ("a", "Metrology is the science of measurement (weights and measures)."),
    13: ("d", "ESPs, fabric filters (baghouses) and wet scrubbers all remove particulates from flue gas."),
    14: ("d", "Most commercial reactors are light-water reactors, cooled by ordinary water."), 15: ("b", "Toxicology is the study of poisons."),
    19: ("d", "Oestrogens and androgens are steroid hormones derived from cholesterol."),
    21: ("d", "Evaporation depends on wind, humidity and temperature, not on the depth of the water."),
    22: ("a", "More species in the ecotone between two ecosystems is the edge effect."),
    23: ("c", "A species is a group of similar organisms (that can interbreed)."), 25: ("c", "World Environment Day is 5 June."),
    27: ("c", "Manas Wildlife Sanctuary, 1966 (as the paper's Case I also states)."),
    28: ("c", "Bhutan's current NBSAP is the 2014 edition (National Biodiversity Strategies and Action Plan of Bhutan 2014)."),
    30: ("a", "The Nagoya Protocol (2010) covers access to genetic resources and fair and equitable benefit sharing."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The 'embodied carbon' of a product refers to", ["the greenhouse gases emitted in extracting its materials, making, transporting and disposing of it", "the carbon stored in the product as charcoal", "the carbon dioxide it absorbs while being used", "the carbon content shown on its label"], "a",
            "Embodied carbon is the life-cycle emissions of making and moving a product, which reuse and recycling avoid."),
    new_mcq(2, T, "In the Environmental Impact Assessment process, 'scoping' means", ["identifying the key issues and impacts to be studied and setting the terms of reference", "monitoring the project after it is built", "the final decision on environmental clearance", "paying compensation to affected people"], "a",
            "Scoping follows screening: it decides which impacts matter and sets the ToR for the study."),
    new_mcq(3, T, "A catalytic converter in a petrol vehicle mainly reduces emissions of", ["carbon monoxide, unburned hydrocarbons and nitrogen oxides", "carbon dioxide only", "water vapour", "lead and dust"], "a",
            "A three-way converter oxidises CO and hydrocarbons and reduces NOx to nitrogen."),
    new_mcq(4, T, "Thermal pollution of rivers is mainly caused by", ["discharge of heated cooling water from power plants and industries", "pesticide runoff from farms", "plastic waste", "sewage containing nitrates"], "a",
            "Warm cooling water lowers dissolved oxygen and harms aquatic life."),
    new_mcq(5, T, "In environmental risk assessment, risk is usually expressed as a combination of", ["the likelihood of harm and the severity (consequence) of that harm", "the cost and the size of the project", "the number of people employed and the project area", "the duration of construction and the budget"], "a",
            "Risk = probability (likelihood/ exposure) x consequence (severity of the hazard)."),
    saq(1, T, "What is Herbarium? (5 marks)",
        [("Definition: a collection of preserved (pressed, dried, mounted) plant specimens with labels, arranged by a classification system, kept for scientific study", 2),
         ("Preparation and data: collecting, pressing, drying, poisoning/ freezing against pests, mounting on sheets, label with name, place, date, collector, habitat; voucher specimens", 1.5),
         ("Uses: identification and taxonomy, record of flora and distribution, reference for research and conservation; example (National Herbarium, National Biodiversity Centre, Serbithang; Kew)", 1.5)],
        "A herbarium is a collection of preserved plant specimens - pressed, dried and mounted on sheets - each labelled with its scientific name, place and date of collection, habitat, altitude and collector, and stored in cabinets arranged by a classification system. Specimens are protected from insects by freezing or chemicals. A herbarium is used to identify plants and study taxonomy, as a permanent record of a country's flora and where species grow, as voucher evidence for research (ecology, medicinal plants, EIA surveys) and to plan conservation. In Bhutan the National Herbarium is at the National Biodiversity Centre, Serbithang; a famous international one is at Kew, UK."),
    saq(2, T, "What is a circular economy? (5 marks)",
        [("Definition: an economic system that keeps products and materials in use for as long as possible and designs out waste and pollution, instead of take-make-dispose (linear economy)", 2),
         ("Principles: design out waste, keep products and materials in use (reduce, reuse, repair, remanufacture, recycle), regenerate natural systems", 1.5),
         ("Examples and benefits (composting organic waste, recycling, repair, sharing; less waste and resource use, jobs, lower emissions)", 1.5)],
        "A circular economy is an economic system that keeps products, components and materials in use at their highest value for as long as possible and designs out waste and pollution, instead of the linear 'take-make-dispose' model. Its principles are to design products for durability, repair and recycling; keep products and materials circulating through reduce, reuse, repair, refurbishing, remanufacturing and recycling; and regenerate natural systems, for example by returning organic matter to the soil as compost. Examples: composting kitchen waste, collecting and recycling PET bottles and scrap metal, repair shops and sharing schemes. Benefits: less waste going to landfills, lower use of raw materials and energy, lower emissions and new green jobs."),
    saq(3, T, "What are Multilateral Environment Agreements? (5 marks)",
        [("Definition: legally binding agreements among three or more states to address environmental problems, often transboundary or global", 2),
         ("Examples: UNFCCC/ Kyoto/ Paris Agreement, CBD (Cartagena, Nagoya), Vienna Convention/ Montreal Protocol, Basel, Ramsar, CITES, UNCCD, Stockholm", 2),
         ("Features: parties, COPs, secretariats, national reporting and obligations; Bhutan is a party to several", 1)],
        "Multilateral Environmental Agreements (MEAs) are legally binding agreements between three or more countries to tackle environmental problems that cross borders or are global, such as climate change, biodiversity loss, ozone depletion and hazardous waste. Examples: the UN Framework Convention on Climate Change with the Kyoto Protocol and Paris Agreement; the Convention on Biological Diversity with its Cartagena and Nagoya Protocols; the Vienna Convention and Montreal Protocol on ozone-depleting substances; the Basel Convention on hazardous wastes; the Ramsar Convention on wetlands; CITES on trade in endangered species; and the UN Convention to Combat Desertification. Parties meet at Conferences of the Parties, have a secretariat, take on obligations and report nationally; Bhutan is a party to many of them and implements them through national laws, strategies and action plans."),
    saq(4, T, "What are Environmental Standards and why are they important in the context of Environmental Impact Assessment? (5 marks)",
        [("Definition: legally set limits or criteria for environmental quality (ambient air, water, noise) and for emissions/ effluents from sources", 2),
         ("Importance in EIA: benchmark to predict and judge significance of impacts, design mitigation, set clearance conditions, monitoring and compliance/ enforcement, protect health", 3)],
        "Environmental standards are legally set numerical limits or criteria for the quality of the environment (ambient air, water and noise quality) and for the pollutants that sources may release (emission and effluent standards, e.g. for industries, vehicles and incinerators); in Bhutan they are issued by the National Environment Commission. In EIA they are important because they provide the benchmark against which baseline conditions and predicted impacts are compared, so the significance of an impact can be judged objectively; they guide the design of mitigation measures; they become conditions in the environmental clearance; and they are the yardstick for monitoring, compliance checking and enforcement, protecting human health and ecosystems."),
]
C1 = """CASE I
Formal conservation in Bhutan started from 1960s with designation of first Manas Wildlife Sanctuary in 1966. Currently, Bhutan has about 70 percent of the total land under forest cover and 51.44 percent of the total land area under protected areas and biological corridors. Bhutan is part of the Eastern Himalayan region which contains parts of three global hotspots, 60 ecoregions, 330 important bird areas, 53 important plant areas, and a large number of wetlands. Bhutan's current status of biodiversity is a result of far-sighted vision and leadership of our Kings. As a consequences, Bhutan is blessed to still enjoy the biological diversity but pressures from development activities is increasing. With this brief background, please answer the following:"""
C2 = """CASE II
Bhutan's freshwater system is mostly sourced from monsoon contributing about 72 percent of the feed and the rest are supplemented by glaciers and snow melts, wetlands and springs. Overall, we are blessed with combined outflow from the basins estimated at 70,576 MCM per annum or 2,238 cubic metre per second. This corresponds to 94,500 cubic metre per capita per year water availability as one of the highest in the world.
Water is the most essential basic necessity required for sustaining livelihoods, socio-economic development and maintaining ecosystem services. Water is at the heart of sustainable development, linking to almost all the Sustainable Development Goals and thus playing a pivotal role in delivering the said targets. Fresh water is becoming progressively scarcer if not scarce. With this brief background on water, answer the following:"""
Q += case("envsci2022", 1, T, C1, items=[
    ("1. What is Biological Diversity?", 5,
     [("Definition (CBD): the variability among living organisms from all sources (terrestrial, marine, aquatic) and the ecological complexes they are part of", 2), ("Three levels: genetic, species and ecosystem diversity, each explained", 3)],
     "Biological diversity (biodiversity) is, in the words of the Convention on Biological Diversity, the variability among living organisms from all sources, including terrestrial, marine and other aquatic ecosystems and the ecological complexes of which they are part. It includes diversity within species (genetic diversity, e.g. the many local rice varieties or native cattle breeds), between species (species diversity, e.g. the number of plant, bird and mammal species in an area) and of ecosystems (ecosystem diversity, e.g. subtropical forests, broadleaf and conifer forests, alpine meadows and wetlands)."),
    ("2. Discuss some utilitarian and some intrinsic values of biological diversity.", 5,
     [("Utilitarian (instrumental) values: direct use - food, timber, fuelwood, medicine, fibre, genes for breeding; indirect use - ecosystem services (water, pollination, soil, climate); recreation/ ecotourism; option value", 3),
      ("Intrinsic values: species have value in themselves regardless of use; ethical, cultural and spiritual values (Buddhist respect for all sentient life, sacred sites)", 2)],
     "Utilitarian (instrumental) values are the benefits biodiversity gives people. Direct uses include food, timber, fuelwood, fodder, fibre, medicinal plants (e.g. cordyceps and plants used in traditional medicine) and genes for breeding crops and livestock; indirect uses are ecosystem services such as clean water from forested watersheds, pollination, soil fertility and climate regulation; and there are recreation and ecotourism values and the option value of species that may be useful in future. Intrinsic values hold that every species and ecosystem is valuable in itself, whether or not it is useful to humans. In Bhutan this is reflected in Buddhist respect for all sentient beings and in the protection of sacred mountains, lakes and forests."),
    ("3. List direct threats to biodiversity in Bhutan and explain each one of them?", 20,
     [("Habitat loss and fragmentation from development: roads, hydropower, transmission lines, mining, urbanisation, farm expansion", 4), ("Forest fires", 2),
      ("Over-harvesting/ unsustainable use: timber, fuelwood, NWFPs (e.g. cordyceps, medicinal plants), overgrazing", 3), ("Poaching and illegal wildlife trade", 3),
      ("Human-wildlife conflict and retaliatory killing", 2), ("Invasive alien species", 2), ("Pollution (solid waste, water and air pollution, agrochemicals)", 2), ("Climate change (shifting ranges, glacial retreat, drying wetlands)", 2)],
     "(1) Habitat loss and fragmentation: forests are cleared and divided by roads, farm roads, hydropower projects, transmission lines, mines and quarries, urban expansion and farmland, reducing habitat and cutting wildlife movement. (2) Forest fires, mostly human-caused in the dry winter, destroy vegetation, wildlife and soil, especially in chir pine and blue pine forests. (3) Over-harvesting and unsustainable use: timber, fuelwood, bamboo and cane, and high-value non-wood products such as cordyceps and medicinal plants, plus overgrazing of pastures by livestock, reduce populations and degrade habitats. (4) Poaching and illegal wildlife trade target species such as tiger, musk deer, bear (gall bladder) and pangolin. (5) Human-wildlife conflict: crop raiding and livestock depredation lead to retaliatory killing of predators and other animals. (6) Invasive alien species such as Parthenium, Lantana and Chromolaena outcompete native plants. (7) Pollution from solid waste, sewage, agrochemicals and construction spoil degrades rivers and wetlands. (8) Climate change shifts species' ranges upwards, dries wetlands and springs, causes glacial retreat and more extreme events, putting alpine and freshwater species at risk."),
    ("4. List indirect threats to biodiversity in Bhutan and explain each one of them?", 10,
     [("Population growth and rural-urban migration/ urbanisation raising demand for land, water and resources", 2), ("Economic development pressure and infrastructure-led growth; demand from markets (local and across the border)", 2),
      ("Poverty and dependence on natural resources for livelihoods", 2), ("Weak enforcement, limited institutional capacity, funding and data; poor land-use planning and coordination between sectors", 2), ("Low awareness; changing values and consumption patterns", 2)],
     "Indirect threats are the underlying drivers behind the direct threats. (1) Population growth and urbanisation increase demand for land, timber, water, energy and food and concentrate waste. (2) Development pressure: national goals for hydropower, roads, mining and industry, and market demand (including cross-border demand for wildlife products and timber), drive conversion of habitats. (3) Poverty and dependence of rural households on forests for fuelwood, fodder, grazing and income. (4) Policy and institutional gaps: weak enforcement and monitoring, limited staff, funding and biodiversity data, and poor land-use planning and coordination between sectors, so impacts are not fully considered. (5) Low awareness and changing consumption patterns and values, which reduce traditional restraint in resource use."),
    ("5. Discuss some of the importance of biodiversity.", 10,
     [("Provisioning: food, fodder, timber, fuel, medicine, genetic resources for agriculture/ livestock improvement", 3), ("Regulating/ supporting ecosystem services: water supply for hydropower and irrigation, soil fertility, pollination, climate regulation, carbon sink, disaster risk reduction", 3),
      ("Economic: high-value low-volume tourism, NWFP income (cordyceps), hydropower depends on forested watersheds", 2), ("Cultural, spiritual, aesthetic, scientific and education values; Gross National Happiness and constitutional mandate", 2)],
     "Biodiversity provides food, fodder, timber, fuelwood, fibre and medicines (including the plants used in Sowa Rigpa) and the genetic resources to improve crops and livestock. Healthy ecosystems regulate water flow and quality - vital for drinking water, irrigation and Bhutan's hydropower - maintain soil fertility, pollinate crops, store carbon (keeping Bhutan carbon negative) and reduce disasters such as landslides and floods. It supports the economy through nature-based, high-value low-volume tourism and income from non-wood forest products such as cordyceps. It also has cultural, spiritual and aesthetic value (sacred mountains, lakes and forests), scientific and educational value, and it underpins Gross National Happiness, in which environmental conservation is one of the four pillars."),
])
Q += case("envsci2022", 2, T, C2, items=[
    ("1. Mention and discuss different uses of water in Bhutan.", 5,
     [("Hydropower generation (major economic use, largely non-consumptive)", 1), ("Agriculture: irrigation of paddy and other crops, livestock", 1), ("Domestic/ drinking water and sanitation (rural and urban)", 1),
      ("Industry and mining", 1), ("Environmental flows/ ecosystems, cultural/ religious uses (water-driven prayer wheels, holy springs), recreation/ tourism", 1)],
     "Hydropower: Bhutan's largest use of water and main source of revenue and clean energy; it uses river flow without consuming most of it. Agriculture: irrigation of paddy, other crops and orchards, and water for livestock - the largest consumptive use. Domestic: drinking water, cooking and sanitation in rural villages and fast-growing towns. Industry and mining: cooling and processing in industries in the south and in mines and quarries. Ecosystems and culture: water must remain in rivers and wetlands for fish and wildlife (environmental flows), and water has cultural and religious uses such as water-driven prayer wheels and holy springs (drupchhu), as well as tourism and recreation."),
    ("2. Briefly explain global trends in water.", 5,
     [("Rising demand from population growth, urbanisation, agriculture (about 70% of withdrawals), industry and energy", 2), ("Growing water stress/ scarcity; groundwater depletion; billions still lack safely managed drinking water and sanitation", 1.5),
      ("Pollution and declining quality; climate change - glacier retreat, more floods and droughts, changing rainfall; transboundary competition", 1.5)],
     "Global demand for water keeps rising with population growth, urbanisation, economic growth and changing diets; agriculture takes about 70% of freshwater withdrawals, followed by industry, energy and domestic use. More regions face water stress and scarcity, and groundwater is being over-pumped in many places. Billions of people still lack safely managed drinking water and sanitation (SDG 6 is off track). Water quality is declining from untreated wastewater, agricultural runoff and industrial pollution. Climate change is making rainfall less predictable, increasing floods and droughts, and shrinking glaciers that feed rivers such as those of the Himalaya, which increases competition and the need for cooperation over shared rivers."),
    ("3. What is Integrated Water Resource Management Plan?", 5,
     [("IWRM: process that promotes coordinated development and management of water, land and related resources to maximise economic and social welfare equitably without compromising vital ecosystems (GWP definition)", 2),
      ("Features: river basin as unit, all sectors and uses, stakeholder participation, balance of economic efficiency, equity and environmental sustainability", 2), ("The plan sets out how this is done in a country/ basin (assessment, priorities, allocation, institutions, actions)", 1)],
     "Integrated Water Resources Management (IWRM) is a process that promotes the coordinated development and management of water, land and related resources in order to maximise economic and social welfare in an equitable manner without compromising the sustainability of vital ecosystems (Global Water Partnership). It treats the river basin as the planning unit, considers all water uses together (drinking, irrigation, hydropower, industry, environment), involves all stakeholders including communities and local governments, and balances efficiency, equity and environmental sustainability. An IWRM plan is the document for a country or river basin that assesses water resources and demand, sets priorities and allocation, identifies issues (scarcity, pollution, floods), and lays down actions, institutions and monitoring to manage water in this integrated way."),
    ("4. In Bhutan Hydropower is built on the river. List and explain adverse impacts of Hydropower construction in Bhutan.", 25,
     [("Land and forest clearing; loss and fragmentation of habitat and biodiversity", 4), ("Muck/ spoil disposal, slope instability, landslides, soil erosion and sedimentation of rivers", 4),
      ("Altered river flow: dewatered stretches below dams, reduced environmental flow, blocked fish migration (e.g. mahseer, snow trout), changes to aquatic life", 5), ("Water quality: turbidity, construction waste, sewage from labour camps; dust, noise, blasting vibration", 4),
      ("Social: land acquisition, loss of farmland, water sources and cultural sites; influx of workers, pressure on services, social problems", 4), ("Safety and other: geological risks (tunnelling surprises, subsidence), GLOF/ flood risk, reservoir-induced issues; cumulative impacts of several projects in one basin; mitigation mention", 4)],
     "(1) Land and biodiversity: dams, reservoirs, roads, colonies, transmission lines and quarries require clearing forests, destroying and fragmenting habitats and disturbing wildlife. (2) Muck and slopes: tunnelling and excavation produce huge volumes of spoil; poorly managed muck dumps, road cutting and blasting cause slope failures, landslides, soil erosion and heavy sediment loads in rivers. (3) River flow and aquatic life: diverting water into tunnels leaves stretches below the dam with very little water; dams block fish migration (e.g. golden mahseer and snow trout), change temperature and sediment flow, and flushing of reservoirs can kill fish. (4) Pollution and nuisance: turbid water, cement, oil and construction waste, and sewage and solid waste from labour camps pollute rivers; dust, noise, blasting and heavy traffic affect nearby villages. (5) Social impacts: acquisition of farmland and houses, loss of irrigation channels, springs and drinking water sources, damage to cultural and religious sites, and an influx of thousands of workers that strains water, health services and roads and can bring social problems. (6) Geological and disaster risks: weak Himalayan geology causes tunnelling problems and subsidence (as experienced at some projects), and cost and time overruns; dams and power houses are exposed to floods and glacial lake outburst floods. (7) Cumulative impacts when several projects are built on the same river basin. These are managed through EIA conditions: environmental flow release, fish ladders or hatchery stocking, engineered muck disposal and slope protection, catchment treatment, waste management in camps, compensation and community benefit schemes, and monitoring."),
    ("5. Discuss some benefits of hydropower plants.", 10,
     [("Clean, renewable energy with very low greenhouse gas emissions; helps Bhutan stay carbon negative and offsets fossil power in the region", 3), ("Economic: largest source of national revenue and exports (to India), GDP, funds social services", 3),
      ("Domestic energy security: affordable electricity, rural electrification, replaces fuelwood and fossil fuels, supports industries", 2), ("Other: jobs, infrastructure (roads, bridges, towns), skills; flexible peak supply; reservoirs for flood control/ water storage where applicable", 2)],
     "Hydropower is a clean, renewable source of electricity with very low greenhouse gas emissions; electricity exported to India displaces coal power and, with Bhutan's forests, helps the country remain carbon negative. It is Bhutan's largest source of government revenue and export earnings, contributing a large share of GDP and funding free health care, education and other development. At home it provides reliable, affordable electricity for households and industries, made rural electrification possible and reduces the use of fuelwood, kerosene and LPG. Projects create jobs, skills and local business, and leave roads, bridges, towns, schools and health facilities. Hydropower plants can start quickly to meet peak demand, and dams with storage can help regulate floods and store water. Because hydropower depends on forested catchments, it also gives a strong economic reason to conserve watersheds."),
])
PATTERN = STANDARD
