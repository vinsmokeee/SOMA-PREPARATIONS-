"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2020 - real paper (PDF sent by the founder).
Standard pattern, same as the 2024 Forestry paper (the latest), so it is ADDED to the pattern. Marks already match the
latest layout (30 MCQ, 4 short answers x 5, Case I or II x 50; Case I 15 + 15 + 10 + 10, Case II 20 + 10 + 10 + 10 as
printed). No re-layout needed. Short answers 1-3 printed no part marks (single 5-mark questions); short answer 4
("Define the following terms") shown as 2.5 + 2.5. No figures in this paper.
Repeats of questions already live for Forestry (not loaded again; 2020 to be recorded as an appearance; not padded):
MCQ 2 (roots on a stem still attached to the parent - layering), 3 (gradual exposure of nursery seedlings - hardening off =
2021 MCQ 3), 4 (damping-off), 7 (why tree diameter is measured in the inventory = 2023 MCQ 15), 30 (only evolutionary
mechanism that leads to adaptation). So this paper loads 25 MCQs.
Replaced by new MCQs (marked new): 5 (a True/False item with two options - does not fit the four-option format),
10 (number of community forests - Bhutan figure that changes yearly, not confirmable), 12 (forest type 'not found in
Bhutan' - depends on which national classification is used; 'cool conifer' and 'dry tropical' both doubtful),
16 (main silvicultural system in subtropical broadleaved forests - Bhutan practice not confirmable), 18 (award received
in 2006 - year not confirmable; UNEP Champions of the Earth was 2005), 21 ('most preferred' mid-altitude timber species -
several options partly right), 23 (site of the first forestry school, 1971 - not confirmable), 24 (teak and Cryptomeria
are both exotics planted in Bhutan - two possible answers, as in 2021 MCQ 14), 29 (all three Ramsar sites were
designated on the same date in 2012, so 'the first two' has no single answer).
Fixes: MCQ 20 trailing comma removed. Case I text: 'wetalnds' -> 'wetlands', 'live forms' -> 'life forms', mid-altitude
band '2000-29000 m' printed - shown as '2000-2900 m' (misprint; expert to confirm the band).
Similar but kept (different question): MCQ 8 (biological corridors), MCQ 28 (afforestation), Case I Q2 and Q4 (Ramsar
sites, community benefits), Case II Q4 (forest type for intensive logging - the live 2024 question also asks for
silvicultural treatments along an altitudinal gradient).
Flagged for an expert: Case I mid-altitude band; Case II Q4 model answer (forest types for intensive logging).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2020, batch 1"
GROUP_TAG = "forestry2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
ADDS_TO_PAPER = True  # 2024 is the latest Forestry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Forestry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

MCQ = r"""[
{
"n": 1,
"stem": "The natural or artificial restocking of an area with forest is termed as",
"opts": [
"Afforestation",
"Reforestation",
"Plantation",
"All of the above"
]
},
{
"n": 2,
"stem": "The development of roots on a stem while it is still attached to the parent plant is termed as",
"opts": [
"Layering",
"Root cuttings",
"Grafting",
"None of the above"
]
},
{
"n": 3,
"stem": "The process of treatment given to seedlings still in the nursery, by gradually exposing to the adverse conditions in the field is termed as",
"opts": [
"Fertilization",
"Mulching",
"Hardening off",
"Root pruning"
]
},
{
"n": 4,
"stem": "Any disease that results in rapid decay or death of young succulent seedlings of both coniferous and broad-leaved species due to high humidity, moist soil, high organic matter and shade is termed as",
"opts": [
"Damping-off",
"Die-back",
"Needle blight",
"Leaf Spot"
]
},
{
"n": 5,
"stem": "The shifting cultivation is locally termed “Tseri or Pangshing” is an area left fallowed or allowed to revert back to forest in order to rejuvenate the site.",
"opts": [
"True",
"False",
"",
""
]
},
{
"n": 6,
"stem": "The second National Forest Inventory was carried out from 2012-2015 after Pre-Investment Survey (PIS) conducted from 1974 to 1981. The purpose of the second National Forest Inventory was to",
"opts": [
"calculate the total forest biomass and carbon stocks.",
"understand the regeneration dynamics and species diversity.",
"forest increment status and forest health.",
"All of the above."
]
},
{
"n": 7,
"stem": "It is important to measure the diameter of tree during the forest inventory mainly to",
"opts": [
"understand the population structure of the forest community.",
"study regeneration dynamics of the forest.",
"calculate the species diversity of a forest community.",
"All of the above."
]
},
{
"n": 8,
"stem": "Biological corridors (BCs) in Bhutan were established in 1999 and bestowed as a gift to the earth from Bhutan. BCs serves as",
"opts": [
"reliable passage for wide ranging wildlife species.",
"allow species to adapt to climate change.",
"promote gene flow for all species.",
"All of the above."
]
},
{
"n": 9,
"stem": "What do pollen grains contain?",
"opts": [
"Male gametophyte",
"Female gametophyte",
"Male sporophyte",
"Sperm"
]
},
{
"n": 10,
"stem": "The first Community Forest in Bhutan was established at Dozam, Trashigang in 1997 managed by the Community Forest Management Group (CFMG) for its Management. Today after more than two decades of its first establishment, the total number of Community Forest in Bhutan reached to",
"opts": [
"809 CFs",
"530 CFs",
"822 CFs",
"745 CFs"
]
},
{
"n": 11,
"stem": "A land-use technology that combines trees with arable crops and/or livestock on a single management unit with the overall goal of higher sustainable productivity is termed as Agroforestry. This technology is one of the alternatives to which of the following traditional practice?",
"opts": [
"Shifting cultivation (Tseri)",
"Slash-and-burn agriculture",
"Swidden Agriculture",
"All of the above"
]
},
{
"n": 12,
"stem": "The contrasting climatic conditions brought about by high altitudinal range from the Southern foothills to the Northern High Mountains contributed to Bhutan’s diverse forest ecosystems. Which one of the following forest types is not found in Bhutan?",
"opts": [
"Dry Tropical Forest",
"Warm broad-leaved forest",
"Cool broad-leaved forest",
"Cool conifer forest"
]
},
{
"n": 13,
"stem": "The global trend of increasing temperature is a serious concern for Bhutan considering the rapid retreat of glaciers in the Himalayas. In the long run, this phenomenon will result in the reduction of river flow. One of the mitigation measures to sustain river flows in Bhutan is by",
"opts": [
"planting in the natural barren areas.",
"building of reservoirs.",
"identifying and managing the critical forest watersheds.",
"cutting trees to reduce transpiration."
]
},
{
"n": 14,
"stem": "‘The art and science of controlling the establishment, growth, composition, health and quality of forests and woodlands to meet the targeted diverse needs and values of landowners and society on a sustainable basis as defined by IUFRO, 2000 is",
"opts": [
"Agroforestry",
"Floriculture",
"Sericulture",
"Silviculture"
]
},
{
"n": 15,
"stem": "An aggregation of trees or other growth occupying a specific area and sufficiently uniform in species composition, size, age, arrangement, and condition as to be distinguished from the forest or other growth on adjoining areas is",
"opts": [
"Stand",
"Forest",
"Ecosystem",
"Community"
]
},
{
"n": 16,
"stem": "The Silvicultural practice applied in the sub-tropical and broad-leaved forest of Bhutan is mainly",
"opts": [
"Single tree selection",
"Group selection",
"Strip clearcut felling system",
"Patch felling with natural or artificial regeneration"
]
},
{
"n": 17,
"stem": "Mixed conifer forest of Bhutan is defined by the species compositions of",
"opts": [
"Abies densa, Larix griffithii, Juniper recurva.",
"Picea spinulosa, Juniper recurva, Pinus roxburghii, Abiesdensa.",
"Tsuga dumosa, Juniper recurva, Larix griffithii, Taxus baccata.",
"Tsuga dumosa, Picea spinulosa, Larix griffithii."
]
},
{
"n": 18,
"stem": "His Majesty The Fourth Druk Gyalpo Jigme Singye Wangchuck received several conservation awards. The Award, His Majesty The Fourth Druk Gyalpo received in the year 2006 was",
"opts": [
"UNEP Champions of the Earth",
"John Paul Getty Conservation Leadership Award",
"Kyoto Hall of Fame",
"All of the above"
]
},
{
"n": 19,
"stem": "If most individuals in a population are young, the population is likely to grow rapidly in the future because",
"opts": [
"many individuals will begin to reproduce soon.",
"population has a skewed age distribution.",
"immigration and emigration can be ignored.",
"death rates will be low."
]
},
{
"n": 20,
"stem": "Which one of the following donor agencies can only fund the conservation and livelihood activities related to the protected areas of Bhutan?",
"opts": [
"Royal Society for Protection of Nature",
"Bhutan Foundation",
"Bhutan Trust Fund for Environmental Conservation,",
"Bhutan For Life"
]
},
{
"n": 21,
"stem": "The most preferred and available timber species in the mid-altitudes of Bhutan are",
"opts": [
"Tsuga dumosa, Pinus wallichiana, Picea spinulosa.",
"Abies densa, Larxi griffthhii, Pinus bhutanica.",
"Pinus wallichiana, Pinus roxburghii, Pinus bhutanica.",
"All of the above."
]
},
{
"n": 22,
"stem": "Which of the following disturbances is frequently responsible for preventing trees from establishing in grasslands?",
"opts": [
"Volcanoes",
"Windstorms",
"Fire",
"Glaciation"
]
},
{
"n": 23,
"stem": "The first Forestry School in Bhutan was established in 1971 at",
"opts": [
"Taba, Thimphu",
"Yusipang, Thimphu",
"Lamai Gonpa, Bumthang",
"Kalikhola, Southern Bhutan"
]
},
{
"n": 24,
"stem": "Introduction of exotic tree species in Bhutan is strictly monitored. Which one of the following trees is introduced and now naturalized in Bhutan?",
"opts": [
"Pinus excelsa",
"Tectona grandis",
"Cryptomeria japonica",
"Shorea robusta"
]
},
{
"n": 25,
"stem": "The Department of Forest was the first Department established in Bhutan in the year 1952. The Department of Forest was also the first Department to enact the Forest Act of Bhutan in the year",
"opts": [
"1957",
"1963",
"1966",
"1969"
]
},
{
"n": 26,
"stem": "Which of the following is NOT one of the four components of ecosystems?",
"opts": [
"Primary producers",
"The abiotic environment",
"Decomposers",
"Secondary carnivores"
]
},
{
"n": 27,
"stem": "Department of Forest and Park Services implemented REDD+ readiness project. What do you understand by REDD +?",
"opts": [
"Reducing emissions from deforestation and forest degradation.",
"Reducing environmental impact from deforestation and forest degradation.",
"Reduction of emission from forest degradation and deforestation for clean environment.",
"All of the above."
]
},
{
"n": 28,
"stem": "Green Bhutan Corporation Limited (GBCL) is the first state-owned enterprise (SoE) established with the vision in developing clean and green landscape with climate smart interventions contributing to healthier environment and socio-economic development. One of their mandates is to undertake afforestation. What do you understand by afforestation?",
"opts": [
"Plantation in the natural barren/open area",
"Plantation in the logged area",
"Enrichment plantation",
"Urban plantation"
]
},
{
"n": 29,
"stem": "The Convention on Wetlands, known as the Ramsar Convention, is an intergovernmental environmental treaty established in 1971 by UNESCO, which came into force in 1975. Bhutan Declared three (3) RAMSAR sites. The first two Ramsar site in Bhutan are",
"opts": [
"Bumdeling in Trashiyangtsi and Khotokha in Wangdue",
"Gangtey-Phobji and Khotokha",
"Gantey-Phobji and Bumdeling",
"None of the above"
]
},
{
"n": 30,
"stem": "What is the only evolutionary mechanism that leads to adaptation?",
"opts": [
"Selection",
"Genetic drift",
"Migration",
"Mutation"
]
}
]"""

FIX = {20: {"opts": ["Royal Society for Protection of Nature", "Bhutan Foundation", "Bhutan Trust Fund for Environmental Conservation", "Bhutan For Life"]}}
KEY = {
    1: ("b", "Reforestation is the natural or artificial restocking of an area with forest (afforestation is on land not recently forested)."),
    6: ("d", "The NFI assessed biomass and carbon stocks, regeneration and species diversity, and increment and forest health."),
    8: ("d", "Corridors give wide-ranging wildlife safe passage, maintain gene flow and let species shift their ranges as the climate changes."),
    9: ("a", "A pollen grain is the male gametophyte of seed plants."),
    11: ("d", "Tseri, slash-and-burn and swidden are names for the same shifting cultivation; agroforestry is an alternative to it."),
    13: ("c", "Protecting and managing critical forest watersheds keeps infiltration and dry-season base flow."),
    14: ("d", "This is the IUFRO definition of silviculture."),
    15: ("a", "A stand is a uniform unit of forest distinguishable from adjoining areas - the basic unit of forest management."),
    17: ("d", "Mixed conifer forest is dominated by hemlock (Tsuga dumosa), spruce (Picea spinulosa) and larch (Larix griffithii)."),
    19: ("a", "A young population has many individuals about to reach reproductive age, so births will rise."),
    20: ("d", "Bhutan For Life is a permanence fund for the protected area network (parks and corridors) only."),
    22: ("c", "Frequent fires kill tree seedlings and keep grasslands open."),
    25: ("d", "The Bhutan Forest Act was enacted in 1969."),
    26: ("d", "The four components are the abiotic environment, producers, consumers and decomposers; secondary carnivores are only one kind of consumer."),
    27: ("a", "REDD+: reducing emissions from deforestation and forest degradation, plus conservation, sustainable management and enhancement of carbon stocks."),
    28: ("a", "Afforestation is planting trees on land that has not recently been forest, such as barren or open land."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In Bhutan, shifting cultivation is traditionally called",
            ["Kamzhing", "Tseri", "Chhuzhing", "Sokshing"], "b",
            "Tseri (pangshing in the east) is shifting cultivation; kamzhing is dryland, chhuzhing is wetland (paddy) and sokshing is a leaf-litter woodlot."),
    new_mcq(2, T, "In community forestry in Bhutan, the forest is managed under an approved management plan by",
            ["a Forest Management Unit of a commercial company", "the Dzongkhag administration alone", "a Community Forest Management Group (CFMG) of local households", "the protected area park staff only"], "c",
            "A community forest is handed over to a group of local households (the CFMG) that manages it under an approved plan."),
    new_mcq(3, T, "Going up from the southern foothills to the northern mountains of Bhutan, the general order of vegetation zones is",
            ["conifer forest, broadleaved forest, subtropical forest, alpine scrub",
             "alpine scrub, conifer forest, subtropical forest, broadleaved forest",
             "broadleaved forest, alpine scrub, subtropical forest, conifer forest",
             "subtropical forest, broadleaved forest, conifer forest, alpine scrub and meadows"], "d",
            "Vegetation changes with altitude from subtropical forest through warm and cool broadleaved forest to conifer forest and then alpine vegetation."),
    new_mcq(4, T, "A silvicultural system in which mature trees are removed singly or in small groups throughout the stand, keeping the forest uneven-aged, is the",
            ["Clear-felling system", "Selection system", "Shelterwood system", "Coppice system"], "b",
            "The selection system removes single trees or small groups, maintaining a continuous, uneven-aged forest cover."),
    new_mcq(5, T, "'Champions of the Earth', the United Nations' highest environmental honour, is awarded by",
            ["UNDP", "FAO", "UNESCO", "UNEP"], "d",
            "The UN Environment Programme (UNEP) gives the annual Champions of the Earth award."),
    new_mcq(6, T, "Blue pine, a major timber conifer of the dry temperate valleys of Bhutan, is botanically known as",
            ["Pinus wallichiana", "Pinus roxburghii", "Abies densa", "Tsuga dumosa"], "a",
            "Blue pine is Pinus wallichiana; Pinus roxburghii is chir pine, Abies densa fir and Tsuga dumosa hemlock."),
    new_mcq(7, T, "Raising a new crop of trees from the shoots that sprout from the stumps of felled broadleaved trees, cut near ground level, is called",
            ["Layering", "Grafting", "Coppicing", "Budding"], "c",
            "Coppicing uses the ability of many broadleaved species to resprout from the stump after felling."),
    new_mcq(8, T, "An invasive alien species is best described as a species that",
            ["has been introduced outside its natural range and spreads, harming native biodiversity, the economy or health",
             "is native to Bhutan but has a very small population",
             "migrates every year between two countries",
             "is protected under Schedule I of the forest law"], "a",
            "Invasive alien species are introduced species that establish and spread, damaging ecosystems, livelihoods or health."),
    new_mcq(9, T, "Under the Ramsar Convention, wetlands include areas of marine water whose depth at low tide does not exceed",
            ["2 metres", "6 metres", "10 metres", "20 metres"], "b",
            "Ramsar Article 1.1: wetlands include areas of marine water the depth of which at low tide does not exceed six metres."),
    saq(1, T, "The forest cover of Bhutan stands at about 72% of the total land area. What do you understand by forest and forest cover? (5 marks)",
        [("Forest: land with a tree community of a minimum area, height and canopy density - e.g. FAO: more than 0.5 ha, trees taller than 5 m, canopy cover more than 10% (or able to reach these), not mainly under agricultural or urban use", 2.5),
         ("Forest cover: the extent (area) of land under forest, usually expressed as a percentage of the total land area; measured by remote sensing/ land-cover mapping and forest inventory; Constitution requires at least 60%", 2.5)],
        "Forest is land covered by a community dominated by trees, defined by minimum thresholds of area, tree height and canopy density. The internationally used FAO definition is land spanning more than 0.5 ha with trees higher than 5 m and a canopy cover of more than 10%, or trees able to reach these thresholds in situ, and not predominantly under agricultural or urban land use; it includes natural forests and plantations and temporarily unstocked areas that will regenerate. Forest cover is the extent of land that is under forest, usually expressed as a percentage of a country's total geographical area. It is estimated from satellite imagery and land-cover mapping, checked with ground plots of the National Forest Inventory. Bhutan's forest cover of about 72% means roughly seven-tenths of the land is under forest, well above the constitutional requirement of maintaining at least 60% of the land under forest cover for all time."),
    saq(2, T, "Bhutan has abundant fresh water resources with per capita availability of about 94,000 cubic meters per annum. Yet, many agricultural fields remain uncultivated due to lack of water for irrigation. What technical interventions are required to mitigate these issues? (5 marks)",
        [("Water harvesting and storage: rainwater/ runoff harvesting, ponds and tanks, small reservoirs to store monsoon water for the dry season", 1.5),
         ("Bring water to fields: lift irrigation (electric/ solar pumps) from rivers in deep valleys, renovation and lining of canals, HDPE pipes to cut losses, siphons/ gravity pipes", 1.5),
         ("Efficient use: drip and sprinkler irrigation, scheduling, mulching and drought-tolerant crops", 1),
         ("Protect sources: spring-shed and watershed management, forest protection around sources, groundwater recharge; water user associations for maintenance", 1)],
        "Bhutan's water is plentiful but flows in deep valleys far below the fields and mostly in the monsoon, so the problem is access, storage and distribution rather than quantity. Technical interventions: (1) water harvesting and storage - roof and runoff harvesting, farm ponds, tanks and small reservoirs to store monsoon water for the dry winter and spring; (2) bringing water to the fields - lift irrigation with electric or solar pumps from rivers and streams, renovating and lining old earthen canals, and replacing open channels with HDPE pipes across landslide-prone slopes to reduce losses; (3) efficient water use - drip and sprinkler systems, proper irrigation scheduling, mulching, and drought-tolerant crops and varieties; (4) protecting and reviving sources - spring-shed and watershed management, protecting forests around sources, recharge pits and check dams; and (5) strong water user associations to operate and maintain the schemes."),
    saq(3, T, "What are the major forest pest and diseases in Bhutan? (5 marks)",
        [("Insect pests: bark beetles (e.g. Ips schmutzenhoferi) in spruce/ mixed conifer and pine forests; defoliators, stem/ shoot borers and termites; white grubs and cutworms in nurseries", 2),
         ("Diseases: damping-off in nurseries; root and butt rots (e.g. Armillaria, Heterobasidion); needle blights, leaf spots and cankers; die-back", 2),
         ("Parasitic plants: dwarf mistletoe (Arceuthobium minutissimum) and other mistletoes (e.g. Taxillus) on blue pine; weakened trees then attacked by bark beetles", 1)],
        "Insect pests: the most destructive are bark beetles, especially Ips schmutzenhoferi in spruce and mixed conifer forests, which breed in stressed, wind-thrown or fire-damaged trees and then kill large patches of healthy trees; bark beetles also attack pines. Other insect pests are defoliating caterpillars, stem and shoot borers, termites, and white grubs and cutworms that damage nursery seedlings. Diseases: damping-off kills young seedlings in nurseries; root and butt rots caused by fungi such as Armillaria and Heterobasidion weaken and kill conifers; needle blights, leaf spots, rusts and stem cankers reduce growth; and die-back affects plantations. Parasitic plants: dwarf mistletoe (Arceuthobium minutissimum) and other mistletoes such as Taxillus heavily infest blue pine, reducing growth and timber quality and making trees prone to secondary attack by bark beetles."),
    saq(4, T, """Define the following terms:
a) Flagship species (2.5 marks)
b) Keystone species (2.5 marks)""",
        [("a) Flagship species: a popular, charismatic species chosen to represent a conservation cause and raise awareness and funds, so its habitat and other species are also protected; e.g. tiger, snow leopard, black-necked crane", 2.5),
         ("b) Keystone species: a species whose effect on its ecosystem is much larger than its abundance suggests; its removal causes major changes in community structure; e.g. top predators such as tiger, fig trees, beavers, pollinators", 2.5)],
        """a) A flagship species is a popular, charismatic species chosen to represent a conservation cause or a habitat, used to attract public attention, support and funds. Protecting it and its habitat also protects many other, less visible species. Examples in Bhutan are the tiger, snow leopard, takin and black-necked crane.
b) A keystone species is a species that has a disproportionately large effect on its ecosystem relative to its abundance, so that its removal causes major changes in community structure and can lead to the loss of many other species. Examples are top predators such as the tiger, which regulate herbivore numbers and so protect vegetation, and fig trees that provide food to many animals when other fruit is scarce."""),
]
C1 = """CASE I: Importance of managing the wetland of International and National importance.
Wetlands are the ecotone/transitional landscapes between terrestrial and aquatic ecosystems. They exhibit both the characteristics of terrestrial as well as aquatic ecosystem. Wetlands in Bhutan can be classified into three types; (1) High altitude wetland above 3000 m a.s.l. which serves as main water source for clean perennial water, (2) Mid-altitude wetlands between 2000-2900 m a.s.l. which serves as an important winter habitat and roosting sites for various winter bird species and as a reservoirs for the downstream communities and (3) low altitude wetlands below 1000 m a.s.l. serves as an important water sources for variety of life forms and downstream communities.
These wetlands play an important role as a habitat for several species including critically endangered White-bellied Heron and a globally listed vulnerable Black Necked Cranes. Black Necked Cranes are culturally significant and forms the integral part of the landscape's biophysical ecosystems.
Besides wetlands provide various environmental functions and services to other life forms and are considered the most productive ecosystem on the planet. However, these wetlands are under severe threats."""
C2 = """CASE II: Forest Resources Potential of Bhutan
The Forest Resources Potential Assessment was carried out by the Forest Resources Management Divisions of the Department of Forest and Park Services in 2013 to understand the potential production capacity of forest. The assessment was carried using spatial multi-criteria analysis at two different levels taking terrain into consideration (i.e. slope ≤ 45° and ≤ 35°). This is because the potential production forest areas ≤ 35° can be easily brought under sustainable forest management while potential production forest areas ≤ 45° can be also brought under sustainable forest management but with certain management prescriptions. According to the analysis, 27.92% of the country's geographical area is potential for sustainable forest management having slope ≤ 45°. When considering slope ≤ 35°, only 23.25% of the country's geographical area is potential for sustainable forest management. Further, the economic analysis shows that 11.27% of the total geographical area which is equivalent to 16% of the total forest has potential for sustainable forest management. Out of the total, only around 5.8% of the total geographical area can be sustainably managed for commercial purpose. The remaining 5.4% of the total geographical area can be sustainably managed for rural supply and may be subjected to commercial management with improved technology."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What are the potential threats to the wetlands of Bhutan? How can we mitigate such threats?", 15,
     [("Threats: drainage and conversion for farmland, roads, settlements and other infrastructure; overgrazing and trampling; pollution (waste, agrochemicals, sewage)", 4),
      ("Threats (contd.): invasive species and succession (encroachment by shrubs/ trees, e.g. dwarf bamboo, pine); climate change - drying, erratic rain, glacier/ snow loss; fire; unregulated tourism and disturbance of birds; changes in catchment land use, siltation, sand/ stone extraction", 4),
      ("Mitigation: legal protection/ zoning (protected area or Ramsar status), wetland management plans, land-use planning and EIA for development", 3),
      ("Mitigation (contd.): catchment protection and restoration, regulated grazing and tourism, waste and pollution control, control of invasive species, community-based management and incentives (PES, ecotourism), awareness, research and monitoring", 4)],
     "Threats: (1) drainage and conversion of wetlands into farmland (especially potato fields in Phobjikha and paddy), and expansion of roads, settlements, power lines and other infrastructure; (2) overgrazing and trampling by livestock; (3) pollution from solid waste, sewage, fertilisers and pesticides; (4) natural succession and encroachment by invasive and woody species such as dwarf bamboo and pine, which dry the marsh; (5) climate change - erratic rainfall, longer dry spells, loss of snow and glacier melt - drying the wetlands; (6) fire; (7) unregulated tourism and disturbance of roosting birds such as black-necked cranes; and (8) degradation of the surrounding catchment - deforestation, siltation and extraction of sand and stone. Mitigation: give important wetlands legal protection and zoning (protected area, Ramsar site), with management plans; use land-use planning and EIA so that development avoids wetlands; protect and restore the catchment forests and hydrology (block drainage ditches where needed); regulate grazing, tourism and fire; control waste and agrochemical pollution; remove invasive species; involve local communities through community-based management, ecotourism benefits and payments for ecosystem services; and carry out awareness, research and regular monitoring of water, birds and vegetation."),
    ("2. Why some of the wetland in Bhutan are declared as wetland of international Importance? How is it different from the wetland of National Importance?", 15,
     [("Why international (Ramsar) status: meets Ramsar criteria - rare/ unique wetland type, supports globally threatened species (black-necked crane, white-bellied heron), important for waterbirds and migratory species; global recognition and commitment to 'wise use'", 5),
      ("Benefits: international recognition, access to technical and financial support, ecotourism, stronger protection and management planning, monitoring and reporting", 4),
      ("Difference: international - designated under the Ramsar Convention against global criteria, listed internationally, obligations to the Convention (management, reporting changes); national - identified/ protected under national laws, policies and criteria for national value, no international obligations or listing", 6)],
     "Some wetlands are declared wetlands of international importance (Ramsar sites) because they meet the criteria of the Ramsar Convention: they are representative, rare or unique wetland types, or they support globally threatened species and important populations of waterbirds and migratory species - for example winter roosting and feeding grounds of the vulnerable black-necked crane in Phobjikha and Bumdeling, and habitats of other rare birds. Designation gives global recognition of their value, shows Bhutan's commitment to the Convention's principle of 'wise use', and brings access to international technical and financial support, stronger management planning and monitoring, and opportunities for ecotourism. Difference: a wetland of international importance is designated under the Ramsar Convention using international criteria and placed on the Ramsar List; the country then has obligations to the Convention - to manage the site for wise use, maintain its ecological character and report changes. A wetland of national importance is identified and protected under the country's own laws, policies and criteria because of its value to the nation (water supply, local biodiversity, livelihoods, culture); it is not on the international list and carries no obligations to the Convention, so its protection depends only on national decisions."),
    ("3. How are these wetlands recharged naturally? Can the surrounding land use practices influence the wetland management?", 10,
     [("Natural recharge: precipitation (rain and snow), snow and glacier melt, surface runoff from the catchment, streams and rivers (flooding), springs and groundwater seepage", 4),
      ("Yes - land use influences: forest cover in the catchment regulates infiltration and steady flow; deforestation, roads, farming and grazing increase runoff, erosion and siltation, lower water tables or drain wetlands; agrochemicals and waste pollute; drainage ditches dry wetlands", 4),
      ("Hence integrated catchment/ landscape management with communities is needed", 2)],
     "Wetlands are recharged naturally by precipitation (rain and snow) falling directly on them; by melting snow and, at high altitude, glacier melt; by surface runoff from the surrounding catchment; by streams and rivers flowing into them or flooding over them; and by springs and groundwater seepage from the surrounding slopes. Yes, surrounding land use strongly influences wetland management. Forested catchments let rain soak in and release water slowly, keeping wetlands wet through the dry season; deforestation, road construction, cultivation and overgrazing increase fast runoff, erosion and siltation and reduce groundwater recharge, so wetlands fill with sediment or dry out. Drainage channels dug for farmland lower the water table; fertilisers, pesticides, sewage and waste pollute the water; and settlements and infrastructure fragment the habitat. Wetlands must therefore be managed together with their whole catchment, through land-use planning, forest protection, controlled grazing and farming practices and the involvement of local communities."),
    ("4. Name three wetland of International Importance (Ramsar sites). Can local communities benefit by declaring the wetland as a wetland of international importance and how?", 10,
     [("Three Ramsar sites: Bumdeling (Trashiyangtse), Gangtey-Phobji (Wangdue Phodrang), Khotokha (Wangdue Phodrang)", 3),
      ("Yes - benefits: ecotourism and homestays (crane festival), income and jobs; secure water for drinking and irrigation; sustainable use (grazing, NWFPs) under wise use; international/ donor support for community projects; PES; cultural and spiritual values protected; awareness and recognition", 7)],
     "Bhutan's three Ramsar sites are Bumdeling in Trashiyangtse, Gangtey-Phobji in Wangdue Phodrang and Khotokha in Wangdue Phodrang. Yes, local communities can benefit. The Ramsar principle is 'wise use', not strict exclusion, so people can continue sustainable grazing and collection of resources under management plans. International recognition attracts tourists to see the black-necked cranes - for example through the annual crane festival in Phobjikha - creating income from homestays, guiding, handicrafts and local products. The protected wetland secures clean water for drinking, irrigation and downstream users and reduces floods. Designation can bring technical and financial support from international partners and NGOs for community projects such as alternative livelihoods, improved farming and infrastructure, and opens opportunities for payment for ecosystem services. It also strengthens cultural and spiritual values linked to the cranes and the landscape and raises the community's pride and awareness."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Considering the above information, what are the potential threats if Bhutan goes for large scale logging to offset economic loss brought about by CoVID-19 pandemic?", 20,
     [("Limited production area: only about 5.8% of the country is suitable for commercial management; large-scale logging would exceed sustainable yield, push logging onto steep slopes (>35-45°), protected and fragile areas, and deplete the resource for the future (and rural supply)", 5),
      ("Environmental: soil erosion, landslides and siltation on steep slopes; degradation of watersheds - drying springs, reduced dry-season flow and harm to hydropower and irrigation; floods", 5),
      ("Ecological and climate: loss of biodiversity and wildlife habitat, fragmentation, more human-wildlife conflict; loss of carbon sink - threat to carbon-neutral commitment; risk to the constitutional 60% forest cover; poor regeneration, pests and fire in logged areas", 5),
      ("Socio-economic: loss of NWFPs, fuelwood and timber for rural people; reduced tourism and Bhutan's green image; timber market glut and low prices; short-term gain, long-term cost; conflict with GNH", 5)],
     "The assessment shows that only about 11% of the country (16% of the forest) is economically potential for sustainable forest management and only about 5.8% can be managed commercially. Large-scale logging to offset COVID-19 losses would therefore quickly exceed the sustainable annual allowable cut, deplete the commercial growing stock, and force harvesting on to steep slopes beyond 35-45°, inaccessible areas, protected areas and fragile sites, as well as into the 5.4% reserved for rural supply. The threats are: (1) soil and slope - on steep, young mountain slopes clearing causes soil erosion, landslides and debris flows, and roads and skid trails make it worse; (2) water - degradation of watersheds reduces infiltration, dries springs and reduces dry-season river flow, while siltation harms hydropower plants, irrigation and drinking water and increases floods; (3) biodiversity - loss and fragmentation of habitat, disturbance of wildlife, more human-wildlife conflict and loss of rare species; (4) climate - loss of the forest carbon sink, threatening Bhutan's carbon-neutral commitment, and the constitutional requirement of 60% forest cover could be put at risk; (5) forest health - poor regeneration, invasion of weeds, bark beetle and fire in logged areas; (6) social - rural communities lose access to timber, fuelwood, fodder and non-wood forest products, and conflicts arise; (7) economic - a sudden glut lowers timber prices, nature-based tourism and Bhutan's green image suffer, and the long-term costs of degradation and disasters exceed the short-term revenue. It would also go against the principles of sustainable forest management and GNH."),
    ("2. Given the limited available forest area for timber extraction, how can the concern agencies meet the local demand and for export?", 10,
     [("Sustainable management of the potential production areas: FMUs and working schemes with allowable cut, improved harvesting technology (cable cranes) for slopes up to 45°, reduced waste, salvage of dead/ fallen trees", 3),
      ("Increase supply: plantations and enrichment of degraded land, fast-growing species, private and community forests, agroforestry/ trees outside forests", 3),
      ("Use wood efficiently: modern sawmilling and processing, wood seasoning and treatment, engineered wood, value addition for export, substitutes (steel, concrete, bamboo); prioritise local demand, export only surplus value-added products; imports if needed", 4)],
     "The agencies can: (1) bring the potential production areas under sustainable management through Forest Management Units and working schemes, with an annual allowable cut based on growth, and use improved, low-impact harvesting technology such as cable cranes so that slopes up to 45° can be worked with proper prescriptions; (2) salvage dead, fallen, beetle-killed and fire-damaged trees; (3) increase supply by planting degraded and barren land with suitable fast-growing species, promoting private forests, community forests and agroforestry, and tending existing plantations by thinning; (4) use wood efficiently - modern sawmills, seasoning and preservative treatment, use of small-diameter logs and residues in engineered wood products, and reducing waste in construction; (5) promote substitutes such as bamboo, steel and concrete for some uses; (6) give priority to local and rural demand and export only value-added products made from surplus timber, earning more from less wood; and (7) import timber where necessary rather than overharvesting."),
    ("3. Can Bhutan benefit by having large area under forest cover? What are the likely impacts on the local communities?", 10,
     [("Yes - national benefits: watershed protection for hydropower, irrigation and drinking water; biodiversity and ecotourism; carbon sink and carbon-negative status (climate finance, carbon credits); disaster risk reduction (landslides, floods); GNH and international recognition", 4),
      ("Positive community impacts: timber, fuelwood, fodder, NWFPs (e.g. cordyceps, mushrooms, medicinal plants), community forest income, ecotourism jobs, PES, clean water", 3),
      ("Negative community impacts: human-wildlife conflict (crop and livestock loss), restrictions on land for farming and development, limited timber access/ permits, fallow land reverting to forest", 3)],
     "Yes. Large forest cover protects the watersheds that feed Bhutan's hydropower - its main source of revenue - and provides drinking and irrigation water; it conserves rich biodiversity, supporting high-value nature-based tourism; it makes Bhutan carbon negative, which brings international recognition and possible climate finance and carbon credits; and it reduces landslides, floods and soil erosion. Impacts on local communities: positive - they obtain timber, fuelwood, fodder, leaf litter and non-wood forest products such as mushrooms, medicinal plants and cordyceps; community forests provide income; ecotourism and payments for ecosystem services create jobs; and they enjoy clean water and a healthy environment. Negative - expanding forests and wildlife bring human-wildlife conflict, with crops and livestock lost to wild pigs, deer, elephants and predators, causing some fields to be left fallow; land for farming, settlements and development is limited by forest regulations; and getting timber and other permits can be slow and costly. Policies such as crop protection, compensation and community-based management are needed so that people share the benefits."),
    ("4. Which type of forest is potential for intensive logging in the country and why?", 10,
     [("Forest types: conifer forests - mixed conifer (spruce, hemlock, larch with fir) and blue pine forests, plus chir pine; (selected broadleaved forests for local supply)", 4),
      ("Why: high growing stock and timber volume per ha; valuable, demanded softwood; good natural regeneration of conifers after group/ shelterwood felling; located in the commercial production areas (gentle slopes ≤ 35°, accessible, outside protected areas and critical watersheds)", 4),
      ("Conditions: within FMUs, sustainable yield and silvicultural prescriptions, protection of soils and water", 2)],
     "Conifer forests - especially mixed conifer forests (spruce, hemlock and larch, often with fir) and blue pine forests in the temperate zone, and chir pine forests in the dry valleys - have the most potential for intensive (commercial) logging. Reasons: they have a high growing stock and timber volume per hectare; their softwood timber is in high demand for construction and fetches good prices; conifers regenerate well naturally after appropriate silvicultural systems such as group selection, shelterwood or small clear-fells with regeneration; and much of the potential commercial production area identified by the assessment lies in these forests on gentler, accessible slopes (≤ 35°) outside protected areas and critical watersheds. Even here, logging must be done within Forest Management Units under sustainable yield and silvicultural prescriptions, with protection of soil, water and biodiversity; the broadleaved forests are mainly used to meet rural and local supply."),
])
for x in Q:
    if x.get("key") == "C1Q1":
        x["issues"] = ["Expert check: the printed mid-altitude band '2000-29000 m' is shown as '2000-2900 m' (misprint)."]
    if x.get("key") == "C2Q4":
        x["issues"] = ["Expert check: forest types named for intensive logging."]
PATTERN = STANDARD
