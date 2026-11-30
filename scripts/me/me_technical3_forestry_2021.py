"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2024 Forestry paper (the latest), so it is ADDED to the pattern. Marks already match the
latest layout (30 MCQ, 4 short answers x 5, Case I or II x 50; Case I 15 + 15 + 10 + 10, Case II 10 + 20 + 10 + 10 as
printed). No re-layout needed. Short answers 1-3 printed no part marks (single 5-mark questions); short answer 4
("Define the following") shown as 2.5 + 2.5. No figures in this paper.
Fixed: spelling in MCQs 11 ('losing'), 21 ('Ramsar'), 28 (Alnus nepalensis, Castanopsis tribuloides, Altingia excelsa).
Repeats of questions already live for Forestry (not loaded again; 2021 to be recorded as an appearance; not padded):
MCQ 13 (ecological footprint = 2023 MCQ 13), 15 (biosphere = 2024 MCQ 2), 24 (why DBH is measured = 2023 MCQ 15),
26 (bark source of traditional paper = 2024 MCQ 12), 27 (deciduous oak = 2022 MCQ 6), 29 (drought-resistant conifer =
2023 MCQ 6). So this paper loads 24 MCQs.
Replaced by new MCQs (marked new): 10 (enabling factor of the bark beetle outbreak - 'strict regulation' and 'rugged
terrain' both defensible), 12 (pH 0.7 is a misprint; no option fits the data), 14 (teak and Cryptomeria are both
exotics planted in Bhutan - the same flaw as 2024 MCQ 29), 16 (per capita water figure 'more than 100,000 m3' conflicts
with the 94,000 in the 2024 paper; key depends on Bhutan data), 17 (no option matches the FAO-type forest definition
(0.5 ha, trees over 5 m, canopy cover over 10%) that the NFI is understood to use; not confirmable), 18 ('most valuable NWFP' - none of the options; cordyceps is not
listed), 25 (reasons for phasing out tseri - no single defensible option, as in 2022 MCQ 29).
Flagged for an expert: Case II Q4 (names of Bhutan's pilot PES schemes - only Yakpugang, Mongar, is given).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2021, batch 1"
GROUP_TAG = "forestry2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
ADDS_TO_PAPER = True  # 2024 is the latest Forestry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Forestry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

MCQ = r"""[
{
"n": 1,
"stem": "A process in which the natural resources including trees of an area is diminished by external factor or by a combination of factors is",
"opts": [
"Forest degradation",
"Deforestation",
"Forest logging",
"All of the above"
]
},
{
"n": 2,
"stem": "Establishment of forest by any woody plant in and around settlements providing both ecological and aesthetic values:",
"opts": [
"Urban forest",
"Secondary forest",
"Primary forest",
"Village forest"
]
},
{
"n": 3,
"stem": "The treatment of seedlings in the nursery by slowly exposing to the adverse environment conditions in the field:",
"opts": [
"Standardization",
"Damping off",
"Rooting process",
"None of the above"
]
},
{
"n": 4,
"stem": "The reduction of gaseous molecular nitrogen and its incorporation into nitrogenous compounds:",
"opts": [
"Nitrification",
"Nitrogen cycle",
"Nitrogen fixation",
"Fertilization"
]
},
{
"n": 5,
"stem": "The planting of young trees within a forest that is being degraded either by natural cause or after depletion by resource extraction:",
"opts": [
"Enrichment plantation",
"Bio-engineering plantation",
"Mixed plantation",
"Rehabilitation/restoration plantation"
]
},
{
"n": 6,
"stem": "The loss of water vapour from a plant to the outside atmosphere:",
"opts": [
"Evapo-transpiration ratio",
"Evapo-transpiration",
"Evaporation",
"Transpiration"
]
},
{
"n": 7,
"stem": "The International Day of Forests is observed on March 21 every year. The Theme for International Day of Forests 2021 was",
"opts": [
"Forest restoration: a path to recovery and well-being.",
"Forest and Education,",
"Forest & Biodiversity.",
"Climate Change."
]
},
{
"n": 8,
"stem": "The ecology of individual organisms and populations, including physiological ecology, animal behavior and population dynamics:",
"opts": [
"Synecology",
"Ecological niche",
"Autecology",
"Ecotone"
]
},
{
"n": 9,
"stem": "Parasitism is an interaction of species populations in which one, typically small, organism lives in or on another, from which it obtains food, shelter, or other requirements. Which one of the following is an example of parasitism?",
"opts": [
"Nitrogen-fixing bacteria and leguminous plants.",
"The bees and flowers.",
"Ants and plants.",
"Dwarf mistletoe and pine."
]
},
{
"n": 10,
"stem": "Outbreak of bark beetle in the mixed conifer forests of Bhutan was reported as early as 1975 from the western part of Bhutan (Schmutzenhofer 1988, Chhetri 1990). Which one of the following is an enabling factors leading to this outbreak?",
"opts": [
"Human activity",
"Strict regulation",
"Sustainable harvesting",
"Rugged terrain (Geographical terrain)"
]
},
{
"n": 11,
"stem": "White bellied heron (WBH) is a critically endangered bird in the world. In Bhutan there are about 27 individuals along different river systems and RSPN is annually spending millions of Ngultrums in conserving WBH",
"opts": [
"mainly to study the flying pattern.",
"because of its rarity and loosing habitats.",
"because its economically useful bird.",
"because its religiously and culturally important bird."
]
},
{
"n": 12,
"stem": "Springs are considered as clean water source and religiously treated as holy water. A sample of spring water is collected from one of the holy springs and tested for its chemical properties. The holy water sample showed pH of 0.7 and Electrical Conductivity (EC) of 29 mS/m. The holy spring is",
"opts": [
"slightly alkaline and consumable.",
"the water sample is slightly acidic and consumable.",
"the water sample is polluted and not consumable.",
"None of the above."
]
},
{
"n": 13,
"stem": "The impact of a person or community on the environment, expressed as the amount of land required to sustain their use of natural resources:",
"opts": [
"Carbon footprint",
"Ecological footprint",
"Ecological niche",
"Ecological barrier"
]
},
{
"n": 14,
"stem": "Exotic trees are not encouraged to introduce in Bhutan. However, one of the following trees is introduced in Bhutan and now excepted as valuable timber:",
"opts": [
"Shorea robusta (sal)",
"Tectona grandis (teak)",
"Cryptomeria japonica",
"Daubanga grandiflora (Lambatey)"
]
},
{
"n": 15,
"stem": "The region of the Earth where life can be found, including soil, water, and air is termed as",
"opts": [
"Biome",
"Biosphere",
"Biosphere reserve",
"Ecosystem"
]
},
{
"n": 16,
"stem": "Bhutan’s per capita water availability is more than 100,000 cubic meters per year and is one of the highest in the region. The significant water sources are from",
"opts": [
"Glaciers and glacial lakes.",
"High altitude lakes.",
"Forest watersheds (springs & streams).",
"None of the above."
]
},
{
"n": 17,
"stem": "Forest occupies a total of 2,730,889 hectors which is 71% of the total geographical area of the country (National Forest Inventory, NFI vol. 1, 2016). The forest definition adopted in NFI is",
"opts": [
"All vegetation measuring 1.3 m (ht) and above.",
"Trees with a canopy cover of 10 % and a height above 1.3 m.",
"All woody plants with a height above 1.3 m and covering 50 %.",
"None of the above"
]
},
{
"n": 18,
"stem": "None Wood Forest Produce/t (NWFP) are goods and services derived from forest other than timber. The most valuable NWFP for commercial use is",
"opts": [
"Paris polyphylla",
"Cane",
"Fiddlehead",
"Fodder"
]
},
{
"n": 19,
"stem": "The process of capturing and storing of atmospheric carbon dioxide (greenhouse gas) in the underground, the ocean or the terrestrial biosphere. This process is",
"opts": [
"Carbon sequestration",
"Carbon emission",
"Carbon cycle",
"None of the above"
]
},
{
"n": 20,
"stem": "Forest fires damage significant area of forest every year. Which one of the following forest type is prone to forest fire?",
"opts": [
"Abies (Fir) forest above 3000 m a.s.l",
"Shorea (Sal) forest below 1000 m a.s.l",
"Picea and Tsuga forest above 2500 m a.s.l",
"Pinus forest type (chirpine & bluepine) around 1000-2500 m a.s.l"
]
},
{
"n": 21,
"stem": "The Wet Land of International importance is called RAMASR sites and Bhutan currently declared 3 sites. Besides the roosting habitats for Black Necked Crane for its conservation, what benefits the communities derive by declaring the site as RAMSAR site?",
"opts": [
"Road construction and river protection",
"Area protected for their common use",
"Construction of hotels or resorts",
"Introduction of high yielding varieties of crops"
]
},
{
"n": 22,
"stem": "Watershed management recognizes the hydrologic (water) cycle as the pathway that integrates",
"opts": [
"Physical",
"Chemical",
"Biological processes",
"All of the above."
]
},
{
"n": 23,
"stem": "Which one of the following is not a carbon pool?",
"opts": [
"Plant biomass",
"Oceans",
"Soil carbon",
"Deforestation"
]
},
{
"n": 24,
"stem": "Measurement of a tree diameter at breast height (DBH at 1.3 m) above the ground is important during the field inventory to determine the forest",
"opts": [
"Biomass and carbon sequestration.",
"Floristic composition.",
"Access the timber resource potential of a site.",
"All of the above"
]
},
{
"n": 25,
"stem": "Shifting cultivation (Tseri) is an aged old agriculture practice to sustain and supplement the food requirement. Which of the following is a contributing factor to its phasing out in Bhutan?",
"opts": [
"Reduction in fallow period",
"Introduction of invasive weeds",
"Low crop yield",
"Labor intensive"
]
},
{
"n": 26,
"stem": "Bhutanese traditional papers are made from bark of a shrub of two species commonly known as Dhey-kap and Dhey-nap. The two economically important shrub species are",
"opts": [
"Daphne bholua & Daphne surel",
"Edgeworthia gardneri & Daphne bholua",
"Daphne bholua & Ficus nerfolia",
"All of the above"
]
},
{
"n": 27,
"stem": "Which one of the following oaks (Quercus spp) is a deciduous oak and is used for growing Shitake mushroom in Bhutan?",
"opts": [
"Quercus semecarpifolia",
"Quercus griffithii",
"Quercus glauca",
"Quercus lanata"
]
},
{
"n": 28,
"stem": "Forest succession follows several stages after disturbances such as road construction, mining & quarries along the mid-altitude forests (1000-2500 m a.s.l.) of the Bhutan Himalayas. Which one of the following species is a pioneer species that occupies after disturbance?",
"opts": [
"Quercus glauca",
"Alnus nepalnensis",
"Castatnopsis tribuloides",
"Altingia excels"
]
},
{
"n": 29,
"stem": "Growth and preference of forest tree species depends on the availability of humidity (moisture) and temperature. Which of the following tree species is relatively drought resistant?",
"opts": [
"Tsuga dumosa",
"Quercus glauca",
"Abies densa",
"Pinus roxburghii"
]
},
{
"n": 30,
"stem": "Which of the following is the scientific method for measuring the amount of water entering, stored within, and leaving a watershed?",
"opts": [
"Hydrologic budget",
"Water flow",
"Stored water",
"All of the above"
]
}
]"""
FIX = {11: {"stem": "White bellied heron (WBH) is a critically endangered bird in the world. In Bhutan there are about 27 individuals along different river systems and RSPN is annually spending millions of Ngultrums in conserving WBH",
            "opts": ["mainly to study the flying pattern.", "because of its rarity and losing habitats.", "because it is an economically useful bird.", "because it is a religiously and culturally important bird."]},
       21: {"stem": "Wetlands of international importance are called Ramsar sites, and Bhutan has currently declared 3 sites. Besides the roosting habitats for Black-necked Crane for its conservation, what benefits do the communities derive by declaring the site as a Ramsar site?"},
       28: {"opts": ["Quercus glauca", "Alnus nepalensis", "Castanopsis tribuloides", "Altingia excelsa"]}}
KEY = {
    1: ("a", "Forest degradation: the forest remains but its trees and other resources are reduced by external factors; deforestation is conversion to non-forest."),
    2: ("a", "Trees and woody plants in and around settlements, valued for ecological and aesthetic benefits, form urban forests."),
    3: ("d", "Gradually exposing seedlings to field conditions is hardening off, which is not listed."),
    4: ("c", "Nitrogen fixation reduces N2 to ammonia and incorporates it into nitrogen compounds."),
    5: ("a", "Enrichment planting introduces young trees (often valuable species) into a degraded forest without removing the existing forest."),
    6: ("d", "Transpiration is the loss of water vapour from the plant to the atmosphere."),
    7: ("a", "The 2021 theme was 'Forest restoration: a path to recovery and well-being'."),
    8: ("c", "Autecology studies individual organisms and populations; synecology studies communities."),
    9: ("d", "Dwarf mistletoe draws water and nutrients from the pine host - parasitism; the others are mutualism."),
    11: ("b", "The white-bellied heron is conserved because it is critically rare and its riverine habitat is being lost."),
    19: ("a", "Carbon sequestration is the capture and long-term storage of atmospheric CO2."),
    20: ("d", "Chir pine and blue pine forests, with resinous needle litter and dry seasons, are the most fire-prone in Bhutan."),
    21: ("b", "A Ramsar site is protected for the wise use of the community (water, grazing, ecotourism), not for construction."),
    22: ("d", "The hydrological cycle links physical, chemical and biological processes in a watershed."),
    23: ("d", "Deforestation is a source of emissions (a process), not a carbon pool."),
    28: ("b", "Alder (Alnus nepalensis) is a nitrogen-fixing pioneer on landslides, roadsides and quarries."),
    30: ("a", "A hydrologic (water) budget accounts for inputs, storage and outputs of water in a watershed."),
}
T = TOPIC


def _new(x):
    return dict(x, real=False, new=True)


Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Bark beetles (such as Ips species) in conifer forests usually attack first:",
            ["Healthy, vigorous young trees", "Stressed, weakened or wind-thrown trees", "Broadleaved trees only", "Seedlings in the nursery"], "b",
            "Bark beetles breed first in stressed, damaged or fallen trees; populations then build up and can attack healthy trees."),
    new_mcq(2, T, "The pH range generally recommended for drinking water (WHO guidance) is about:",
            ["1.0-3.0", "4.5-5.5", "6.5-8.5", "9.5-11.0"], "c", "Drinking water should normally have a pH of about 6.5 to 8.5."),
    new_mcq(3, T, "Which of the following tree species is an exotic (introduced) species in the Eastern Himalayas?",
            ["Eucalyptus", "Pinus roxburghii", "Alnus nepalensis", "Quercus griffithii"], "a",
            "Eucalyptus is native to Australia; chir pine, alder and Quercus griffithii are native to the Himalayas."),
    new_mcq(4, T, "In a forested mountain watershed, the water that keeps springs and streams flowing in the dry season comes mainly from:",
            ["Surface (overland) runoff", "Groundwater (baseflow) released slowly from soil and rock", "Rain falling directly into the stream channel", "Rain intercepted by the canopy"], "b",
            "Infiltrated water stored in soil and rock drains out slowly as baseflow, sustaining dry-season flow."),
    new_mcq(5, T, "Under the FAO Forest Resources Assessment definition, forest is land of more than 0.5 ha with trees higher than 5 m and a canopy cover of more than:",
            ["5%", "10%", "30%", "50%"], "b", "FAO: more than 0.5 ha, trees over 5 m, canopy cover over 10% (or trees able to reach these thresholds)."),
    new_mcq(6, T, "Cordyceps (Ophiocordyceps sinensis), a high-value non-wood forest product collected in the high mountains, is:",
            ["A fungus that parasitises moth larvae", "A medicinal orchid", "A bamboo species", "A lichen growing on fir trees"], "a",
            "Cordyceps is a fungus that infects ghost-moth caterpillars in the soil of alpine meadows."),
    new_mcq(7, T, "In traditional shifting cultivation, the fallow period mainly serves to:",
            ["Restore soil fertility and vegetation before the next cropping", "Increase irrigation water", "Allow terraces to be built", "Produce commercial timber"], "a",
            "During the fallow, regrowing vegetation restores organic matter and nutrients; short fallows make shifting cultivation unsustainable."),
    saq(1, T, "Forest fires, whether natural or man-made, are found to be one of the major drivers of forest degradation. Do you agree with the statement and why?",
        [("Position: agree - fire is a major driver of degradation in Bhutan (most fires man-made, dry winter-spring season, chir pine and blue pine zones)", 1),
         ("Why (degradation effects): kills seedlings, saplings and regeneration; damages/ kills trees, reduces timber quality; burns litter and humus - soil erosion, nutrient loss, landslides; loss of biodiversity and habitat; favours fire-adapted pine/ grass over broadleaves (retrogression); reduces watershed function, drying springs; releases carbon; repeated fires keep forest open and degraded", 3),
         ("Balance/ remedy: some fire-adapted ecosystems need occasional low-intensity fire, but frequent man-made fires are harmful; prevention - awareness, fire lines, community fire groups, controlled burning rules, early detection", 1)],
        "Yes, I agree. In Bhutan most forest fires are man-made - from burning of agricultural debris and pasture, carelessly thrown cigarettes, campfires, and occasionally electric short circuits - and they occur mainly in the dry winter and spring months, especially in the chir pine and blue pine forests of the dry valleys. Fires degrade forests in many ways: they kill seedlings, saplings and young regeneration, so the forest cannot renew itself; they scorch and kill trees or leave fire scars that lower timber quality and invite pests and fungi; they burn the litter and humus layer, exposing the soil to erosion, nutrient loss and landslides during the monsoon; they destroy habitats and reduce biodiversity; repeated fires favour fire-tolerant pines and grasses over broadleaved species, pushing the forest back to a simpler, degraded stage (retrogressive succession); they reduce the water-holding capacity of watersheds so springs dry up; and they release stored carbon. Although some ecosystems are adapted to occasional low-intensity natural fires, frequent man-made fires are clearly a major driver of degradation. They can be reduced through public awareness, fire lines and fire breaks, community fire-fighting groups, rules on burning, early detection and quick response."),
    saq(2, T, "Article 5.3 of the Constitution of the Kingdom of Bhutan states that \"The Government shall ensure that, in order to conserve the country's natural resources and to prevent degradation of the ecosystem, a minimum of sixty percent (60%) of Bhutan's total land shall be maintained under forest cover for all time\". With the rapid economic development and expansion of road connectivity including hydropower developments, is it feasible to maintain and uphold the mandates of the Constitution for all time to come?",
        [("Position: feasible (forest cover about 71%, well above 60%) but only with careful planning", 1),
         ("Pressures: roads, hydropower (reservoirs, transmission lines), urbanisation, mining, agriculture expansion, fires, climate change, timber demand, landslides", 1.5),
         ("How to uphold: land-use planning and zoning, EIA and environmental clearances with compensatory afforestation, protected areas and corridors, sustainable forest management (FMUs, community forests), green/ climate-smart infrastructure (alignments avoiding forests, run-of-river hydropower), restoration of degraded land, fire control, monitoring (NFI, remote sensing), political will and public participation; hydropower itself depends on forested watersheds", 2.5)],
        "Yes, it is feasible, but only with careful planning and strong enforcement. Bhutan's forest cover is about 71% (NFI), well above the constitutional minimum of 60%, so there is a buffer. Rapid development does put pressure on forests: new and widened roads, hydropower projects with reservoirs, access roads and transmission lines, urban expansion, mining and quarrying, agriculture, forest fires, rising timber demand, landslides and climate change all reduce or degrade forest cover. The mandate can be upheld through: national land-use planning and zoning so development is directed to non-forest or degraded land; strict EIA and environmental clearance with compensatory afforestation; maintaining protected areas and biological corridors; sustainable forest management through Forest Management Units and community forests, harvesting no more than the growth; green, climate-smart infrastructure (road alignments and run-of-river hydropower designed to minimise forest loss, slope stabilisation); restoration of degraded and fire-affected land; fire prevention; regular monitoring with forest inventories and remote sensing; and political will, payment for ecosystem services and public participation. Since hydropower, Bhutan's main revenue source, depends on forested watersheds, keeping forest cover is in the interest of development itself."),
    saq(3, T, "\"Thousands of timber logs left unsold amid the pandemic, timber piled up without demand\" etc., as stated in the recent media. On the other hand, there are cases reported on timber shortages and illegal loggings. What are the causes of these two contrasting events?",
        [("Unsold timber: fall in construction and demand during the pandemic (lockdowns, halted projects, migrant labour gone, restricted movement), export restrictions, high price/ mismatch of species and sizes, logs extracted far from markets, poor storage/ marketing and distribution by the supplier", 2),
         ("Shortage and illegal logging: demand for specific species/ sizes (e.g. good quality conifer) not supplied, long and complex permit procedures, high cost, rural timber allotment limits, supply concentrated in a few depots far from users, price differences that make illegal felling profitable, weak monitoring in remote areas", 2),
         ("Conclusion: mismatch between supply and demand in place, time, species, size and price - needs better planning, market information, simpler access and enforcement", 1)],
        "The two events are not really contradictory: both come from a mismatch between timber supply and demand. Timber piled up unsold because the pandemic sharply reduced demand - lockdowns, movement restrictions and the departure of foreign workers halted construction, exports were restricted and buyers had less money; the logs available were also often of species, grades or sizes the market did not want, were priced high, extracted from sites far from the users or stored in depots without proper marketing, so they lay unsold and deteriorated. At the same time, shortages and illegal logging were reported because particular kinds of timber in high demand (good quality conifer and hardwood of specific sizes) were not available where and when people needed them; permit procedures for rural and commercial timber were lengthy and costly, subsidised rural allotments were limited, and supply was concentrated in a few places; the difference between official and black-market prices made illegal felling profitable, and monitoring in remote forests is difficult. The solution is better planning of harvesting by species and size, market information and demand forecasting, simpler and faster access procedures, better storage and distribution, and stronger enforcement."),
    saq(4, T, """Define the following:
a) Silvo-pastoral practice (2.5 marks)
b) Watershed management (2.5 marks)""",
        [("a) Silvo-pastoral practice: agroforestry system that deliberately combines trees/ shrubs with pasture (fodder) and livestock on the same land unit; e.g. fodder trees on grazing land, grazing under plantations; benefits - fodder, shade, soil protection, income", 2.5),
         ("b) Watershed management: planned, integrated use and protection of land, water, forest and other resources within a watershed (catchment) to conserve soil and water, regulate the quantity and quality of water, reduce erosion and floods and sustain livelihoods, with community participation", 2.5)],
        """a) A silvo-pastoral practice is a type of agroforestry in which trees or shrubs are deliberately grown together with pasture (grasses and fodder) and livestock on the same land unit, managed so that they benefit one another - for example fodder trees and improved grasses on grazing land, or controlled grazing under plantations and in open forest. It provides fodder, shade and shelter for animals, timber and firewood, soil protection and extra income.
b) Watershed management is the planned and integrated management of land, water, forest and other natural resources within a watershed (catchment area) as one unit, to conserve soil and water, regulate the quantity and quality of water flowing from it, reduce erosion, floods and landslides, and sustain the livelihoods of the people who live in and depend on it - through measures such as protecting source forests, afforestation, check dams, terracing, controlled grazing and community participation."""),
]
C1 = """CASE I: Plantation and its status after establishment.
Plantations are carried out every year in the country by the relevant agencies. However, success of plantation is not encouraging especially along the mid-altitude river valleys. One such example is the plantation carried out every year along Pachu-Wangchu valley between Paro and Thimphu. Plantations were carried out several times along the same stretch but the success of the plantation is still not significant.
For example, a total land area of about 497 hectares was planted in the mid-80s by the Department of Forest with funding support from donor agencies over a period of 10 years (Project Report, 1984-1997). The main objective of the plantation project was to convert the degraded barren land into a productive forest and to reduce the soil erosion. The species planted comprised mainly three conifer species: Pinus wallichiana (blue pine), Pinus roxburghii (chir pine) and Cupressus sp. (Tsenden).
Since then, periodic die-backs were observed five times in nearly one and a half decades (1992-2008) in the established plantations, particularly during the early spring months of 1994, 1999, 2001, 2003 and 2008. The pine die-back problem was investigated by visiting scientists from Japan, Europe and South Africa, who found no indication of biotic factors (disease, pests including nematodes, or any outbreaks). Similarly, the entomological and pathological investigation also ruled out the biotic factor for the Pachu-Wangchu plantation pine die-back (Chhetri, 1999; 2001; Chhetri and Gurung, 2002). Yet plantations are still being carried out in similar sites every year."""
C2 = """CASE II: Payment for Environmental Services (PES)
Payment for Environmental Services is an incentive-based direct approach to conservation of natural resources whereby service providers receive payments that are conditional on acceptable conservation performance. It is based on the beneficiary-pays rather than the polluter-pays principle. The core principles of PES schemes are that those who provide environmental services should be rewarded for doing so, and those who use the services should pay for their provision. In this line the RGoB has recognized PES as an important alternative financing mechanism to improve Environmental Services in the country.
Currently there are four pilot PES schemes established in the country mainly focusing on the drinking water as the main service. The service providers comprised community forest groups or watershed management groups with the downstream service beneficiaries either municipalities or hoteliers or industries. These pilot schemes need to be evaluated and the contract term to be renewed once the contract term expires. Such schemes are initiated as a paradigm shift in managing the natural resources including the forest ecosystem in the testing times of global pandemic."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What are the likely causes of failure of plantation success along these sites?", 15,
     [("Climate/ site (abiotic, since biotic causes ruled out): dry rain-shadow valley - low and erratic rainfall, long dry winter-spring season; strong, dry, warm valley winds; high insolation and evapotranspiration on south/ west-facing slopes; spring moisture stress - physiological drought/ winter desiccation of needles (frozen or dry soil while foliage transpires), late frosts; die-backs in early spring of dry years", 6),
      ("Soil: degraded, shallow, stony, eroded soils with low organic matter, low water-holding capacity and nutrients; compaction; lack of mycorrhiza", 3),
      ("Species and planting: species-site mismatch (pines/ cypress planted beyond their moisture/ altitude range, monoculture), poor seedling quality/ not hardened, wrong planting time, poor site preparation and pits, no moisture conservation", 3),
      ("Management/ human: little after-care (weeding, watering, casualty replacement), free grazing and trampling, fire, lopping, lack of monitoring and accountability; repeating the same approach on the same sites", 3)],
     "Because entomological and pathological studies ruled out pests and diseases, the failure and die-back are mainly due to abiotic site factors and management. (1) Climate: the Pachu-Wangchu valley is a dry, rain-shadow valley with low and erratic rainfall concentrated in the monsoon and a long dry winter and spring; strong, dry, warm valley winds blow up the valley in the afternoons; south- and west-facing slopes receive intense sun, so evapotranspiration is high. In early spring the trees start transpiring while the soil is still dry (or cold), so the needles lose more water than the roots can supply - physiological drought or winter desiccation - and late frosts add stress; this explains why die-backs occurred in the early spring of dry years (1994, 1999, 2001, 2003, 2008). (2) Soil: the sites were degraded and barren, with shallow, stony, eroded soils, little organic matter, low water-holding capacity and nutrients, compaction and poor mycorrhizal inoculum, so roots cannot reach moisture. (3) Species and planting: the conifers may not match the micro-site (e.g. blue pine planted on hot, dry lower slopes, large monocultures), seedlings may be of poor quality, not hardened or with damaged roots, planting may be done late or before dry spells, and pits and site preparation are often inadequate with no moisture conservation. (4) Management and human factors: little after-care (weeding, watering, replacement of dead plants), free grazing and trampling by cattle, fires, lopping and lack of long-term monitoring and accountability - and the same approach is repeated on the same sites every year."),
    ("2. What are your recommendations for similar sites in the country?", 15,
     [("Site assessment before planting: soil, moisture, aspect, microclimate; zone sites by suitability; research and trial plots on die-back", 3),
      ("Species: site-species matching; drought-hardy native species and mixtures (chir pine on lower hot slopes, broadleaves and shrubs, nitrogen-fixers), avoid monoculture; quality, hardened, containerised seedlings from local seed sources, mycorrhizal inoculation", 4),
      ("Soil and moisture conservation: contour trenches, eyebrow/ half-moon pits, mulching, organic matter, check dams; plant at onset of monsoon; nurse shrubs/ shade", 4),
      ("Protection and after-care: fencing/ social fencing against grazing, fire lines, weeding, watering in first dry seasons, casualty replacement, monitoring survival for 3-5 years; community participation and ownership (community forests)", 4)],
     "(1) Carry out a proper site assessment before planting - soil depth and texture, moisture, aspect, slope and microclimate - and plant only on suitable micro-sites; set up trial plots and research on the causes of die-back. (2) Match species to sites: use drought-hardy native species and mixtures instead of large conifer monocultures - chir pine only on lower hot slopes, with native broadleaves, shrubs and nitrogen-fixing species (e.g. alder on moister sites) - from local seed sources; use good quality, hardened, containerised seedlings with intact roots and mycorrhizal inoculation. (3) Conserve soil and moisture: contour trenches, eyebrow terraces or half-moon pits, mulching with litter or stones, adding organic matter, check dams in gullies, and nurse shrubs for shade; plant at the onset of the monsoon so roots establish before the dry season. (4) Protect and tend the plantation: fencing or social fencing against grazing, fire lines and fire watch, weeding, watering during the first dry seasons, casualty replacement and survival monitoring for at least 3-5 years. (5) Involve local communities through community forests or user groups so they share benefits and take ownership, and make agencies accountable for survival, not just the area planted."),
    ("3. As a technical expert, do you still recommend to create plantation in this area?", 10,
     [("Position: not conventional large-scale conifer plantation on the same sites (repeated failure, waste of money); plantation only on selected suitable micro-sites with changed methods", 4),
      ("Justification: biotic causes excluded - site is limiting (dry, degraded soil, spring moisture stress); repeated die-backs; plantation still needed to control erosion on the barren slopes, so use small-scale, site-specific, mixed native planting with moisture conservation and after-care, after site evaluation and trials", 6)],
     "As a technical expert I would not recommend continuing large-scale conventional conifer plantation on the same sites in the same way. Repeated plantations and five die-back episodes over 15 years show that the site, not pests or disease, is the limiting factor - the dry rain-shadow climate, spring moisture stress and degraded, shallow soils - so repeating the same approach wastes money, seedlings and effort. However, the objectives of stabilising the slopes and reducing erosion remain valid. I would therefore recommend planting only on selected micro-sites where soil depth and moisture are adequate (lower slopes, gullies, north-facing aspects), in small blocks, with drought-hardy native species and shrubs, intensive soil and moisture conservation, protection from grazing and fire, and after-care for several years - after a proper site evaluation and field trials. Elsewhere other options (next question) are better than planting trees."),
    ("4. What are the best alternative options in such scenario?", 10,
     [("Assisted natural regeneration: closure against grazing and fire, protecting existing rootstock and natural colonisers", 3),
      ("Soil bioengineering and vegetative cover: grasses, shrubs and hardy native species (e.g. Artemisia, Berberis, Rosa, Desmodium), check dams, contour hedgerows to control erosion first", 3),
      ("Other land uses/ community options: agroforestry or orchards where water is available, fodder and pasture development, community forest management, direct seeding/ broadcasting of native seed, PES; shift plantation budget to suitable sites; research and monitoring", 4)],
     "Better alternatives are: (1) Assisted natural regeneration - close the area to grazing and fire, protect existing shrubs, stumps and naturally colonising trees and let natural succession restore cover gradually; it is cheap and uses species already adapted to the site. (2) Soil bioengineering and vegetative cover first - establish grasses, legumes and hardy native shrubs (e.g. Artemisia, Berberis, Rosa, Desmodium), contour hedgerows, check dams and wattling to control erosion and build soil before trees are introduced. (3) Direct seeding or broadcasting of native drought-tolerant seed at the onset of the monsoon. (4) Other productive land uses with communities - agroforestry, fodder and pasture development, or fruit orchards where irrigation water is available, under community forest or user-group management, possibly supported by payment for ecosystem services. (5) Shift the plantation budget to sites where survival is good, and continue research and monitoring on site conditions and die-back."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. State the process in setting up of the PES scheme.", 10,
     [("Identify the environmental service (e.g. drinking water) and the watershed; identify buyers/ beneficiaries and sellers/ providers", 2),
      ("Feasibility/ baseline: hydrological and land-use assessment, socio-economic survey, threats; valuation and willingness to pay/ accept", 2),
      ("Stakeholder consultation and negotiation; institutional set-up - intermediary/ PES committee and fund, legal basis", 2),
      ("Agreement/ contract: conservation activities (management plan), payment amount and form, conditionality, duration, roles", 2),
      ("Implementation, monitoring and verification of performance, payment, evaluation and renewal of contract", 2)],
     "(1) Identify the environmental service to be secured (e.g. clean, regular drinking water) and the watershed that produces it. (2) Identify the service providers (upstream community forest or watershed groups, landholders) and the beneficiaries or buyers (municipality, hoteliers, industries, hydropower). (3) Carry out a feasibility study and baseline: hydrological and land-use assessment of the watershed, threats to the service (grazing, fire, cultivation, logging), socio-economic survey, and valuation of the service with willingness to pay and to accept. (4) Consult stakeholders and negotiate, often through an intermediary (forest department, NGO or PES committee) and set up the institutional arrangement - a PES fund, bank account, committees and legal basis. (5) Prepare a watershed management plan listing the conservation actions the providers will carry out (e.g. no grazing or cultivation near sources, fire protection, plantation). (6) Sign a contract stating the actions, payment amount and form (cash or in kind), conditionality, monitoring, duration and dispute resolution. (7) Implement, monitor and verify compliance and service delivery (water quantity and quality), make payments accordingly, evaluate, and renew or revise the contract when it expires."),
    ("2. What are the necessary conditions for establishing the PES scheme? How can PES help in managing the fragile ecosystem?", 20,
     [("Conditions: a clearly defined, valued environmental service in demand; beneficiaries willing and able to pay; identifiable providers with secure tenure/ user rights (e.g. community forest); scientifically understood link between land use and the service; additionality and conditionality (payment for performance)", 6),
      ("Conditions (institutional): enabling policy/ legal framework, trusted intermediary, clear contracts, low transaction costs, monitoring and verification system, sustainable financing, transparency and equity, stakeholder participation", 4),
      ("How PES helps fragile ecosystems: incentives and alternative income for upstream communities to conserve (less grazing, fire, cultivation, logging near sources); protects watersheds, springs, soil and biodiversity; restoration funded by users; links upstream and downstream, builds ownership and awareness; supplements government budget (alternative financing); supports climate resilience and SDG/ GNH goals", 10)],
     "Necessary conditions: (1) a clearly defined environmental service that is threatened and in demand, such as drinking water; (2) beneficiaries who recognise its value and are willing and able to pay; (3) identifiable service providers with secure tenure or legal user rights over the land (e.g. registered community forest groups), so they can actually change land use; (4) a scientifically understood link between land use and the service (e.g. protecting the source forest maintains water quality and flow); (5) additionality - the payment must lead to conservation that would not otherwise happen - and conditionality, with payment only for verified performance; (6) an enabling policy and legal framework, a trusted intermediary, clear written contracts, low transaction costs, a monitoring and verification system, sustainable financing, and transparent, equitable and participatory governance. How PES helps fragile ecosystems: it gives upstream communities a direct incentive and an alternative income to conserve rather than degrade the watershed - reducing grazing, fire, cultivation and illegal logging near sources and funding plantation, fencing and spring protection; it protects water sources, soil and slopes, biodiversity and carbon in fragile mountain ecosystems; it links upstream providers and downstream users, building shared responsibility, awareness and ownership; and it provides an alternative, sustainable financing source to supplement government budgets, supporting climate resilience and GNH goals."),
    ("3. What are the other potential areas where PES can be upscaled in Bhutan?", 10,
     [("Any of (with reasons): hydropower - watershed protection paid by hydropower companies (sediment, flow); irrigation water for farmers; more municipal and rural drinking water schemes; industrial water users; biodiversity and landscape beauty - ecotourism/ protected areas, black-necked crane habitat, wetlands; carbon sequestration (REDD+, carbon markets); pollination and agro-biodiversity; NWFP and wildlife conservation; flood and landslide risk reduction", 10)],
     "PES can be upscaled to: (1) hydropower - power companies can pay upstream communities and the forest department to protect catchments, reducing sediment and maintaining flow to their plants; (2) irrigation - farmers' water user associations paying for protection of source watersheds; (3) more urban and rural drinking water schemes and industrial users; (4) biodiversity and landscape beauty through ecotourism - tourists or tour operators paying communities that protect habitats such as black-necked crane areas and wetlands, wildlife and scenic landscapes in protected areas; (5) carbon sequestration - REDD+ and voluntary or compliance carbon markets paying for avoided deforestation and forest restoration; (6) flood and landslide risk reduction for downstream towns and infrastructure; (7) pollination services and agro-biodiversity conservation; and (8) human-wildlife conflict and NWFP conservation schemes."),
    ("4. Name at least 2 pilot PES schemes established in Bhutan. State your opinion on the future of PES in the country.", 10,
     [("Pilot schemes named (e.g. Yakpugang community forest - Mongar municipality drinking water, the first pilot; others as listed by the Department of Forests - expert to confirm names)", 4),
      ("Opinion on the future: promising - fits GNH, constitution's conservation mandate, alternative financing; needs evaluation of pilots, legal/ policy support, valuation, fair payments, monitoring, capacity, scaling to hydropower/ carbon/ tourism; challenges - small payments, willingness to pay, transaction costs, sustainability after donor funding", 6)],
     "Pilot PES schemes: the first pilot was the Yakpugang scheme in Mongar, where the Yakpugang community forest group upstream protects the watershed that supplies drinking water to Mongar town and is paid by the town's water users; the other pilot schemes are drinking water schemes in which community forest or watershed groups are paid by downstream municipalities, hoteliers or industries (their names should be taken from the Department of Forests and Park Services records). Opinion: PES has a bright future in Bhutan. It fits the GNH philosophy, the constitutional mandate on forest cover and the need for alternative conservation financing, and Bhutan's strong community forestry programme provides ready, organised service providers. But for PES to grow, the pilots must be evaluated and their contracts renewed with improvements; the policy and legal framework must be strengthened; services must be valued properly so payments are fair and meaningful; monitoring must show real improvement in water; transaction costs must be kept low; and local capacity must be built. PES should also be scaled up to hydropower, irrigation, carbon and tourism, where larger payments are possible. If these challenges - small payments, limited willingness to pay and dependence on donor support - are addressed, PES can become an important tool for sustainable management of Bhutan's fragile ecosystems."),
])
for x in Q:
    if x.get("key") == "C2Q4":
        x["issues"] = ["Expert check: names of Bhutan's pilot PES schemes (only Yakpugang, Mongar, is named in the model answer)."]
PATTERN = STANDARD
