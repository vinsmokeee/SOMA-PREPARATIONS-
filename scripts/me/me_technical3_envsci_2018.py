"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science, BCSE 2018 - real paper (PDF sent by the founder;
exam held 7 October 2018).
Standard pattern, same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern. Marks already match
the latest layout (30 MCQs, 4 short answers x 5, Case I or II x 50; Case I 5 + 10 + 20 + 15, Case II 5 + 25 + 10 + 10, as printed).
No re-layout needed. Short answers printed no part marks (single 5-mark questions).
Repeats: __REPEATS__
Replaced by new MCQs (marked new): 6 (weight when going down a well - in the real Earth gravity first rises slightly with
depth in the crust and only then falls, so 'decreases slightly' is not strictly right), 22 (which is NOT a direct pressure on
biodiversity - climate change and forest fire are both treated as pressures; no single clear answer), 23 (asks for a
critically threatened MAMMAL but three of the four options are birds, so the question is flawed).
Keys checked on the web: MCQ 21 - the 2016 National Integrated Water Resources Management Plan sets up five river basins
(Amochhu, Wangchhu, Punatsangchhu, Mangdechhu, Drangmechhu): https://www.adb.org/sites/default/files/project-documents/46463/46463-002-dpta-en.pdf ;
MCQ 24 - 49,672 saplings planted in one hour at Kuenselphodrang on 2 June 2015 (Guinness record): BBS, "Bhutan sets Guinness
World Record", https://www.bbs.bt/51220/ ; MCQ 25 - The Middle Path was launched in 1998 (National Environment Commission;
GEF NCSA report https://www.thegef.org/sites/default/files/ncsa-documents/Bhutan_final_report.pdf); the day (17 December) is the
same in every option and was not confirmed separately (FLAGGED for an expert). MCQ 28 - Article 5 of the Constitution of
Bhutan (2008) is 'Environment'.
Facts for model answers: Water Regulation 2014 default environmental flow of 30% of the lean-season flow when the EIA does not
set one (checked in World Bank/ ADB documents, an expert should check the current rule text); FAO, Non-Wood Forest Products of
Bhutan (RAP 1996/6), https://openknowledge.fao.org/server/api/core/bitstreams/9aee99e4-da1c-4d87-91d7-db003c4a968f/content ;
Forest and Nature Conservation Rules and Regulations of Bhutan 2017 (definition of non-wood forest produce).
Fixes: MCQ 17 'A scientists states' -> 'A scientist states'; MCQ 19 'modified form' -> 'a modified form'; MCQ 24 '49, 672' ->
'49,672'; MCQ 26 'also called as' -> 'also called'. MCQs 4 (global warming = climate change) and 14 (no greenhouse gases: too
cold for complex life) are loosely worded but have one intended answer: kept.
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2018, batch 1"
GROUP_TAG = "envsci2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Environmental Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"

MCQ = r"""[
{
"n": 1,
"stem": "The Biosphere consists of",
"opts": [
"Lakes",
"Soils",
"Solid sediments",
"All of the above"
]
},
{
"n": 2,
"stem": "The set of ecosystems is called a",
"opts": [
"Biome",
"Climate",
"Subsystem",
"Structure"
]
},
{
"n": 3,
"stem": "Biotic Environment includes",
"opts": [
"Producers",
"Consumers",
"Decomposers",
"All of the above"
]
},
{
"n": 4,
"stem": "Global warming is also referred to as",
"opts": [
"Climate change",
"Ecological change",
"Atmospheric change",
"None of the above"
]
},
{
"n": 5,
"stem": "Which of the following is not a greenhouse gas?",
"opts": [
"Carbon dioxide",
"Methane",
"Nitrous oxide",
"Carbon monoxide"
]
},
{
"n": 6,
"stem": "As you go down into a well, your weight",
"opts": [
"increases slightly.",
"decreases slightly.",
"remains exactly the same.",
"None of the above."
]
},
{
"n": 7,
"stem": "The ingredient that makes a plastic biodegradable is",
"opts": [
"Vegetable oil",
"Petroleum",
"Cornstarch",
"Leather"
]
},
{
"n": 8,
"stem": "If a metal can be drawn into wires relatively easily, it is called",
"opts": [
"Malleable",
"Ductile",
"Extractive",
"Tactile"
]
},
{
"n": 9,
"stem": "The word atom is from a Greek word meaning",
"opts": [
"Small",
"Indivisible",
"Unseen",
"Visible"
]
},
{
"n": 10,
"stem": "Nitrous oxide, commonly called laughing gas, has been a matter of concern to environmentalists because",
"opts": [
"it is thought to cause cancer at low concentration.",
"it produces photochemical smog.",
"it is a greenhouse gas.",
"None of the above"
]
},
{
"n": 11,
"stem": "Ozone in the upper atmosphere is produced from",
"opts": [
"Lightning",
"Photochemical reaction",
"Electrical appliance on Earth",
"Model fractals"
]
},
{
"n": 12,
"stem": "What is essential in an Environmental Impact Assessment?",
"opts": [
"That it allows decision makers to assess a project's impact in all its phases.",
"That it allows the public and other stakeholders to present their views and input on the planned development.",
"That it contributes to and improve the project design, so that environmental as well as socioeconomic measures are core parts of it.",
"All of the above."
]
},
{
"n": 13,
"stem": "At a constant pressure, hot air _______________than cold air.",
"opts": [
"is more dense.",
"is less dense.",
"has more vapour.",
"has less vapour."
]
},
{
"n": 14,
"stem": "If Earth had no greenhouse gases, the planet would be ________________",
"opts": [
"too hot to support life.",
"cooler but still able to support life.",
"too cold to support complex life.",
"it depends on the species of aerosol in the GHG-Free atmosphere."
]
},
{
"n": 15,
"stem": "In some regions, the combination of acid rain and smog damage forests that is worse than the impact of either acid rain or smog on its own. This is an example of",
"opts": [
"Specificity",
"Acute toxicity",
"Chronic toxicity",
"Synergistic action"
]
},
{
"n": 16,
"stem": "Which of the following best accounts for mercury's significant harm to the environment?",
"opts": [
"Persistence",
"Degradability",
"Specificity",
"Synergism"
]
},
{
"n": 17,
"stem": "A scientists states that the sewerage outlet project must be ecologically sustainable. This means that the project must",
"opts": [
"meet the needs of the current population without compromising the needs of the future generations.",
"not affect the ecology of the nearby streams in any way.",
"take into account the particular ecology of the nearby area.",
"maintain the biodiversity of the nearby water bodies."
]
},
{
"n": 18,
"stem": "Carrot is orange in colour because",
"opts": [
"it grows in the soil.",
"it is not exposed to sunlight.",
"it contains carotene.",
"the entire plant is orange in colour."
]
},
{
"n": 19,
"stem": "Potato is modified form (outgrowth) of",
"opts": [
"Root",
"Stem",
"Fruit",
"Leaf"
]
},
{
"n": 20,
"stem": "Most of the red, blue and purple colours of plants are due to pigment called",
"opts": [
"Anthocyanin",
"Carotene",
"Chlorophyll",
"Xanthophylls"
]
},
{
"n": 21,
"stem": "As per the National Integrated Water Resources Management Plan of Bhutan 2016, there are _______ major hydrological basins in the country.",
"opts": [
"one",
"three",
"five",
"seven"
]
},
{
"n": 22,
"stem": "Which of the following is not a direct pressure affecting Biodiversity in Bhutan?",
"opts": [
"Natural habitat loss",
"Land use conversion",
"Forest fire",
"Climate change"
]
},
{
"n": 23,
"stem": "Which is not a critically threatened mammal species found in Bhutan?",
"opts": [
"Sus Salvanius (Pygmy Hog)",
"Gyps bengalensis (White-rumped Vulture)",
"Ardea insignis (White-bellied Heron)",
"Aquila heliaca (Eastern Imperial Eagle)"
]
},
{
"n": 24,
"stem": "At Kuenselphodrang in Thimphu, 100 volunteers planted 49, 672 saplings in one hour establishing a new Guinness World Record for tree planting on",
"opts": [
"2 June 2015",
"2 June 2016",
"5 June 2015",
"5 June 2016"
]
},
{
"n": 25,
"stem": "Bhutan launched The Middle Path: National Environment Strategy, as a balanced approach to socio-economic development on",
"opts": [
"17 December 1996",
"17 December 1997",
"17 December 1998",
"17 December 1999"
]
},
{
"n": 26,
"stem": "The primary consumers are also called as",
"opts": [
"Herbivores",
"Carnivores",
"Enzymes",
"None of the above"
]
},
{
"n": 27,
"stem": "Favorable morphological and physiological response to a change in environment is called",
"opts": [
"Preadaptation",
"Ecotyping",
"Formation of ecophenes",
"Acclimatization"
]
},
{
"n": 28,
"stem": "The ____________ of the Constitution of the Kingdom of Bhutan 2008 is on environment.",
"opts": [
"Article 3",
"Article 5",
"Article 7",
"Article 11"
]
},
{
"n": 29,
"stem": "Plants adapted to open, sunny habitats are",
"opts": [
"Sciophytes",
"Heliophytes",
"Mesophytes",
"Epiphytes"
]
},
{
"n": 30,
"stem": "Which one is nature's cleaner?",
"opts": [
"Consumers",
"Producers",
"Decomposers and Scavengers",
"None of the above"
]
}
]"""
FIX = {17: {"stem": "A scientist states that the sewerage outlet project must be ecologically sustainable. This means that the project must"},
       19: {"stem": "Potato is a modified form (outgrowth) of"},
       24: {"stem": "At Kuenselphodrang in Thimphu, 100 volunteers planted 49,672 saplings in one hour, establishing a new Guinness World Record for tree planting on"},
       26: {"stem": "The primary consumers are also called"}}
KEY = {
    1: ("d", "The biosphere is the zone of life on Earth and includes water bodies such as lakes, soils and sediments."),
    2: ("a", "A biome is a large set of similar ecosystems, such as tropical rainforest, grassland or tundra."),
    3: ("d", "The biotic environment is all living things: producers, consumers and decomposers."),
    4: ("a", "Global warming (the rise in average temperature) is the best-known part of climate change."),
    5: ("d", "Carbon dioxide, methane and nitrous oxide are major greenhouse gases; carbon monoxide is a pollutant but not a main greenhouse gas."),
    7: ("c", "Bioplastics made from cornstarch (starch-based plastics) are biodegradable; petroleum plastics are not."),
    8: ("b", "Ductility is the ability of a metal to be drawn into wires; malleability is the ability to be beaten into sheets."),
    9: ("b", "Atom comes from the Greek 'atomos', meaning indivisible."),
    10: ("c", "Nitrous oxide (N₂O) is a long-lived greenhouse gas, about 270-300 times stronger than CO₂ per molecule."),
    11: ("b", "Stratospheric ozone is formed when UV light splits O₂ and the atoms combine with other O₂ molecules (photochemical reactions)."),
    12: ("d", "A good EIA assesses all project phases, lets the public give views, and improves project design: all three are essential."),
    13: ("b", "Warm air expands, so at the same pressure it is less dense than cold air; this is why warm air rises."),
    14: ("c", "Without greenhouse gases the average surface temperature would be about -18 °C instead of about +15 °C, too cold for complex life."),
    15: ("d", "When the combined effect of two agents is greater than the sum of their separate effects it is synergism."),
    16: ("a", "Mercury is persistent: it does not break down and builds up in the food chain (bioaccumulation and biomagnification)."),
    17: ("a", "Sustainability is defined as meeting present needs without compromising the ability of future generations to meet theirs (Brundtland, 1987)."),
    18: ("c", "Carrots are orange because of the pigment carotene (beta-carotene)."),
    19: ("b", "A potato is a stem tuber: a swollen underground stem with buds ('eyes')."),
    20: ("a", "Anthocyanins give most red, blue and purple colours in flowers, fruits and leaves."),
    21: ("c", "The 2016 National Integrated Water Resources Management Plan groups Bhutan's rivers into five river basins: Amochhu, Wangchhu, Punatsangchhu, Mangdechhu and Drangmechhu."),
    24: ("a", "The record of 49,672 saplings in one hour was set at Kuenselphodrang on 2 June 2015."),
    25: ("c", "The Middle Path: National Environment Strategy for Bhutan was launched in 1998."),
    26: ("a", "Primary consumers eat producers (plants), so they are herbivores."),
    27: ("d", "Acclimatization is the reversible adjustment of an individual organism to changes in its environment."),
    28: ("b", "Article 5 of the Constitution of the Kingdom of Bhutan (2008) is titled 'Environment'."),
    29: ("b", "Heliophytes (sun plants) grow in open, sunny places; sciophytes are shade plants."),
    30: ("c", "Decomposers and scavengers break down dead matter and return nutrients to the soil, cleaning up the environment."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Rain is usually called acid rain when its pH is lower than about",
            ["7.0", "6.5", "5.6", "8.2"], "c",
            "Clean rain is slightly acidic (pH about 5.6) because of dissolved carbon dioxide; sulphur and nitrogen oxides lower it further to give acid rain."),
    new_mcq(2, T, "Enrichment of a lake with nutrients such as nitrates and phosphates, which causes heavy algal growth and oxygen loss, is called",
            ["Eutrophication", "Biomagnification", "Salinisation", "Sedimentation"], "a",
            "Nutrient enrichment (eutrophication) causes algal blooms; when the algae die, their decay uses up dissolved oxygen and fish die."),
    new_mcq(3, T, "Which of the following birds of Bhutan's river valleys is listed by the IUCN as Critically Endangered?",
            ["Black-necked Crane", "White-bellied Heron", "Himalayan Monal", "Great Hornbill"], "b",
            "The White-bellied Heron (Ardea insignis) is Critically Endangered, with only a small world population, mostly in Bhutan; the other three birds are of lower concern."),
    saq(1, T, "What is minimum environmental flow? (5 marks)",
        [("Definition: the minimum quantity (and quality) of water that must be left in a river or stream, instead of being diverted or stored, to keep the aquatic ecosystem and downstream uses healthy (also called e-flow or ecological flow)", 1.5),
         ("Purpose: protects fish and other aquatic life, riparian vegetation, water quality (dilution of pollution), channel and groundwater recharge; keeps water for downstream drinking, irrigation, fishing, religious and cultural uses", 1.5),
         ("Applied mainly to hydropower dams, diversions and irrigation/ water supply intakes, especially in the dry (lean) season in the dewatered stretch below the dam or intake", 1),
         ("Bhutan: set under the Water Act 2011 and Water Regulation 2014 - the EIA should recommend the flow, with a default minimum of about 30% of the lean-season flow if it does not; monitored and enforced by NEC and the regulator", 1)],
        "Minimum environmental flow (also called environmental flow, e-flow or ecological flow) is the smallest amount of water that must be left flowing in a river or stream, and not diverted or stored, so that the river ecosystem and the people who depend on it are not harmed. It keeps enough water in the channel for fish and other aquatic life to live and breed, supports plants along the banks, dilutes pollutants, keeps the river channel and groundwater recharge working, and leaves water for downstream drinking, irrigation, fishing and cultural or religious uses. It matters most where water is taken out of the river - for hydropower dams and diversions, irrigation channels and drinking-water intakes - and most in the dry (lean) season, when the stretch below the dam or intake could otherwise be left almost dry. In Bhutan the Water Act 2011 and the Water Regulation 2014 require a minimum environmental flow to be released; it should be recommended in the project's environmental impact assessment, and the regulation gives a default of about 30% of the lean-season flow when the assessment does not set one. The National Environment Commission and the regulator check that it is released."),
    saq(2, T, "People in the villages in Bhutan are claiming that the water sources are drying up. What is your view? (5 marks)",
        [("Agree that the problem is real and widely reported (springs, streams, ponds and lakes drying or flowing less, in many dzongkhags); needs measurement and inventory of sources", 1),
         ("Natural/ climatic causes: changing rainfall pattern (shorter, heavier monsoon, less winter snow and rain), higher temperature and evaporation, glacier retreat, earthquakes changing groundwater paths", 1.5),
         ("Human causes: deforestation and forest fire, overgrazing and land-use change reducing infiltration and recharge, road construction and landslides cutting springs, increasing demand from population growth, irrigation and urban growth, over-extraction, poor catchment protection", 1.5),
         ("Solutions: protect and plant the catchment (springshed management), recharge ponds and trenches, rainwater harvesting and storage tanks, efficient irrigation and drip, reduce leakage, water-user groups and watershed management plans, monitoring, climate adaptation", 1)],
        "My view is that the villagers' claim should be taken seriously: many springs, streams and ponds in Bhutan are reported to be drying up or giving less water, especially in the dry season, although the evidence is still limited and the causes differ from place to place, so each source must be inventoried and studied. Natural causes include a changing rainfall pattern (more rain in a few heavy storms and less in the winter and spring months, so less water soaks into the ground), warmer weather and more evaporation, shrinking glaciers and snow, and earthquakes or landslides that change underground flow. Human causes include deforestation, forest fires, overgrazing and the change of forest and wetlands into farms, roads and buildings, which reduce the recharge of groundwater; road construction and landslides that cut off springs; and a rising demand for drinking water, irrigation and industry as the population and towns grow, together with leakage and waste. Climate change is probably making things worse but cannot be blamed for every case. The answer is to protect and manage the whole recharge area (the springshed or watershed): protect and replant forest, control grazing and fire, build recharge ponds and trenches, harvest rainwater, use water efficiently, reduce leaks, involve the community through water-user groups and watershed management plans, and monitor the flow of important sources so that action can be taken early."),
    saq(3, T, "Should vehicle owners pay more in taxes as a result of the environmental pollution caused? Please provide your views. (5 marks)",
        [("Position stated clearly (yes, with conditions) with the polluter pays principle: vehicles cause air pollution (CO, NOx, particulates, HC), greenhouse gas emissions, noise, congestion and accidents, and the costs fall on the public and health system", 1.5),
         ("Supporting arguments: taxes can discourage excessive vehicle use and ownership, favour small, efficient and electric vehicles (tax by engine size, emissions, age), and raise funds for public transport, roads, emission testing, pollution control and green projects", 1.5),
         ("Counter-arguments/ concerns: burden on low-income people, businesses and rural users who need vehicles; imported fuel and vehicle costs; taxes alone do not cut pollution if alternatives are lacking", 1),
         ("Balanced view: tax linked to pollution (emission-based), exemptions/ incentives for electric vehicles and public transport, earmark revenue (e.g. Bhutan's green tax and revenue for environment), together with emission standards, testing, fuel quality and better public transport", 1)],
        "My view is that vehicle owners should pay for the pollution their vehicles cause, but the tax must be fair and well designed. The reason is the polluter-pays principle: vehicles release carbon monoxide, nitrogen oxides, hydrocarbons, fine particles and carbon dioxide, and they cause noise, congestion and accidents. These costs are borne by the whole public, through ill health, damage to the environment and climate change, so those who cause them should contribute. A tax on vehicles and fuel can reduce unnecessary driving, encourage people to buy smaller, more efficient and electric vehicles, and raise money for public transport, emission testing, better roads and environmental programmes. Bhutan, which has a goal to remain carbon neutral and has had a rapid rise in vehicles in towns such as Thimphu, already uses taxes, such as a green tax and higher duty on large engines, for this reason. However, there are limits: a higher tax can hurt poor families, farmers and small businesses that need vehicles, and it will not reduce pollution unless people have alternatives such as buses, taxis and electric vehicles. The best approach is therefore a tax linked to the real pollution (engine size, emission level and age of the vehicle), lower tax or exemptions for electric vehicles and public transport, use of the revenue for the environment, and, along with the tax, emission standards and testing, good fuel quality and better public transport."),
    saq(4, T, "Mention some non-wood forest produce found in Bhutan. (5 marks)",
        [("Meaning: non-wood forest produce (NWFP) is any useful product from the forest other than timber and firewood, collected for food, medicine, fibre or sale", 1),
         ("Food: wild mushrooms (matsutake, morels, chanterelles), wild vegetables (ferns - nakey, bamboo shoots, wild asparagus), fruits, nuts, honey, wild edible roots and tubers (yams)", 1.5),
         ("Medicinal and aromatic plants: Cordyceps (yartsa gunbu), Picrorhiza (hon-len), Swertia, Rheum, Aconitum, Nardostachys (spikenard), lemongrass oil, Artemisia, incense plants (juniper, Daphne for incense sticks)", 1.5),
         ("Fibres and materials: bamboo and cane, Daphne/ Edgeworthia bark for Deshing paper, broom grass, fodder and leaf litter, resin, lac, natural dyes, thatch grass, leaves for plates, ornamental orchids", 1)],
        "Non-wood forest produce (NWFP) means all useful products of the forest other than timber, such as food, medicines, fibres and materials, which are collected for home use or sale and are an important source of income and food for rural people in Bhutan. Examples are: (1) Food - wild mushrooms such as matsutake, morels and chanterelles; wild vegetables such as ferns (nakey), bamboo shoots and wild yams; fruits, nuts and wild honey. (2) Medicinal and aromatic plants - Cordyceps (yartsa gunbu), Picrorhiza (hon-len), Swertia, Rheum (rhubarb), Aconitum, Nardostachys (spikenard), Artemisia, and plants used for incense; lemongrass is grown and distilled for oil. (3) Fibres and craft materials - bamboo and cane for baskets, mats and furniture; the bark of Daphne and Edgeworthia (Deshing) for traditional paper; broom grass and thatch grass; natural dyes such as indigo and madder. (4) Other produce - resin, lac, fodder and leaf litter, leaves used as plates, and orchids and other ornamental plants. These products are collected under permits (NWFP is managed under the Forest and Nature Conservation Rules and Regulations) and need sustainable harvest and community management so that the plants are not over-collected."),
]

C1 = ("Bhutan is a small landlocked country and is part of the Eastern Himalayan region which contains parts of three global biodiversity hotspots, 60 ecoregions, 330 Important Bird Areas, 53 Important Plant Areas, and a large number of wetlands including 29 Ramsar sites. Despite its size, it is very rich in biodiversity. As a candidate, who has studied about the environment, answer the following:")
Q += case("envsci2018", 1, T, C1, items=[
    ("1. What is biodiversity?", 5,
     [("Definition: the variety of all living things on Earth - plants, animals, fungi and microorganisms - and the ecosystems they form (Convention on Biological Diversity)", 2),
      ("Three levels: genetic diversity (variation within a species), species diversity (number and variety of species) and ecosystem diversity (variety of habitats and ecological processes)", 2),
      ("Short example from Bhutan: alpine meadows to subtropical forests, rich in species within a small area", 1)],
     "Biodiversity, or biological diversity, is the variety of all life on Earth: all plants, animals, fungi and microorganisms, the genes they carry and the ecosystems they form. It is usually described at three levels. Genetic diversity is the variation of genes within a species, for example the many varieties of rice, maize or potato grown by farmers, or the differences between populations of one wild species; it allows a species to adapt to change. Species diversity is the number and variety of species in an area, for example the many kinds of birds, orchids, rhododendrons and mammals. Ecosystem diversity is the variety of habitats, communities and ecological processes, such as forests, wetlands, alpine meadows and agricultural land. Bhutan is rich in all three: within a small area the land rises from subtropical lowlands to alpine peaks over 7,000 m, so very different ecosystems and many species are found close together."),
    ("2. What are the two main types of biodiversity conservation practiced in the country? Substantiate your answers with examples.", 10,
     [("Name the two types: in-situ conservation (conserving species in their natural habitat) and ex-situ conservation (outside the natural habitat)", 2),
      ("In-situ explained (what and why: keeps ecological processes and evolution, protects whole ecosystems) with Bhutan examples: protected areas system (national parks such as Jigme Dorji, Royal Manas; wildlife sanctuaries such as Bumdeling, Phibsoo; strict nature reserve), biological corridors connecting them, Ramsar wetlands (Phobjikha, Bumdeling, Khotokha), community forests and conservation of crop genetic resources on farm", 4),
      ("Ex-situ explained with Bhutan examples: botanical gardens and parks (Royal Botanical Park at Lamperi, National Botanical Garden at Serbithang), National Gene Bank/ seed storage of crop varieties, animal facilities such as the Motithang Takin Preserve and the care of injured Black-necked Cranes (rescue and rehabilitation), field gene banks and nurseries", 3),
      ("Comparison/ complementarity: in-situ is the preferred main approach, ex-situ supports it for threatened species and research; supported by laws (Forest and Nature Conservation Act 1995, Biodiversity Act 2003)", 1)],
     "The two main types of biodiversity conservation are in-situ and ex-situ conservation.\nIn-situ conservation means protecting species in their natural habitat, so that the whole ecosystem and its ecological and evolutionary processes are kept. It is the main approach in Bhutan. (i) Protected areas: Bhutan has set aside more than half of its land as protected areas and biological corridors - national parks such as Jigme Dorji, Royal Manas, Jigme Singye Wangchuck and Wangchuck Centennial, wildlife sanctuaries such as Bumdeling, Phibsoo and Sakteng, and the Jigme Khesar Strict Nature Reserve - joined by biological corridors so that animals such as tigers and elephants can move between them. (ii) Wetlands of international importance (Ramsar sites) such as Phobjikha, Bumdeling and Khotokha protect habitat for the Black-necked Crane. (iii) Community forests and sustainable forest management outside protected areas, and the on-farm conservation of local crop varieties.\nEx-situ conservation means conserving species outside their natural habitat. In Bhutan examples are botanical gardens and parks such as the National Botanical Garden at Serbithang and the Royal Botanical Park at Lamperi, the National Gene Bank and seed stores of the agriculture sector that keep local crop and fodder varieties, nurseries, and animal facilities such as the Motithang Takin Preserve and the rescue and rehabilitation of injured Black-necked Cranes.\nIn-situ conservation is preferred because it protects whole ecosystems, but ex-situ methods are useful for threatened species, research, education and as a back-up. Both are supported by Bhutan's Constitution (60% forest cover to be kept), the Forest and Nature Conservation Act 1995 and the Biodiversity Act of Bhutan 2003."),
    ("3. List threats to biodiversity in the county and explain each one of them.", 20,
     [("Habitat loss, fragmentation and degradation (infrastructure such as roads, hydropower, mining, urban growth; agriculture expansion; logging) explained", 4),
      ("Human-wildlife conflict and illegal activities: crop and livestock damage leading to retaliation, poaching and illegal wildlife trade, illegal collection of NWFP and timber, overharvesting", 4),
      ("Forest fire and overgrazing/ unsustainable resource use (firewood, fodder, leaf litter, grazing in forests, unmanaged tourism) explained", 4),
      ("Invasive alien species (e.g. Lantana, Parthenium, Mikania) and pollution (pesticides, waste, water pollution) explained", 4),
      ("Climate change (shifting habitats, glacier melt, GLOFs, extreme events) and also loss of traditional knowledge/ crop varieties, with a conclusion on the need for action", 4)],
     "The main threats to biodiversity in Bhutan are as follows.\n(i) Habitat loss, fragmentation and degradation - the most serious threat. Roads, hydropower projects, mines, transmission lines, new settlements and expansion of farmland clear or divide forests and wetlands, so animals lose food and shelter and small isolated populations become weak and prone to extinction.\n(ii) Human-wildlife conflict and illegal hunting - wild boar, bears, elephants and monkeys damage crops and kill livestock, and the farmers may retaliate; tigers, leopards, musk deer and other animals are also poached and traded illegally for skins, bones, musk and other parts; this may drive rare species down.\n(iii) Unsustainable use of resources - over-collection of timber, firewood, fodder, leaf litter and medicinal plants and mushrooms, and overgrazing in forests and alpine meadows, damage regeneration and reduce plants and animal food.\n(iv) Forest fires - mostly human-caused in the dry season, they destroy habitat, soil and seedlings and favour weeds.\n(v) Invasive alien species - plants such as Lantana camara, Parthenium and Mikania micrantha spread fast, replace native plants and change habitats and farmland.\n(vi) Pollution - pesticides and fertilisers, solid waste, sewage and industrial effluents harm aquatic life, birds and soil organisms.\n(vii) Climate change - rising temperature moves species upslope, changes flowering and migration, melts glaciers (with risk of glacial lake outburst floods), and increases drought and extreme rain, so species with narrow ranges, especially at high altitude, are at risk.\n(viii) Loss of traditional knowledge and local crop varieties, as farmers shift to a few improved varieties, reduces genetic diversity.\nThese threats act together, so conservation needs protected areas, corridors, laws and enforcement, community participation, fire control, invasive species management, climate adaptation and public awareness."),
    ("4. Discuss about the values of biodiversity.", 15,
     [("Direct use (consumptive and productive) values: food, medicine, timber and fuelwood, fibre, fodder, genetic resources for crops and livestock breeding, income from NWFP", 4),
      ("Indirect use (ecological) values: ecosystem services - pollination, soil formation and fertility, water supply and purification, flood and erosion control, climate regulation and carbon storage, nutrient cycling, pest control", 4),
      ("Social, cultural, spiritual and aesthetic values: religious beliefs and sacred forests/ mountains/ lakes, traditions, art, recreation, tourism (with Bhutan examples such as the Black-necked Crane festival)", 4),
      ("Option, existence and bequest values and ethical reasons: keep for the future, right of species to exist, scientific research and education; conclusion on need to conserve", 3)],
     "Biodiversity has many values, which can be grouped as follows.\n(i) Direct use values - people use biodiversity directly: for food (crops, livestock, fish, wild vegetables, fruits and mushrooms), medicines (most traditional medicines in Bhutan come from plants), timber, firewood and building materials, fibres, fodder and genetic material for improving crops and livestock. Forest products and tourism provide income and jobs for rural people.\n(ii) Indirect use values (ecosystem services) - biodiversity keeps ecosystems working: insects and other animals pollinate crops; forests protect watersheds, regulate water flow, purify water and reduce floods, landslides and erosion; soil organisms keep the soil fertile; forests and wetlands store carbon and regulate the climate; and natural enemies keep pests in check. Bhutan's hydropower, agriculture and drinking water depend on these services.\n(iii) Social, cultural, spiritual and aesthetic values - many species, forests, mountains and lakes are sacred or part of the traditions and Buddhist beliefs of Bhutan (for example the Black-necked Crane, the national animal takin and the national flower blue poppy); biodiversity inspires art, festivals, recreation and attracts tourists.\n(iv) Option, existence and bequest values - species may give unknown future benefits such as new medicines or crops (option value); many people value species simply because they exist (existence value); and we have a duty to leave a rich natural heritage to future generations (bequest value). There is also an ethical view that every species has a right to exist.\nBecause these values are so important and cannot easily be replaced, Bhutan has made conservation a national policy."),
])

C2 = ("Bhutan is known to the outside world to have a pristine environment. Bhutan has about 71% of its land cover under forests. However, with recent economic development, the quality of environment is degrading which will ultimately have an impact on human health. Please answer the following questions:")
Q += case("envsci2018", 2, T, C2, items=[
    ("1. What is environmental pollution?", 5,
     [("Definition: the addition of harmful substances or energy (pollutants) to air, water or soil, in amounts that harm living things, human health, materials or the environment", 2),
      ("Pollutants: natural (volcanic ash, dust) or human-made; types of pollutant - solid, liquid, gas, heat, sound, radiation; primary and secondary pollutants; biodegradable and non-biodegradable", 2),
      ("Source and effect: mostly from human activities (industry, vehicles, agriculture, waste) and they upset the natural balance; short example", 1)],
     "Environmental pollution is the introduction of harmful substances or forms of energy (pollutants) into the air, water or soil, or the environment in general, in quantities or for a time that harm human health, plants and animals, materials or the natural balance of ecosystems. Pollutants may come from natural sources, such as volcanic ash or dust storms, but the serious problems come from human activities - burning fuels, industry, transport, mining, farming with chemicals, construction and the production of waste. They may be solids, liquids or gases, or forms of energy such as noise, heat and radiation. Primary pollutants (such as carbon monoxide or smoke) are released directly, while secondary pollutants (such as ground-level ozone or acid rain) form from reactions in the environment; non-biodegradable pollutants such as plastics, DDT and heavy metals stay for a long time. For example, smoke from vehicles and open burning of waste in a town pollutes the air and causes breathing problems."),
    ("2. What are the types, causes, and effects of pollution", 25,
     [("Air pollution: causes (vehicle exhaust, industry/ cement and ferro-alloy plants, burning of fuelwood, waste and forest fires, dust from construction and roads) and effects (respiratory and heart diseases, smog, acid rain, ozone depletion, global warming)", 6),
      ("Water pollution: causes (sewage and domestic waste, industrial effluents, agricultural run-off with pesticides and fertilisers, solid waste dumping, mining) and effects (water-borne diseases such as diarrhoea and typhoid, eutrophication, death of aquatic life, bioaccumulation, loss of drinking water)", 6),
      ("Soil/ land pollution and solid waste: causes (chemicals, plastics, mining waste, landfills, improper disposal) and effects (loss of fertility, toxic crops, groundwater contamination, spread of disease, loss of land)", 5),
      ("Noise pollution: causes (traffic, horns, construction, industry, loudspeakers) and effects (hearing loss, stress, sleeplessness, high blood pressure, loss of concentration)", 4),
      ("Other types: thermal, radioactive and light pollution (and plastic/ microplastic pollution) with causes and effects in brief; effects on ecosystem and economy", 4)],
     "The main types of pollution, with their causes and effects, are as follows.\n(i) Air pollution - Causes: smoke and gases from vehicles, factories (cement, ferro-silicon, calcium carbide), burning of firewood, kerosene and plastic, open burning of waste, forest fires, dust from roads and construction, and use of aerosols and refrigerants. Effects: breathing problems, asthma, bronchitis, heart disease and lung cancer; eye irritation; smog; acid rain, which damages forests, water bodies and buildings; ozone depletion by CFCs; and climate change through greenhouse gases.\n(ii) Water pollution - Causes: untreated sewage and household waste, industrial effluents, run-off of fertilisers and pesticides from farms, dumping of solid waste in rivers, oil spills, and mining. Effects: water-borne diseases (diarrhoea, dysentery, typhoid, hepatitis), eutrophication and loss of oxygen, death of fish and other aquatic life, entry of toxic chemicals and heavy metals into the food chain (bioaccumulation), and loss of safe drinking water.\n(iii) Soil and land pollution (including solid waste) - Causes: excess chemical fertilisers and pesticides, plastics and other waste, mining and industrial waste, landfill leachate. Effects: loss of fertility and soil organisms, toxic substances in crops, contamination of groundwater, bad smell and breeding of flies and rats that spread disease, and loss of land.\n(iv) Noise pollution - Causes: traffic and horns, construction, machines and industry, loudspeakers and events. Effects: hearing loss, stress, headache, sleep loss, high blood pressure and poor concentration, also disturbance to wildlife.\n(v) Others - thermal pollution (hot water discharge reducing oxygen in rivers), radioactive pollution from nuclear accidents or waste, light pollution which disturbs sleep and animals, and plastic and microplastic pollution that harms animals and persists in the environment.\nIn Bhutan, vehicles and urban growth, cement and other industries, open burning, increasing waste and sewage in towns are the main sources and may affect both health and the country's clean image."),
    ("3. Suggest some solutions to pollution problems", 10,
     [("Prevention at source and cleaner production: reduce, reuse, recycle (3R), cleaner technologies, energy efficiency, renewable energy, organic and integrated pest management", 3),
      ("Technical control measures: emission standards and testing of vehicles, fuel quality, public transport and electric vehicles, pollution control devices (scrubbers, filters), sewage and wastewater treatment plants, proper landfills and waste segregation/ composting, noise barriers and limits", 3),
      ("Laws, policies and enforcement: Environmental Assessment Act 2000, Waste Prevention and Management Act 2009, Air and Water Acts and regulations, polluter pays, plastic bag ban, environmental clearance and monitoring by NEC", 2),
      ("Education, awareness and participation: school and community programmes, clean-up campaigns, green planning and tree planting, international cooperation", 2)],
     "Solutions to pollution problems should work at several levels.\n(i) Prevention at source - the best solution is not to create pollution: practise the 3Rs (reduce, reuse, recycle), use cleaner production methods, save energy, shift to renewable energy such as hydropower and solar, use organic manure and integrated pest management in farming, and avoid single-use plastic.\n(ii) Technical control measures - set and check emission standards for vehicles and industries, improve fuel quality, promote public transport, cycling, walking and electric vehicles; install filters, scrubbers and electrostatic precipitators on chimneys; build sewage and wastewater treatment plants; segregate waste at source, compost organic waste and use sanitary landfills; plant trees and use noise barriers and limits on horns and loudspeakers.\n(iii) Laws and enforcement - the laws such as the Environmental Assessment Act 2000, the Waste Prevention and Management Act 2009, the Water Act and the Air Act, with the polluter-pays principle, environmental clearance, regular monitoring and penalties, administered by the National Environment Commission and the local governments.\n(iv) Education and participation - awareness programmes in schools, institutions and communities, clean-up campaigns, and cooperation with other countries on trans-boundary pollution and climate change."),
    ("4. Provide your views on global Environmental Pollution Trends", 10,
     [("Overall trend: global pollution has grown with population, industrialisation, urbanisation, energy use, and consumption; CO2 and other greenhouse gases at record levels; plastic and chemical use increasing", 3),
      ("Regional differences: air quality improved in many developed countries through regulation (e.g. lead removal, CFC phase-out, acid rain control), but rapidly developing countries, especially in South Asia and Africa, have severe air and water pollution; health burden (millions of premature deaths a year from air pollution)", 3),
      ("Emerging concerns: plastic and microplastics in oceans, e-waste, chemicals and heavy metals, pharmaceuticals, climate change; trans-boundary pollution", 2),
      ("Own view/ way forward: success of international treaties (Montreal Protocol) shows action works; need for clean energy, circular economy, strict standards, cooperation and individual responsibility; small countries like Bhutan should keep their environment clean", 2)],
     "My view is that global pollution is still growing in many areas, though there are also successes. With a rising population, rapid industrialisation and urbanisation, and higher consumption of energy and goods, more pollutants are released: the concentration of carbon dioxide and other greenhouse gases is at record levels and the climate is warming; millions of tonnes of plastic waste enter rivers and oceans every year; and use of chemicals, e-waste and pesticides keeps rising. The trends differ by region. Many developed countries have improved their air and water through regulation - lead was removed from petrol, sulphur emissions and acid rain were reduced, and the Montreal Protocol is healing the ozone layer - but many fast-growing countries, especially in South Asia and parts of Africa, still have severe air pollution in cities and polluted rivers, and air pollution is estimated to cause millions of early deaths each year. New concerns include microplastics, e-waste, persistent chemicals, drugs and antibiotics in water, and the pollution that crosses borders, such as smog from burning of crop residue. The success of the ozone treaty shows that pollution can be reversed when countries cooperate. Therefore the world must move to clean energy, a circular economy with less waste, stronger standards and monitoring, and the polluter-pays principle, and each person must also reduce, reuse and recycle. Bhutan, which is a small country with a pristine environment, is affected by global pollution (for example, smoke and black carbon on glaciers and climate change) and should keep its own pollution low and support global action."),
])
PATTERN = STANDARD
