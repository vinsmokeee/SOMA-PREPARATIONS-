"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science, BCSE 2020 - real paper (PDF sent by the founder;
exam held 27 February 2021).
Standard pattern, same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern. Marks already match
the latest layout (30 MCQs, 4 short answers x 5, Case I or II x 50; Case I 5 + 20 + 10 + 5 + 10, Case II 5 + 5 + 20 + 10 + 10,
as printed). No re-layout needed. Short answers printed no part marks (single 5-mark questions).
Repeats (same question already live for Environmental Science, recorded as 2020 appearances, NOT loaded and not padded):
MCQ 15 (water pollution identified by testing pH/ BOD), MCQ 19 (Basel Convention is related to). So Part I has 28 MCQs here.
Replaced by new MCQs (marked new): 2 (pygmy hog was down-listed from Critically Endangered to Endangered by IUCN - key out of
date), 3 (Bhutan is a Party to neither the CMS nor UNCLOS (signed, not ratified) as far as known - two possible answers;
Bhutan treaty status not confirmable), 7 (BTFEC founding year - 1991 pilot vs 1996 Royal Charter; not confirmable),
8 (biomagnification vs bioaccumulation - both defensible), 10 (most impactful carbon-footprint action - opinion/ study-
dependent; plant-based diet and electric car both defensible), 18 (Bhutan had a National Forest Policy in 1974 and another in
2011 - two right options), 21 (leachate removal - gravity drains to a sump that is pumped; 'pumping' and 'both' both
defensible), 22 (purpose of the Water Act 2011 - all options paraphrase parts of the Act; exact purpose clause not
confirmable), 24 (why winds blow - 'temperature differences' and 'high to low density' both defensible), 28 (vertebrate group
with most endangered species - depends on the Red List year; not confirmable).
Fixes: MCQ 23 'CO2' -> 'CO₂'.
Flagged for an expert: Case I Q5 (zones of Bhutan's national parks - core, buffer and multiple-use zones are given; some park
management plans name further zones).
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2020, batch 1"
GROUP_TAG = "envsci2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Environmental Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"

MCQ = r"""[
{
"n": 1,
"stem": "What is the name of the action plan for sustainable development in the twenty first century framed in the Rio Declaration on Environment and Development (1992)?",
"opts": [
"Action 21",
"Agenda 21",
"Rio 21",
"Declaration 21"
]
},
{
"n": 2,
"stem": "Under the list of globally threatened mammal species found in Bhutan, which of the following is listed as critically threatened?",
"opts": [
"Red Panda (Ailurus fulgens)",
"Snow leopard (Uncia uncia)",
"Pygmy hog (Sus salvanius)",
"Takin (Budorcas taxicolor)"
]
},
{
"n": 3,
"stem": "Bhutan is not a Party to which of the following International Treaty/Agreement?",
"opts": [
"Convention on the Conservation of Migratory Species of Wild Animals.",
"Montreal Protocol on Substances that Deplete Ozone Layer.",
"United Nations Convention to Combat Desertification.",
"United Nations Convention on the Law of Seas."
]
},
{
"n": 4,
"stem": "Under the list of globally threatened bird species found in Bhutan, which of the following is critically threatened?",
"opts": [
"Rufous-necked Hornbill (Aceros nipalensis)",
"Black-necked Crane (Grus nigricollis)",
"Eastern Imperial Eagle (Aquila heliaca)",
"Red-headed Vulture (Sarcogyps calvus)"
]
},
{
"n": 5,
"stem": "Bhutan has 51.44% of total Protected Area systems. Which one of the following has the biggest total area?",
"opts": [
"Royal Manas National Park",
"Jigme Dorji National Park",
"Wangchuck Centennial National Park",
"Jigme Singye Wangchuck National Park"
]
},
{
"n": 6,
"stem": "In Bhutan, the Environmental Impact Assessment was formally institutionalized in",
"opts": [
"1990",
"1992",
"1998",
"2000"
]
},
{
"n": 7,
"stem": "Bhutan Trust Fund for Environmental Conservation was established in",
"opts": [
"1992",
"1994",
"1996",
"1998"
]
},
{
"n": 8,
"stem": "The phenomenon of accumulation of non-biodegradable pesticides in human beings is",
"opts": [
"Biomagnification",
"Bioaccumulation",
"Biodegradation",
"Bioremediation"
]
},
{
"n": 9,
"stem": "Red data book contains data of",
"opts": [
"all plant species.",
"all animal species.",
"economically important species.",
"threatened species."
]
},
{
"n": 10,
"stem": "Of the following, the most impactful action you can take to reduce your carbon footprint is to",
"opts": [
"turn off your lights more often.",
"drive an electric car.",
"eat a plant-based diet.",
"hang your clothes to dry."
]
},
{
"n": 11,
"stem": "During rainy season, wooden doors are difficult to open and close because of",
"opts": [
"Imbibition",
"Plasmolysis",
"Diffusion",
"Osmosis"
]
},
{
"n": 12,
"stem": "Sex of a newborn baby is determined by the chromosome inherited from the",
"opts": [
"Father",
"Mother",
"Father’s father",
"Both (a) and (b)"
]
},
{
"n": 13,
"stem": "The hardest part of the human body is",
"opts": [
"Tooth enamel",
"Femur",
"Temporal bone of skull",
"Knee bone"
]
},
{
"n": 14,
"stem": "Forest fire can be classified into",
"opts": [
"Ground fire",
"Crown fire",
"Surface fire",
"All of the Above"
]
},
{
"n": 15,
"stem": "Water pollution can be identified by testing its",
"opts": [
"PH level",
"Biological Oxygen Demand",
"Both (a) and (b)",
"None of the above"
]
},
{
"n": 16,
"stem": "The Ramsar Convention is an International Treaty for the conservation and sustainable use of Wetlands. It is also known as the Convention on Wetlands. What does Ramsar stand for?",
"opts": [
"An environmentalist",
"A city",
"An endangered fish",
"None of the above"
]
},
{
"n": 17,
"stem": "The headquarters of United Nations Environmental Program is at",
"opts": [
"New York",
"Geneva",
"Stockholm",
"Nairobi"
]
},
{
"n": 18,
"stem": "National Forest Policy of Bhutan was adopted in",
"opts": [
"1969",
"1974",
"1998",
"2011"
]
},
{
"n": 19,
"stem": "Basel Convention is related to the",
"opts": [
"Transboundary Movement of Hazardous Wastes and their Disposal",
"Ozone Layer Depletion",
"Sustainable Development",
"Earth Summit"
]
},
{
"n": 20,
"stem": "The Environmental Impact Assessment baseline data describes",
"opts": [
"the environmental consequences of project.",
"existing environmental status of the proposed project.",
"assessment of risk on the basis of the proposal.",
"demographic and socio-economic data."
]
},
{
"n": 21,
"stem": "How do you remove leachate from a landfill?",
"opts": [
"By gravity",
"By pumping from low points",
"Both (a) and (b)",
"None of the above"
]
},
{
"n": 22,
"stem": "The main purpose of the Water Act of Bhutan 2011 is to",
"opts": [
"ensure that every individual has access to safe, affordable and sufficient water for basic human needs.",
"ensure that National Integrated Water Resources Management Plan is formulated for coordinated development, management, conservation and efficient use of water resources.",
"ensure that the water resources remain as the property of the state.",
"ensure that the water resources are protected, conserved and/or managed in an economically efficient, socially equitable and environmentally sustainable manner."
]
},
{
"n": 23,
"stem": "How long does CO2 remain in the atmosphere?",
"opts": [
"CO2 washes out of the atmosphere seasonally.",
"CO2 remains in the atmosphere for 1 to 5 years.",
"CO2 remains in the atmosphere for 5 to 10 years.",
"CO2 remains in the atmosphere for up to 200 years or more."
]
},
{
"n": 24,
"stem": "Why are there winds?",
"opts": [
"Because air flows down-hill.",
"Because of temperature differences.",
"Because air flows from high density to low density.",
"Because air flows along isobars."
]
},
{
"n": 25,
"stem": "How are warming ocean temperatures impacting whales, fish, and other marine mammals?",
"opts": [
"They are not as hungry because of the rising temperature.",
"Makes them inactive to search for food.",
"Their migratory patterns are changing.",
"Fishes are schooling less."
]
},
{
"n": 26,
"stem": "Life cycle analysis is",
"opts": [
"the area of biosphere required to sustain an individual, organization or country.",
"the amount of environmental degradation that the average person creates within their lifetime, expressed in monetary terms.",
"evaluation of the difference in the amount of environmental impacts caused by individuals from different parts of the world.",
"evaluation of all environmental impacts of a product from the time the raw materials are gathered to their ultimate disposal."
]
},
{
"n": 27,
"stem": "What happens if liquid oil contaminates a bird’s plumage?",
"opts": [
"Bird’s bone becomes weak.",
"Bird’s bone becomes heavy.",
"Bird’s digestive system becomes weak.",
"Bird loses its water-repellent properties."
]
},
{
"n": 28,
"stem": "Which of the following vertebrates have the highest number of endangered species?",
"opts": [
"Fishes",
"Birds",
"Reptiles",
"Mammals"
]
},
{
"n": 29,
"stem": "Viable materials of endangered species are preserved by",
"opts": [
"Mutation",
"Cloning",
"Gene bank",
"Gene pooling"
]
},
{
"n": 30,
"stem": "Dissolved oxygen in streams is",
"opts": [
"maximum at noon.",
"minimum at noon.",
"maximum at midnight.",
"same throughout the day."
]
}
]"""

FIX = {23: {"stem": "How long does CO₂ remain in the atmosphere?",
            "opts": ["CO₂ washes out of the atmosphere seasonally.", "CO₂ remains in the atmosphere for 1 to 5 years.",
                     "CO₂ remains in the atmosphere for 5 to 10 years.", "CO₂ remains in the atmosphere for up to 200 years or more."]}}
KEY = {
    1: ("b", "Agenda 21 is the action plan for sustainable development in the 21st century adopted at the 1992 Rio Earth Summit."),
    4: ("d", "The red-headed vulture is Critically Endangered on the IUCN Red List; the others are Vulnerable or Near Threatened."),
    5: ("c", "Wangchuck Centennial National Park (about 4,900 km²) is the largest protected area in Bhutan."),
    6: ("d", "EIA was formally institutionalised by the Environmental Assessment Act, 2000."),
    9: ("d", "The Red Data Book lists threatened (rare and endangered) species."),
    11: ("a", "Wood absorbs water by imbibition and swells, so doors stick in the rainy season."),
    12: ("a", "The father's sperm carries either an X or a Y chromosome, which decides the baby's sex."),
    13: ("a", "Tooth enamel is the hardest substance in the human body."),
    14: ("d", "Forest fires are classed as ground, surface and crown fires."),
    16: ("b", "Ramsar is the city in Iran where the convention was signed in 1971."),
    17: ("d", "UNEP has its headquarters in Nairobi, Kenya."),
    20: ("b", "Baseline data describe the existing environmental status of the project area before the project."),
    23: ("d", "Much of the CO₂ emitted is removed within decades, but part of it stays for centuries or longer."),
    25: ("c", "Warming seas shift the distribution of prey and habitat, so marine animals change their migration patterns."),
    26: ("d", "Life cycle analysis evaluates the environmental impacts of a product from raw materials to final disposal."),
    27: ("d", "Oil mats the feathers so they lose their water-repellent and insulating properties."),
    29: ("c", "Viable material (seeds, gametes, tissue) of endangered species is preserved in gene banks."),
    30: ("a", "Photosynthesis by algae and plants raises dissolved oxygen during the day; it is highest around midday-afternoon and lowest before dawn."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In the IUCN Red List, which category shows the highest risk of extinction in the wild, just before 'Extinct in the Wild'?",
            ["Critically Endangered", "Endangered", "Vulnerable", "Near Threatened"], "a",
            "The threatened categories in rising order of risk are Vulnerable, Endangered and Critically Endangered."),
    new_mcq(2, T, "The Stockholm Convention (2001) is an international treaty on",
            ["trade in endangered species", "conservation of wetlands", "persistent organic pollutants", "combating desertification"], "c",
            "The Stockholm Convention aims to eliminate or restrict persistent organic pollutants (POPs) such as DDT and PCBs."),
    new_mcq(3, T, "The Convention on Biological Diversity (CBD) was opened for signature at",
            ["the Stockholm Conference, 1972", "the Earth Summit, Rio de Janeiro, 1992", "the World Summit on Sustainable Development, Johannesburg, 2002", "the climate conference in Kyoto, 1997"], "b",
            "The CBD, the UNFCCC and Agenda 21 came out of the 1992 UN Conference on Environment and Development in Rio."),
    new_mcq(4, T, "The increase in the concentration of a persistent pollutant such as DDT at successively higher levels of a food chain is called",
            ["Bioremediation", "Biodegradation", "Eutrophication", "Biomagnification"], "d",
            "Persistent, fat-soluble pollutants become more concentrated at each higher trophic level - biomagnification."),
    new_mcq(5, T, "Which greenhouse gas is released in large amounts by flooded rice fields, cattle and landfills?",
            ["Sulphur hexafluoride", "Chlorofluorocarbons", "Methane", "Water vapour"], "c",
            "Anaerobic decomposition in paddies and landfills and fermentation in cattle stomachs produce methane."),
    new_mcq(6, T, "The Paris Agreement (2015) aims to hold the rise in global average temperature to well below how much above pre-industrial levels?",
            ["1 °C", "2 °C", "3 °C", "4 °C"], "b",
            "The goal is well below 2 °C, while pursuing efforts to limit the rise to 1.5 °C."),
    new_mcq(7, T, "In a sanitary landfill, the contaminated liquid formed when water percolates through the waste is called",
            ["Compost", "Leachate", "Fly ash", "Slurry"], "b",
            "Leachate must be collected by a liner and drainage system and treated so it does not pollute groundwater."),
    new_mcq(8, T, "Integrated Water Resources Management (IWRM) is best described as",
            ["building as many large dams as possible to store water",
             "giving all water rights to the largest water user",
             "managing drinking water supply separately from all other water uses",
             "coordinated development and management of water, land and related resources for economic and social welfare without compromising ecosystems"], "d",
            "IWRM (Global Water Partnership definition) manages water, land and related resources together, equitably and sustainably."),
    new_mcq(9, T, "Wind blows mainly because air moves from areas of",
            ["low pressure to high pressure", "high pressure to low pressure", "low altitude to high altitude only", "the poles directly to the equator only"], "b",
            "Uneven heating creates pressure differences, and air flows from high to low pressure (deflected by the Coriolis effect)."),
    new_mcq(10, T, "According to the IUCN Red List, which group of vertebrates has the highest proportion of its assessed species threatened with extinction?",
            ["Birds", "Reptiles", "Amphibians", "Mammals"], "c",
            "About 40% of assessed amphibian species are threatened - more than any other vertebrate class."),
    saq(1, T, "In Bhutan groundwater is being abstracted without detailed scientific studies. Mention potential adverse environmental impact of groundwater abstraction. (5 marks)",
        [("Lowering of the water table: wells and boreholes dry up or must go deeper; over-abstraction beyond recharge (aquifer depletion)", 1.5),
         ("Reduced spring flow and base flow of streams; drying of wetlands and dependent vegetation and habitats", 1.5),
         ("Land subsidence and ground instability; deterioration of water quality (pollutants drawn in, mobilised minerals, contamination through poorly built wells)", 1),
         ("Conflicts between users and loss of supply for downstream/ neighbouring communities; need for hydrogeological study, licensing and monitoring", 1)],
        "Abstracting groundwater without studying the aquifer (its size, recharge and connection with surface water) can cause several adverse impacts. (1) If pumping exceeds natural recharge, the water table falls and the aquifer is depleted; shallow wells dry up and boreholes must be drilled deeper at higher cost. (2) Groundwater feeds springs and the base flow of streams in the dry season, so heavy pumping can reduce or dry up springs, streams and wetlands, harming the plants, animals and people that depend on them. (3) Falling groundwater levels can compact the soil and rock, causing land subsidence and cracks in buildings and ground instability. (4) Water quality can deteriorate: a falling water table can draw polluted water from septic tanks, landfills or farmland into the aquifer, minerals such as iron can be mobilised, and badly sealed wells let surface contamination in. (5) Users compete for the same water, causing conflicts and loss of supply for neighbouring and downstream communities. Hydrogeological studies, licensing of wells and monitoring of water levels and quality are therefore needed before large-scale abstraction."),
    saq(2, T, "Explain adverse impact of climate change on Himalayan Ecology? (5 marks)",
        [("Glacier retreat and snow loss: growth of glacial lakes and GLOF risk; long-term change in river flow and water security", 1.5),
         ("Upward/ poleward shift of species and treelines; shrinking alpine habitats; loss of endemic and cold-adapted species; changes in phenology (flowering, migration)", 1.5),
         ("More extreme events: erratic monsoon, droughts, flash floods, landslides; forest fires; drying springs and wetlands", 1),
         ("Spread of pests, diseases and invasive species upward; impacts on agriculture, livestock and livelihoods", 1)],
        "The Himalaya is warming faster than the global average, with serious effects on its ecology. (1) Glaciers and snow cover are shrinking: meltwater lakes grow behind weak moraine dams, increasing the risk of glacial lake outburst floods, and in the long run river flows that depend on snow and ice melt will become less reliable. (2) Species and vegetation zones shift upwards: treelines and lower-altitude species move up, alpine meadows and their cold-adapted and endemic species (plants, snow leopard prey, medicinal plants) lose habitat and may disappear from mountain tops; the timing of flowering, leafing, insect emergence and bird migration changes, causing mismatches. (3) Extreme events become more frequent: erratic and intense monsoon rain, flash floods and landslides, longer dry spells, more forest fires, and drying springs and wetlands. (4) Pests, diseases and invasive species move to higher altitudes, harming forests, crops and livestock. Together these threaten biodiversity, water supply, hydropower and the livelihoods of mountain people."),
    saq(3, T, "Mention Bhutan's aquatic habitats found throughout the ecological zones? (5 marks)",
        [("Alpine zone: glaciers and snowfields as sources, glacial and alpine lakes (tsho), high-altitude wetlands, bogs and marshes, snow-fed streams", 1.5),
         ("Temperate zone: fast-flowing rivers and streams, marshes and wetlands in valleys (e.g. Phobjikha, Bumdeling), lakes and ponds, springs", 1.5),
         ("Subtropical zone: large rivers with pools and floodplains, swamps and ponds", 1),
         ("Other/ man-made: hot springs (tshachu) and mineral springs, reservoirs and dam pools, paddy fields, irrigation channels and fish ponds", 1)],
        "Bhutan's aquatic habitats change with altitude across its ecological zones. In the alpine zone (above about 4,000 m) there are glaciers and permanent snowfields that feed rivers, many glacial and alpine lakes, high-altitude wetlands, bogs and marshes, and cold snow-fed streams. In the temperate zone there are fast-flowing rivers and their tributary streams, valley marshes and wetlands such as Phobjikha and Bumdeling (winter homes of the black-necked crane), small lakes, ponds and springs. In the subtropical southern foothills the large rivers slow down, with deep pools, braided channels and floodplains, plus swamps and ponds. Across the zones there are also hot springs (tshachu) and mineral springs, and man-made aquatic habitats such as hydropower reservoirs, paddy fields, irrigation channels and fish ponds."),
    saq(4, T, "What is ecological niche? (5 marks)",
        [("Definition: the functional role and position of a species in its ecosystem - the habitat it uses, the resources it consumes, its interactions and the conditions it tolerates", 2),
         ("Concepts: Grinnell (habitat niche), Elton (functional role in the food web), Hutchinson (n-dimensional hypervolume); fundamental vs realised niche", 2),
         ("Competitive exclusion (no two species can occupy the same niche for long) or a correct example", 1)],
        "An ecological niche is the role and position of a species in its ecosystem: where it lives (habitat), what it eats and how it obtains resources, when it is active, how it interacts with other species (predators, prey, competitors) and the range of conditions such as temperature and moisture it can tolerate. Grinnell used the term for the habitat requirements of a species, Elton for its functional role in the food web, and Hutchinson defined it as an n-dimensional hypervolume of all the conditions and resources that allow the species to survive and reproduce. The fundamental niche is the full range a species could occupy without competitors; the realised niche is the smaller part it actually occupies because of competition and predation. By the competitive exclusion principle, two species cannot occupy exactly the same niche in the same place for long - one is excluded or they partition resources. Example: in Bhutan's rivers the white-bellied heron feeds on fish in shallow, slow river stretches, a niche different from that of the river lapwing that feeds on invertebrates on the banks."),
]
C1 = """CASE I
It is a well-known fact that the current status of environmental conservation in Bhutan is a result of far-sighted vision and leadership of our Kings and our rich tradition of living in harmony with nature throughout the centuries. This has been further strengthened through the formal adoption of environment related policies. Environmental conservation could be said as a practice of saving the environment from the loss of species, and the destruction of the ecosystem, primarily due to pollution and human activities using various methods. The main purpose of conservation may be preserving the quality and purity of environment and establishing a balanced cycle of harvest and renewal so that a continuous supply of natural resources is ensured. With these in mind, answer the following questions:"""
C2 = """CASE II
Humans have domesticated plants and animals for a long time using selective breeding or artificial selection. The process of selective breeding, in which organisms with desired traits, are used to breed the next generation. Numerous advancements in genetics have allowed humans to directly alter the Deoxyribonucleic Acid (DNA) and therefore genes of organisms. Humans have genetically engineered plants and animals for food, feed and processing. Nonetheless, there are different views on the Genetically Modified Organisms (GMOs). With these background, answer the following questions:"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What is In-situ and Ex-situ conservation?", 5,
     [("In-situ: conservation of species in their natural habitats/ ecosystems (e.g. national parks, sanctuaries, biosphere reserves)", 2.5),
      ("Ex-situ: conservation of species outside their natural habitats (e.g. zoos, botanical gardens, gene/ seed banks, captive breeding)", 2.5)],
     "In-situ conservation is the conservation of species and genetic diversity in their natural habitats, by protecting the ecosystems where they live, for example through national parks, wildlife sanctuaries, nature reserves, biosphere reserves, biological corridors and sacred groves. Ex-situ conservation is the conservation of species or their genetic material outside their natural habitats, for example in zoos, botanical gardens, arboreta, seed and gene banks, field gene banks, tissue culture and cryopreservation, and captive breeding centres; it is used especially for species too threatened to survive in the wild alone."),
    ("2. What is the advantages and disadvantages of In-situ and Ex-situ Conservation?", 20,
     [("In-situ advantages: conserves whole ecosystems and many species at once, ecological processes and interactions continue, species keep evolving and adapting, relatively cheap per species, supports livelihoods/ ecotourism and ecosystem services", 6),
      ("In-situ disadvantages: needs large areas; species remain exposed to threats (poaching, disease, fire, climate change, development); human-wildlife conflict and restrictions on local communities; difficult to monitor and enforce; small populations may still decline", 4),
      ("Ex-situ advantages: safeguards critically endangered species and genetic material from extinction; controlled conditions, protection from threats; captive breeding and reintroduction; long-term storage of seeds/ germplasm; research, education and public awareness; source for crop improvement", 6),
      ("Ex-situ disadvantages: expensive; conserves few species and limited genetic diversity (inbreeding); species lose adaptation to wild/ natural selection stops; animals may not survive reintroduction; risk of loss from power failure, disease or disaster; does not conserve ecosystems or interactions", 4)],
     "In-situ conservation - advantages: it protects whole ecosystems, so many species, their habitats and the ecological processes linking them (pollination, predation, nutrient cycling) are conserved together; species continue to evolve and adapt to changing conditions in the wild; it is cheaper per species than ex-situ methods; and protected areas provide ecosystem services such as clean water, and income through ecotourism. Disadvantages: it needs large areas of land, which may conflict with development and local needs; species remain exposed to threats such as poaching, disease, fire, invasive species and climate change; restrictions can cause human-wildlife conflict and resentment among local people; and large areas are hard to patrol and monitor, so small populations can still decline. Ex-situ conservation - advantages: it gives a safety net for critically endangered species and genetic material that might otherwise go extinct; animals and plants are kept under controlled conditions protected from predators and poachers; captive breeding can build up numbers for reintroduction; seeds and germplasm can be stored for decades in gene banks as a source for crop improvement and restoration; and zoos and botanical gardens support research, education and awareness. Disadvantages: it is expensive and can hold only a few species and individuals, so genetic diversity is limited and inbreeding can occur; captive populations are removed from natural selection and may lose wild behaviour and adaptation, so reintroduction often fails; stored collections can be lost through power failure, disease or disasters; and it does not conserve ecosystems or species interactions. The two approaches are therefore complementary, with in-situ conservation as the main strategy and ex-situ as a back-up."),
    ("3. Mention examples of In-situ and Ex-situ conservation practiced in Bhutan.", 10,
     [("In-situ examples: national parks (e.g. Jigme Dorji, Wangchuck Centennial, Royal Manas, Jigme Singye Wangchuck, Phrumsengla), wildlife sanctuaries (e.g. Bumdeling, Sakteng), Jigme Khesar Strict Nature Reserve, biological corridors, Ramsar sites/ wetlands, community forests, sacred groves and religious protection of sites", 5),
      ("Ex-situ examples: National Biodiversity Centre gene bank (Serbithang), Royal Botanical Garden (Serbithang), Royal Botanical Park (Lamperi), Motithang Takin Preserve, field gene banks/ seed banks of crops, herbarium, wildlife rescue centres, nurseries and arboreta", 5)],
     "In-situ conservation in Bhutan: the protected area network of national parks such as Jigme Dorji, Wangchuck Centennial, Royal Manas, Jigme Singye Wangchuck and Phrumsengla National Parks; wildlife sanctuaries such as Bumdeling and Sakteng; the Jigme Khesar Strict Nature Reserve; the biological corridors that connect the protected areas; wetlands such as the Ramsar sites at Bumdeling, Gangtey-Phobji and Khotokha that protect black-necked crane habitat; community forests managed by local people; and sacred groves, lakes and mountains protected by tradition and religion. Ex-situ conservation: the National Gene Bank at the National Biodiversity Centre, Serbithang, which stores seeds and genetic material of crops and wild plants; the Royal Botanical Garden at Serbithang and the Royal Botanical Park at Lamperi; the Motithang Takin Preserve in Thimphu; field gene banks and on-farm collections of crop and fruit varieties; the national herbarium; wildlife rescue and rehabilitation centres; and forest nurseries and arboreta."),
    ("4. Explain the role of Biological Corridor in Bhutan.", 5,
     [("Connect protected areas, allowing movement and dispersal of wide-ranging wildlife (e.g. tiger, elephant, snow leopard) between parks", 2),
      ("Maintain gene flow, prevent isolation and inbreeding of small populations; allow species to shift range under climate change", 2),
      ("Part of the protected area network managed for both conservation and sustainable use by local people; declared as a 'Gift to the Earth' (1999)", 1)],
     "Biological corridors are strips of forest and other natural habitat that link Bhutan's national parks and wildlife sanctuaries into one connected protected area network; they were declared as a 'Gift to the Earth' in 1999. Their role is to let wide-ranging animals such as tigers, elephants, snow leopards and other mammals move safely between protected areas to find food, mates and new territory; to maintain gene flow between populations so that small, isolated populations do not suffer inbreeding and local extinction; to allow species to shift their ranges as the climate warms; and to maintain ecosystem services such as watershed protection. Corridors are managed for conservation while allowing sustainable use by the communities living in them."),
    ("5. Mention different types of zonation found in a national park in Bhutan and explain each one of them.", 10,
     [("Core zone: strictly protected area of high biodiversity/ critical habitat; no resource extraction or settlement; only research, monitoring and protection", 4),
      ("Buffer zone: area around the core that cushions it from human pressure; limited, regulated activities (e.g. regulated collection, ecotourism, research)", 3),
      ("Multiple-use zone: area with settlements, farmland and community use; sustainable use of resources (timber for local use, grazing, NWFP collection, community forests) under the park management plan", 3)],
     "National parks in Bhutan are zoned in their management plans so that conservation and the needs of the people living in them are balanced. (1) Core zone: the most important and sensitive area, with critical habitats of threatened species, intact ecosystems and important watersheds; it is strictly protected - no settlement, logging, grazing or other extraction is allowed, only protection, research and monitoring. (2) Buffer zone: the area surrounding the core zone that cushions it from human pressure; only limited and regulated activities are allowed, such as research, nature-based tourism and controlled, low-impact use of resources. (3) Multiple-use zone: the area where communities live and farm; sustainable use of natural resources is allowed under the park's rules and management plan, such as timber for rural use, firewood, grazing, collection of non-wood forest products and community forests, together with development activities that do not harm conservation. Some park management plans also define further zones for particular purposes (for example administrative or recreational use)."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. What is GMO?", 5,
     [("Definition: an organism (plant, animal, microorganism) whose genetic material (DNA) has been altered in a way that does not occur naturally by mating or natural recombination", 2.5),
      ("Method and example: genetic engineering/ recombinant DNA - inserting, deleting or modifying genes, often from another species (transgenic), e.g. Bt cotton, insulin-producing bacteria", 2.5)],
     "A genetically modified organism (GMO) is a plant, animal or microorganism whose genetic material (DNA) has been changed in a way that does not occur naturally through mating or natural recombination. It is produced by genetic engineering (recombinant DNA technology or gene editing), in which specific genes are inserted, deleted or modified - often a gene from a different species, giving a transgenic organism - to give it a desired trait. Examples include Bt cotton and Bt maize that make their own insecticidal protein, herbicide-tolerant soybean, and bacteria engineered to produce human insulin."),
    ("2. Discuss what plants and animals have been genetically engineered so far?", 5,
     [("Plants: soybean, maize, cotton, canola (rapeseed), sugar beet (herbicide-tolerant/ insect-resistant), Bt brinjal, papaya (ringspot virus resistant), Golden Rice (vitamin A), potato, alfalfa, apple (non-browning)", 3),
      ("Animals and microbes: AquAdvantage salmon (fast growth), GM mosquitoes for disease control, research animals (mice), pigs/ goats producing pharmaceuticals, GloFish; bacteria and yeast producing insulin, enzymes", 2)],
     "Plants: the main commercial GM crops are soybean, maize, cotton and canola, mostly engineered for herbicide tolerance and insect resistance (Bt); others include sugar beet, alfalfa, virus-resistant papaya (Hawaii), Bt brinjal (Bangladesh), non-browning apple and potato, and Golden Rice enriched with beta-carotene (vitamin A). Animals: AquAdvantage salmon that grows faster, GM mosquitoes released to reduce dengue-carrying populations, goats and other animals that produce therapeutic proteins in their milk, pigs being developed for organ transplants, fluorescent aquarium fish (GloFish), and many laboratory animals such as knock-out mice used in research. Microorganisms: bacteria and yeasts are engineered to produce insulin, growth hormone, vaccines and industrial enzymes."),
    ("3. Discuss Pros and Cons of GMOs?", 20,
     [("Pros - production: higher yields; resistance to pests and diseases (less insecticide), herbicide tolerance; tolerance of drought, salinity, cold; helps food security", 5),
      ("Pros - quality and other uses: better nutrition (Golden Rice), longer shelf life, less waste; medicines and vaccines (insulin); lower production cost and farmer income; less tillage and pesticide use can benefit environment", 5),
      ("Cons - health and environment: possible allergens and unknown long-term effects; gene flow to wild relatives, superweeds and resistant pests; harm to non-target organisms; loss of crop and genetic diversity (monocultures)", 5),
      ("Cons - socio-economic and ethical: corporate control of seeds and patents, farmers' dependence on buying seed each year, high cost for poor farmers, trade/ labelling issues and consumer distrust, ethical and religious objections, need for costly biosafety regulation", 5)],
     "Pros: (1) Higher productivity - crops can be made resistant to insect pests (Bt crops), viruses and diseases, and tolerant of herbicides, drought, salinity or cold, raising yields and helping food security for a growing population. (2) Reduced use of insecticides in Bt crops, and herbicide-tolerant crops allow less tillage, reducing soil erosion. (3) Improved quality - better nutrition (Golden Rice with vitamin A, high-iron crops), longer shelf life and less waste. (4) Medicine and industry - GM microbes and animals produce insulin, vaccines, enzymes and other products cheaply. (5) Lower production costs and higher income for some farmers. Cons: (1) Possible health risks - new allergens or toxins and uncertainty about long-term effects, which cause public concern. (2) Environmental risks - transgenes can spread to wild relatives and conventional crops, creating 'superweeds'; pests and weeds can evolve resistance; non-target insects may be harmed; and large monocultures reduce crop and genetic diversity. (3) Socio-economic problems - seeds are patented and controlled by a few multinational companies, farmers must buy seed every season, costs are high for poor smallholders, and organic and export markets may reject GM products. (4) Ethical and religious objections to altering life, and the need for expensive biosafety testing, labelling and regulation."),
    ("4. Discuss potential negative impacts of GMOs on the environment.", 10,
     [("Gene flow/ genetic contamination of wild relatives, landraces and organic crops; creation of superweeds", 2.5),
      ("Resistance: pests evolve resistance to Bt toxins; weeds to herbicides - leading to more chemical use", 2.5),
      ("Harm to non-target organisms (beneficial insects, pollinators, soil organisms) and food chains", 2.5),
      ("Loss of biodiversity: monocultures, displacement of traditional varieties, invasiveness of GM organisms (e.g. fast-growing fish escaping)", 2.5)],
     "(1) Gene flow: pollen from GM crops can transfer transgenes to wild relatives, traditional landraces and organic crops, contaminating their genetic diversity and possibly creating weedy 'superweeds' with herbicide tolerance. (2) Resistance: widespread planting of Bt crops selects for pests resistant to the Bt toxin, and repeated use of one herbicide on tolerant crops selects for resistant weeds, so farmers then use more or stronger chemicals. (3) Harm to non-target organisms: insecticidal proteins and changed farming practices can affect beneficial insects, pollinators, soil organisms and the animals that feed on them, disturbing food chains. (4) Loss of biodiversity: GM crops encourage large monocultures and the replacement of many local varieties, reducing agro-biodiversity and habitat for wildlife; escaped GM animals such as fast-growing fish could out-compete wild populations. (5) Once released, GMOs cannot easily be recalled, so mistakes may be irreversible - which is why the precautionary principle and biosafety assessment are applied."),
    ("5. Bhutan being one of the least developed countries in the world, should we promote GMOs or not. Substantiate your opinion.", 10,
     [("Clear opinion stated", 2),
      ("Reasons (if not promoting): rich agro-biodiversity and traditional varieties to protect; organic farming and 'Brand Bhutan' export value; small-scale subsistence farmers cannot afford patented seed; limited biosafety testing capacity; precautionary principle; GNH and environmental conservation", 5),
      ("Balance: possible benefits (yield, pest and drought resistance, food self-sufficiency); option of controlled use in medicines/ research or case-by-case assessment under strict biosafety rules; alternatives - conventional breeding, improved local varieties", 3)],
     "In my opinion Bhutan should not promote GM crops and animals in agriculture for now, but should allow carefully regulated use where clearly beneficial, such as GM-derived medicines. Reasons: Bhutan's farms hold rich agro-biodiversity - many traditional rice, maize, buckwheat and other varieties adapted to local conditions - which GM crops and gene flow could displace or contaminate. Bhutan's clean, green and organic image adds value to its farm products and tourism, and GM crops would undermine it. Most farmers are small-scale and subsistence-oriented; patented GM seed that must be bought every season would raise costs and dependence on foreign companies. Bhutan also has limited capacity to test and monitor GMOs for biosafety, so the precautionary principle and the conservation values of GNH argue for caution. GM technology does offer benefits - higher yields, pest and drought resistance - that could help a least developed country with food self-sufficiency, so the issue should be reviewed case by case through scientific risk assessment. Meanwhile, food security can be improved through conventional and participatory breeding of improved local varieties, better irrigation, soil management and integrated pest management."),
])
for x in Q:
    if x.get("key") == "C1Q5":
        x["issues"] = ["Expert check: zones of Bhutan's national parks (core, buffer, multiple-use given; some management plans name other zones)."]
PATTERN = STANDARD
