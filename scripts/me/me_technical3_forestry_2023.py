"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2024 Forestry paper (the latest), so it is ADDED to the pattern.
Short answer 4 printed no part marks: shown as 2.5 + 2.5.
Replaced by new MCQs (marked new): 4 (year of the first forest school - could not be confirmed), 21 (bamboo flowering
interval differs by species), 29 (number of biological corridors - could not be confirmed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2023, batch 1"
GROUP_TAG = "forestry2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
ADDS_TO_PAPER = True  # 2024 is the latest Forestry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

MCQ = r"""[
{
"n": 1,
"stem": "A forest management tool that improves growth rate, health and timber value of the remaining trees;",
"opts": [
"Thinning",
"Aviculture",
"Horticulture",
"None of the above"
]
},
{
"n": 2,
"stem": "A floating wood that has been washed up on the shore or riverbed is termed as",
"opts": [
"Log",
"Debris",
"Driftwood",
"Plank"
]
},
{
"n": 3,
"stem": "An organism that uses carbon dioxide as its main or sole source of carbon",
"opts": [
"Heterotroph",
"Autotroph",
"Auxin",
"Autosome"
]
},
{
"n": 4,
"stem": "The first forest school was established by the Forest Department in Kalikhola or present Lhamoizingkha in the year",
"opts": [
"1974",
"1965",
"1972",
"1971"
]
},
{
"n": 5,
"stem": "There are five major river basins in Bhutan. One of the following major river originates from outside of Bhutan",
"opts": [
"Wangchhu",
"Punatsangchhu",
"Mangdechhu",
"Drangmechhu"
]
},
{
"n": 6,
"stem": "Fir, hemlock, spruce, larch and Junipers are found at the higher altitudes of the Bhutan Himalayas while blue pine and chirpine are found at the lower valleys. One of the following conifer species can thrive relatively in a drier site;",
"opts": [
"Abies densa",
"Pinus wallichiana",
"Pinus roxburghii",
"Juniperus recurva"
]
},
{
"n": 7,
"stem": "The Second National Tiger Survey report 2021-2022 was launched on 29th July 2023 coinciding with the International Tiger Day. The survey report revealed increase in Tiger numbers from 2015 to 2023 by",
"opts": [
"20 %",
"26%",
"18%",
"27%"
]
},
{
"n": 8,
"stem": "Conifer species are ideal for timber due to its fast growth, good wood properties and its availability. One of following conifer species shades leaves annually and not widely used as timber.",
"opts": [
"Cupressus corneyana",
"Pinus excelsa,",
"Cyroptomeria japonica",
"Larix griffithii"
]
},
{
"n": 9,
"stem": "The second national forestry inventory report was launched on 31st July 2023 coinciding with the World Rangers Day. The total forest area has reduced from 71 % in 2016 to 69.71 % in 2023. One of the reasons of forest cover reduction is",
"opts": [
"Climate change",
"Pest and diseases",
"Increase in forest biomass",
"Land-use change"
]
},
{
"n": 10,
"stem": "The forest regeneration assessment was carried out in 2 hectares under conifer forest types. The 2 hectares is equivalent to",
"opts": [
"2000 m2",
"25000 m2",
"20000 m2",
"2500 m2"
]
},
{
"n": 11,
"stem": "The science which deals with the investigation of physical & chemical processes in the atmosphere, including observation, forecasting and modelling:",
"opts": [
"Hydrology",
"Meteorology",
"Ecology",
"Climatology"
]
},
{
"n": 12,
"stem": "Daphne bark is used in making traditional paper. Which one off the following natural polymer is an essential constituents in paper making?",
"opts": [
"Chitin",
"Keratin",
"Cellulose",
"Elastin"
]
},
{
"n": 13,
"stem": "The impact of a person or community on the environment, expressed as the amount of land required to sustain their use of natural resources:",
"opts": [
"Carbon footprint",
"Ecological footprint",
"Human footprint",
"Climate impact"
]
},
{
"n": 14,
"stem": "The establishment of vegetation in an open barren area through natural process is termed as:",
"opts": [
"Reforestation",
"Natural regeneration",
"Secondary succession",
"Primary succession"
]
},
{
"n": 15,
"stem": "During the National Forest Inventory exercise, one of the parameters measured is diameter at breast height of a tree (DBH at 1.3 m). Why DBH data is important?",
"opts": [
"Age class distribution,",
"Biomass estimation,",
"Regeneration dynamics,",
"All of the above"
]
},
{
"n": 16,
"stem": "The result of photosynthesis in presence of sun light is starch and oxygen. What is the chemical formula of photosynthesis?",
"opts": [
"6CO2 + 6H2O → C6H12O6+ 6O2.",
"C6H12O6+ 6O2 → 6CO2 + 6H2O",
"2Na+2H2O → 2NaOH + H2",
"All of the above"
]
},
{
"n": 17,
"stem": "The establishment of a forest or stand of trees in an area where there was no recent tree cover;",
"opts": [
"Plantation",
"Succession",
"Reforestation",
"Afforestation"
]
},
{
"n": 18,
"stem": "An interaction in population ecology, whereby members of the same species compete for limited resources is called;",
"opts": [
"Extra-specific competition",
"Competition",
"Intra-specific competition",
"All of the above"
]
},
{
"n": 19,
"stem": "The part of the Earth’s environment in which living organisms are found and with which they interact to produce a steady-state system, effectively a whole-planet:",
"opts": [
"Biogeocoenosis",
"Biosphere reserve",
"Biogenesis",
"Biosphere"
]
},
{
"n": 20,
"stem": "The beginning of a seed, spore or other structure usually following a period of dormancy is:",
"opts": [
"Birth",
"Phenology",
"Germination",
"Dormancy"
]
},
{
"n": 21,
"stem": "The drying of bamboo occurs after mass flowering and it occurs once in every:",
"opts": [
"Decade",
"25 years",
"50 years",
"None of the above"
]
},
{
"n": 22,
"stem": "The development of roots on a stem while it is still attached to the parent plant is termed as:",
"opts": [
"Stem cutting",
"Root cuttings",
"Grafting",
"Air layering"
]
},
{
"n": 23,
"stem": "The characteristics of populations change through time;",
"opts": [
"Stagnation",
"Progression",
"Selection",
"Evolution"
]
},
{
"n": 24,
"stem": "The evolutionary history of a taxonomic group;",
"opts": [
"Phylogeny",
"Phycology",
"Phenology",
"Ecology"
]
},
{
"n": 25,
"stem": "The functional position of an organism in its environment, comprising the habitat in which the organism lives, the periods of time during which it occurs and is active there, and the resources it obtains there.",
"opts": [
"Biosphere",
"Biomes",
"Ecosystem",
"Ecological niche"
]
},
{
"n": 26,
"stem": "Bhutan is located in the humid eastern part of the Himalayas and is blessed with different types of forest. The evergreen oak-laurel forest dominates along the mid altitudes. These forest types are important for the community’s livelihood;",
"opts": [
"Timber and non-timber resource",
"Fodder and litter for cattle bedding",
"Main water source",
"All of the above"
]
},
{
"n": 27,
"stem": "Which of the following ecosystems would you expect to have the highest biodiversity?",
"opts": [
"Tropical wet forest",
"Boreal forest",
"Sub-tropical desert",
"Temperate grassland"
]
},
{
"n": 28,
"stem": "Department of forest is prescribing a clear-fell silvicltural system in an experimental watershed. What would be the effect on the ecosystem dynamics?",
"opts": [
"Enhance growth of aboveground biomass",
"Increases the water discharge throughout the year",
"Increase nutrient export and surface run-off",
"None of the above"
]
},
{
"n": 29,
"stem": "Bhutan’s protected area network comprises of National Park, Wildlife Sanctuaries, Strict Nature Reserve and Biological Corridors (BC). How many biological corridors are established in Bhutan’s PA system?",
"opts": [
"7",
"8",
"9",
"None of the above"
]
},
{
"n": 30,
"stem": "The only country in the world with its constitution mandated to keep 60 % forest cover for all time to come.",
"opts": [
"Belgium",
"Japan",
"Korea",
"None of the above"
]
}
]"""
FIX = {8: {"stem": "Conifer species are ideal for timber due to its fast growth, good wood properties and its availability. One of the following conifer species sheds leaves annually and is not widely used as timber.",
           "opts": ["Cupressus corneyana", "Pinus excelsa", "Cryptomeria japonica", "Larix griffithii"]},
       12: {"stem": "Daphne bark is used in making traditional paper. Which one of the following natural polymers is an essential constituent in paper making?"},
       16: {"stem": "Photosynthesis in the presence of sunlight produces sugar (later stored as starch) and oxygen. What is the chemical equation of photosynthesis?"},
       28: {"stem": "Department of forest is prescribing a clear-fell silvicultural system in an experimental watershed. What would be the effect on the ecosystem dynamics?"}}
KEY = {
    1: ("a", "Thinning removes some trees so the remaining ones grow faster and healthier."), 2: ("c", "Driftwood."), 3: ("b", "Autotrophs fix CO₂ as their carbon source."),
    5: ("d", "The Drangmechhu rises outside Bhutan (in India); the other three rise in Bhutan."), 6: ("c", "Chir pine (Pinus roxburghii) grows on hot, dry lower slopes."),
    7: ("d", "Tigers rose from 103 (2015) to 131 (2022-23): about 27%."), 8: ("d", "Larch is a deciduous conifer, little used for timber in Bhutan."),
    9: ("d", "Land-use change (roads, power lines, farms, settlements) reduces forest cover."), 10: ("c", "1 ha = 10 000 m², so 2 ha = 20 000 m²."),
    11: ("b", "Meteorology."), 12: ("c", "Cellulose fibres form paper."), 13: ("b", "Ecological footprint: land needed to sustain consumption."),
    14: ("d", "Colonisation of bare, lifeless ground is primary succession."), 15: ("d", "DBH is used for age/ size class, biomass and regeneration analysis."),
    16: ("a", "6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂."), 17: ("d", "Afforestation: planting where there was no recent forest."), 18: ("c", "Competition within a species is intra-specific."),
    19: ("d", "Biosphere."), 20: ("c", "Germination."), 22: ("d", "Air layering roots a stem while still on the parent plant."), 23: ("d", "Change in populations over time is evolution."),
    24: ("a", "Phylogeny."), 25: ("d", "Ecological niche."), 26: ("d", "Oak-laurel forests give timber, NWFPs, fodder, leaf litter and water."),
    27: ("a", "Tropical wet forests have the highest biodiversity."), 28: ("c", "Clear-felling raises surface run-off and nutrient and soil loss."),
    30: ("d", "Bhutan (not listed) is the country with the 60% forest-cover mandate."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The College of Natural Resources, which trains Bhutan's foresters, is located at", ["Lobesa, Punakha", "Kanglung, Trashigang", "Gedu, Chukha", "Paro"], "a",
            "CNR (Royal University of Bhutan) is at Lobesa, Punakha."),
    new_mcq(2, T, "Gregarious flowering in many bamboo species is usually followed by", ["death of the flowering clumps", "faster growth of the same clumps", "no change", "doubling of culm height"], "a",
            "Most bamboos are monocarpic: clumps die after mass flowering and seeding, often followed by rodent outbreaks."),
    new_mcq(3, T, "In Bhutan's protected area system, biological corridors are mainly meant to", ["connect protected areas for wildlife movement and gene flow", "allow commercial logging", "serve as hydropower reservoirs", "mark district boundaries"], "a",
            "Corridors link national parks and sanctuaries so animal populations are not isolated."),
    saq(1, T, "What is watershed and why watershed management is important particularly in the mountainous country? (5 marks)",
        [("Watershed: land area draining to a common outlet (stream/ river), bounded by ridges", 1.5), ("Importance in mountains: steep slopes - erosion and landslides; water supply for drinking, irrigation and hydropower; floods and sedimentation; springs drying; livelihoods; downstream link", 3.5)],
        "A watershed (catchment) is the area of land, bounded by ridges, from which all rainfall drains to a common outlet such as a stream, river or lake. In a mountainous country like Bhutan watershed management is vital because steep slopes and heavy monsoon rain cause soil erosion, landslides and flash floods; forests and soils in watersheds regulate water for drinking, irrigation and hydropower (the main source of national revenue) and reduce sedimentation of reservoirs; many springs are drying; and upstream land use directly affects downstream communities. Managing land use, forest cover and water sources together keeps water secure and reduces disasters."),
    saq(2, T, "What is sustainable forest management? Give 3 examples of prescribed silvicultural practices in Bhutan. (5 marks)",
        [("SFM: managing forests to meet present needs for products and services without compromising future generations - maintaining ecological, economic, social values", 2),
         ("Three examples (1 each): group selection/ single-tree selection in conifer forests, shelterwood, clear-felling in small coupes with replanting (chir pine), thinning, enrichment planting, community forestry management plans", 3)],
        "Sustainable forest management means managing forests so that they provide timber, non-wood products and ecosystem services to people today while keeping their biodiversity, productivity, regeneration capacity and vitality for future generations - balancing ecological, economic and social values. Silvicultural practices prescribed in Bhutan's forest management units include: (1) group selection or single-tree selection felling in mixed conifer forests; (2) shelterwood or seed-tree systems to encourage natural regeneration of blue pine and fir; (3) small clear-fell coupes with replanting in plantations, plus thinning and enrichment planting; community forests follow approved management plans."),
    saq(3, T, "Waste management is a major problem in Bhutan. Why waste management is still a challenge? What are your innovative ideas in tackling the waste management? Please do not cite the ideas and plans that are already in practice. (5 marks)",
        [("Challenges: rapid urbanisation and consumption, imported packaging/ plastics, poor segregation, limited landfills/ collection in rural areas, low recycling markets/ small volumes, behaviour and enforcement, steep terrain/ transport cost", 2.5),
         ("Original, practical ideas (e.g. deposit-refund for bottles, digital incentives, producer take-back at border, biochar from organic waste, community composting enterprises) explained", 2.5)],
        "Challenges: urban growth and changing lifestyles produce more waste, especially imported plastic packaging; households rarely segregate; collection is weak in rural areas and landfills like Memelakha are full; small volumes and long transport make recycling uneconomic; enforcement of the Waste Prevention and Management Act is weak; and attitudes ('someone else will clean') persist. Ideas (marked on originality and practicality): a deposit-refund system on bottles and cans collected at shops; a points app rewarding households for segregated waste, redeemable for electricity or phone credit; requiring importers to take back packaging at Phuentsholing; turning farm and food waste into biochar or briquettes by youth enterprises; and 'zero-waste' certification for hotels and offices linked to tax benefits."),
    saq(4, T, """What do you understand by the following:
a) Ecological niche (2.5 marks)
b) Species area curve (2.5 marks)""",
        [("a) Role and position of a species in its ecosystem - habitat, resources used, activity time, interactions; fundamental vs realised niche; no two species share the same niche", 2.5),
         ("b) Graph of number of species against area sampled; rises steeply then levels off; S = cA^z; used to find minimum sampling area and in conservation (habitat loss → species loss)", 2.5)],
        """a) An ecological niche is the functional role and position of a species in its ecosystem - the habitat it lives in, the resources it uses (food, light, space), when it is active, and how it interacts with other species. The fundamental niche is what it could occupy; the realised niche is what it actually occupies because of competition. Two species cannot share exactly the same niche for long (competitive exclusion).
b) A species-area curve is a graph of the number of species recorded against the area sampled. It rises steeply at first and then levels off as fewer new species are found (S = cA^z). It is used to decide the minimum sample (quadrat) size in vegetation surveys and shows that losing habitat area leads to loss of species."""),
]
C1 = """CASE STUDY I: Vegetation pattern of the Bhutan Himalayas and its importance
Bhutan is a mountainous country located in the humid eastern part of the Himalayas with a relatively limited flat-land along the river valleys. These river valleys are so called dry valleys running north-south direction along the mid-altitudes where major settlements are located. These river valleys are distributed from east to west separated by the mountain passes that make up the entire country. Dry valleys are defined by drier conditions along the valley bottoms and moisture conditions increases along the altitudes leading to moist-wet conditions under cloud cover on the mountaintops. These local climatic phenomena are influenced by the mountain-valley wind circulation system. As a result, a unique distribution pattern of vegetation are formed along the altitudinal gradient from humid conifer forest on the mountain top, wet oak-laurel forest along the mid-altitude to dry pine forest at the lower altitude near the valley bottom. Thus, forming an important habitat for different types of lifeforms of the mountain ecosystems."""
C2 = """CASE STUDY II: Gangtey-Phobji RAMSAR site (Wetland of International importance)
Gangtey-Phobji wetland is the third RAMSAR site (wetland of international importance) declared in 2016. It is located at 2900 m a.s.l. in Wangduephodrang, West-Central Bhutan. Gangtey-Phobji has the largest high-altitude wetland and serves as an important winter roosting habitat for over 300 black-necked cranes (Grus nigricollis) every year. The core wetland area occupies the valley bottom while lower slopes were dominated by agricultural fields mainly potato cultivation and buckwheat.
Higher soil moisture contents were recorded on the surrounding mountaintops and decreased towards the lower altitude in the pine forest zone and again soil moisture increased towards the wetland. The major life-form of forests along the North-East were mixed-conifer at the mountain top and Blue Pine Forest at the lower altitude. On the contrary, along the South-West Mountain slopes, the major life-form was mainly Blue Pine Forest stretching from mountain top to the lower altitude."""
Q += case("forestry2023", 1, T, C1, items=[
    ("1. How important are the mountain forest resources to the communities along the downstream river valleys? Briefly state at least two important resources besides timber and non-timber forest resources.", 15,
     [("Importance: livelihoods, subsistence (fuelwood, fodder, leaf litter, building materials), cultural/ spiritual", 5), ("Two+ resources besides timber/ NWFP: water (drinking, irrigation, hydropower), soil protection/ slope stability, climate regulation and carbon, biodiversity/ pollinators, recreation/ ecotourism, grazing", 7), ("Upstream-downstream link explained", 3)],
     "Mountain forests support valley communities' livelihoods and culture: fuelwood, fodder, leaf litter for manure, building materials and sacred sites. Beyond timber and non-timber products, the key resources are: (1) water - the moist conifer and oak forests on the ridges capture cloud moisture and rain and release it slowly to springs and streams that supply drinking water, irrigation for paddy and hydropower; (2) soil protection - forest cover stabilises steep slopes, preventing erosion, landslides and floods that would bury fields and settlements below; also climate regulation and carbon storage, biodiversity and pollinators for crops, grazing land and ecotourism. What happens upstream directly affects the safety and prosperity of the valleys downstream."),
    ("2. Why are major settlements located along the valley bottom?", 10,
     [("Flat or gentle land for building and farming (paddy terraces), fertile alluvial soils", 3), ("Water from rivers for drinking/ irrigation; warmer, drier climate in dry valleys, less rain and cloud", 3), ("Access/ transport along rivers and roads, historical dzongs at confluences, trade and services", 4)],
     "The valley bottoms provide the limited flat or gently sloping land available in Bhutan for houses and farming, with fertile alluvial soils for paddy and other crops; rivers and streams supply water for drinking and irrigation; the dry valleys have a warmer, sunnier and less wet climate than the cloudy, cold ridges; communication routes, roads and trade follow the rivers; and historically dzongs were built at confluences, so towns and services grew around them."),
    ("3. Which forest types are potential for commercial logging along the altitudinal gradient? What are the recommended silvicultural treatments?", 10,
     [("Commercial: mixed conifer (spruce, hemlock, fir) and blue pine at mid-high altitudes; chir pine at lower; some broadleaf; not fir near treeline/ steep/ watershed protection areas", 5), ("Treatments: selection/ group selection and shelterwood in mixed conifer and fir, clear-felling in small coupes with replanting/ seed trees in blue and chir pine, thinning, enrichment planting, cable logging to reduce damage", 5)],
     "The productive commercial forests are the mixed conifer forests (spruce, hemlock, fir, with some broadleaves) at about 2,500-3,500 m and the blue pine forests at about 2,000-3,000 m; chir pine forests in the lower dry valleys also yield timber. High fir forests near the treeline, steep slopes and critical watersheds should be protected. Recommended treatments: single-tree or group selection and shelterwood systems in mixed conifer and fir to keep continuous cover and encourage regeneration; for light-demanding pines, small clear-fell or seed-tree coupes followed by natural regeneration or replanting; pre-commercial and commercial thinning; enrichment planting; and cable cranes rather than ground skidding to reduce soil damage."),
    ("4. What are the economic and ecological potentials of these mountain forest ecosystems?", 15,
     [("Economic: timber and wood industries, NWFPs (cordyceps, mushrooms, medicinal plants, lemongrass), ecotourism, hydropower via water, carbon credits/ payment for ecosystem services, employment", 7), ("Ecological: biodiversity and habitats (tiger, red panda, takin), watershed regulation, soil conservation, carbon sequestration/ climate regulation, nutrient cycling, connectivity", 8)],
     "Economic: sustainable timber supply for construction and wood-based industries; non-wood forest products such as cordyceps, mushrooms, medicinal plants, bamboo, cane and lemongrass oil; ecotourism (trekking, birding, cultural sites); the water that drives hydropower and agriculture; and carbon credits and payment for ecosystem services, creating rural jobs. Ecological: rich biodiversity and habitat for species such as tiger, red panda, takin and many birds along the altitudinal gradient; regulation of water flow and quality; soil and slope protection; carbon storage that keeps Bhutan carbon negative; nutrient cycling; and connectivity for wildlife through corridors."),
])
Q += case("forestry2023", 2, T, C2, items=[
    ("1. Why Bhutan declared RAMSAR sites when 51.44 % of the total geographical area is already under the protected area system comprising of National Parks, Wildlife Sanctuaries, Strict Nature Reserves and Biological Corridors? Justify your stand.", 20,
     [("Wetlands like Gangtey-Phobji lie largely outside PAs/ in inhabited valleys - need specific protection", 5), ("Ramsar gives international recognition, commitments to wise use, access to technical/ financial support, monitoring", 5),
      ("Wetlands are unique, fragile, small ecosystems (black-necked crane habitat, high-altitude peat) not covered by PA zoning; community-based wise use rather than strict protection", 5), ("Supports ecotourism, cultural values, climate commitments; clear stand and justification", 5)],
     "Stand: declaring Ramsar sites was justified. Most of Bhutan's protected area system covers forests and mountains, but wetlands such as Gangtey-Phobji, Bumdeling and Khotokha lie in inhabited valleys largely outside strict protection, where farming, roads and settlements put pressure on them. Wetlands are small, fragile and unique ecosystems - high-altitude marshes and peatlands that are the winter home of over 300 endangered black-necked cranes - so they need specific management. Ramsar designation gives international recognition and commitment to 'wise use', which suits areas where people live; it brings technical and financial support, research and monitoring, and supports Bhutan's commitments on biodiversity and climate (peat stores carbon). It also boosts ecotourism (the Black-necked Crane Festival) and community pride, and protects cultural values."),
    ("2. What are the wetland conservation benefits to the livelihoods of the local communities? State ecological importance of the wetland conservation.", 15,
     [("Livelihood: ecotourism income (homestays, guides, crane festival), water for drinking/ irrigation, grazing, fertile soils, cultural/ spiritual values, NWFPs", 7), ("Ecological: habitat for black-necked cranes and other birds, water regulation (sponge, flood control, groundwater recharge), water purification, carbon storage in peat, biodiversity", 8)],
     "Livelihoods: crane tourism brings income from homestays, guiding, handicrafts and the annual Black-necked Crane Festival; the wetland supplies water for drinking, potatoes and other crops and pasture for cattle and horses; it supports cultural and spiritual values linked to the cranes and Gangtey Goenpa. Ecological importance: winter roosting habitat for the vulnerable black-necked crane and other water birds; acts as a sponge that stores water, recharges groundwater, regulates stream flow and reduces floods; filters sediments and nutrients, improving water quality; stores carbon in peat soils; and supports diverse plants, insects and amphibians."),
    ("3. How important are the surrounding forests in sustainable management of wetland? And what are the potential threats to wetland conservation and its implication to other biodiversity conservation?", 15,
     [("Forests: catchment that feeds water and soil moisture to the wetland, reduce erosion/ siltation, regulate microclimate, habitat connectivity", 5), ("Threats: drainage and conversion for potato farming, fertiliser/ pesticide runoff, overgrazing, roads/ power lines (crane collisions), settlement and tourism pressure, invasive species, climate change, forest degradation upstream", 6),
      ("Implications: loss of cranes and other species, reduced water, cascading effects on food webs and landscape connectivity; need integrated landscape management", 4)],
     "The surrounding mixed-conifer and blue pine forests form the catchment that feeds the wetland: they capture rain and cloud moisture and release it slowly, keep soil moisture, prevent erosion and siltation of the marsh, moderate the microclimate and link habitats. Threats: draining and converting marsh to potato fields, fertiliser and pesticide runoff, overgrazing and trampling, roads, buildings and power lines (cranes collide with lines - Gangtey's lines were put underground for this reason), unregulated tourism, invasive plants, forest degradation upstream and climate change drying the wetland. Implications: loss of crane habitat and other wetland species, reduced water for people, and wider loss of biodiversity and landscape connectivity, so the wetland must be managed together with its forests and farms as one landscape."),
])
PATTERN = STANDARD
