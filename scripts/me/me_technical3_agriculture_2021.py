"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2024 Agriculture paper (the latest), so it is ADDED to the pattern. The 2021 paper already
has the latest layout (30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50): no re-layout needed. Section B keeps its
printed marks (Case I 20+30, Case II 5+15+30). No figures in this paper.
Repeat (not loaded, recorded as a 2021 appearance; not padded): MCQ 13 (initial uptake of water by seed = imbibition) is
already live word for word.
Replaced by new MCQs of the same kind (marked new): 5 (phenotypic superiority "based on" pure line/ mass selection -
"both" and mass selection both defensible), 7 (removal of the upper part of a plant - pruning and heading back both
defensible), 9 (abnormal proliferation of stem - gall formation/ malformation/ both all defensible), 21 (pests attack
stored grain because of moisture, temperature, "smell" - "all of the above" not defensible as printed).
Fixed: MCQ 11 stem (UN Sustainable Development Goals); MCQ 22 option d spelling (Alanine); MCQ 29 options spelling
(Dioecious, Monoecious); MCQ 26 grammar. Short answer 2 lettered a)-e) at 1 mark each (printed without marks).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2021, batch 1"
GROUP_TAG = "agriculture2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Agriculture", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

MCQ = r"""[
{
"n": 1,
"stem": "Deficiency symptoms of calcium on plants first appear at",
"opts": [
"Lower leaves",
"Middle leaves",
"Terminal leaves",
"All leaves"
]
},
{
"n": 2,
"stem": "Which one of the following is not a PRA tool?",
"opts": [
"Transect walk",
"Resource mapping",
"Venn Diagram",
"Mind mapping"
]
},
{
"n": 3,
"stem": "Chemically or bio-chemically, enzymes are primarily _______________ in nature.",
"opts": [
"protein",
"carbohydrate",
"lipids",
"vitamin"
]
},
{
"n": 4,
"stem": "International research institute CIMMYT primarily coordinates research on",
"opts": [
"Maize and millet",
"Maize and wheat",
"Potato and wheat",
"Maize and potato"
]
},
{
"n": 5,
"stem": "The phenotypic superiority of crops is based on",
"opts": [
"pure line selection.",
"mass selection.",
"both a) and b)",
"None of the above."
]
},
{
"n": 6,
"stem": "Leaf blight in rice is caused by",
"opts": [
"Virus",
"Bacteria",
"Fungus",
"Protozoa"
]
},
{
"n": 7,
"stem": "The removal of upper part of a plant is called",
"opts": [
"Pruning",
"Heading back",
"Desukering",
"None of the above."
]
},
{
"n": 8,
"stem": "The diseases caused by abiotic factors are called",
"opts": [
"Infectious",
"Non-infectious",
"Both a) and b)",
"None of the above."
]
},
{
"n": 9,
"stem": "Abnormal proliferation of stem due to some external stimulus is called",
"opts": [
"Gall formation",
"Malformation",
"Both a) and b)",
"None of the above."
]
},
{
"n": 10,
"stem": "_____________ is a gaseous hormone.",
"opts": [
"Ethylene",
"Acetic acid",
"Auxin",
"IAA"
]
},
{
"n": 11,
"stem": "United Nation Organization has set _______________ sustainable goals.",
"opts": [
"10",
"14",
"17",
"19"
]
},
{
"n": 12,
"stem": "__________________ is used for soil water conservation.",
"opts": [
"Mulching",
"Soil organic matter",
"Deep tillage",
"All of the above."
]
},
{
"n": 13,
"stem": "The initial uptake of water by seed is called",
"opts": [
"Imbibition",
"Hydrolysis",
"Hydration",
"None of the above."
]
},
{
"n": 14,
"stem": "The part of the stem below cotyledon is called",
"opts": [
"Epicotyl",
"Hypocotyl",
"both a) and b)",
"None of the above."
]
},
{
"n": 15,
"stem": "_______________ emerge first in maize plant.",
"opts": [
"Tassel",
"Silk",
"Both a) and b)",
"None of the above."
]
},
{
"n": 16,
"stem": "Curcuma longa is the scientific name of",
"opts": [
"Tree tomato",
"Yam",
"Turmeric",
"Tapioca"
]
},
{
"n": 17,
"stem": "_____________ micro nutrient is important for rice.",
"opts": [
"Zn",
"Cu",
"Mg",
"None of the above."
]
},
{
"n": 18,
"stem": "A plant which needs very little water is called",
"opts": [
"Halophytes",
"Hydrophyte",
"Xerophyte",
"None of the above."
]
},
{
"n": 19,
"stem": "Phosphorus availability is maximum at soil pH of",
"opts": [
"5-6",
"6-7",
"8-9",
"All of the above."
]
},
{
"n": 20,
"stem": "Family of wheat is",
"opts": [
"Malvacea",
"Poaceae",
"Fabaceae",
"None of the above."
]
},
{
"n": 21,
"stem": "Pest attack stored grains because of",
"opts": [
"moisture of grain.",
"temperature of grain.",
"smell of grain.",
"All of the above."
]
},
{
"n": 22,
"stem": "Which of the following nutrient substance gets lost when the rice is polished?",
"opts": [
"Leucine",
"Thiamine",
"Arginine",
"Alanin"
]
},
{
"n": 23,
"stem": "The fertile soil consists of",
"opts": [
"Sand and pebbles",
"Dry leaves",
"Sand and clay",
"Loam and humus"
]
},
{
"n": 24,
"stem": "Corylus avellana is a scientific name for",
"opts": [
"areca nut",
"chestnut",
"cashew nut",
"hazelnut"
]
},
{
"n": 25,
"stem": "One decimal of land is equal to __________ square meter.",
"opts": [
"40.5 sq. m",
"45.5 sq. m",
"35.5 sq. m",
"50.5 sq. m"
]
},
{
"n": 26,
"stem": "Moniliform antennae is in",
"opts": [
"Termite",
"Cockroach",
"Beetle",
"Grasshopper"
]
},
{
"n": 27,
"stem": "Minimum, optimum and maximum temperature for growth of individual plant is called",
"opts": [
"Average temperature",
"Suitable temperature",
"Cardinal temperature",
"Kelvin temperature"
]
},
{
"n": 28,
"stem": "The response of the plant to the relative length of day and night is called",
"opts": [
"Thermoperiodism",
"Photoperiodism",
"Light intensity",
"Day length"
]
},
{
"n": 29,
"stem": "A plant bearing both male and female flower on the same plant is called",
"opts": [
"Diocious",
"Polygamous",
"Monocious",
"None of the above"
]
},
{
"n": 30,
"stem": "Rejecting null hypothesis when it is true is known as",
"opts": [
"Alternative Hypothesis",
"Null Hypothesis",
"Type-I error",
"Type-II error"
]
}
]
"""
FIX = {
    11: {"stem": "The United Nations has set _______________ Sustainable Development Goals (SDGs)."},
    22: {"opts": ["Leucine", "Thiamine", "Arginine", "Alanine"]},
    26: {"stem": "Moniliform (bead-like) antennae are found in"},
    29: {"opts": ["Dioecious", "Polygamous", "Monoecious", "None of the above"]},
}
KEY = {
    1: ("c", "Calcium is immobile in the phloem, so deficiency shows first at the terminal (young) leaves and growing points."),
    2: ("d", "Transect walks, resource maps and Venn (institutional) diagrams are PRA tools; mind mapping is not a standard PRA tool."),
    3: ("a", "Enzymes are mainly proteins (biological catalysts)."),
    4: ("b", "CIMMYT is the International Maize and Wheat Improvement Center."),
    6: ("b", "Bacterial leaf blight of rice is caused by the bacterium Xanthomonas oryzae pv. oryzae."),
    8: ("b", "Diseases caused by abiotic factors (nutrient deficiency, frost, pollution) are non-infectious - they do not spread from plant to plant."),
    10: ("a", "Ethylene is the gaseous plant hormone (ripening, senescence, abscission)."),
    11: ("c", "The UN 2030 Agenda (2015) set 17 Sustainable Development Goals."),
    12: ("d", "Mulching, adding soil organic matter and deep tillage (better infiltration and storage) all conserve soil moisture."),
    14: ("b", "The hypocotyl is the part of the embryo axis (stem) below the cotyledons; the epicotyl is above them."),
    15: ("a", "Maize is protandrous: the tassel (male) emerges and sheds pollen before the silks (female) appear."),
    16: ("c", "Curcuma longa is turmeric (family Zingiberaceae)."),
    17: ("a", "Zinc deficiency (khaira disease) is the most common micronutrient problem of rice; Mg is a secondary nutrient, not a micronutrient."),
    18: ("c", "Xerophytes are adapted to dry conditions and need very little water; halophytes grow in salty soils, hydrophytes in water."),
    19: ("b", "Phosphorus is most available at pH about 6-7; below that it is fixed by Fe and Al, above it by Ca."),
    20: ("b", "Wheat belongs to the grass family Poaceae (Gramineae)."),
    22: ("b", "Thiamine (vitamin B1) is concentrated in the bran and germ, which are removed by polishing - hence beriberi."),
    23: ("d", "Fertile soil is loamy with plenty of humus (organic matter)."),
    24: ("d", "Corylus avellana is the hazelnut (filbert)."),
    25: ("a", "1 decimal = 1/100 acre = 4046.86/100 = about 40.5 m²."),
    26: ("a", "Termites have moniliform (bead-like) antennae; cockroaches have filiform antennae."),
    27: ("c", "Cardinal temperatures are the minimum, optimum and maximum temperatures for growth."),
    28: ("b", "Photoperiodism is the response of plants to the relative length of day and night."),
    29: ("c", "Monoecious plants (e.g. maize, cucurbits) bear separate male and female flowers on the same plant."),
    30: ("c", "Rejecting a true null hypothesis is a Type I error (its probability is the significance level α)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In pure line selection in a self-pollinated crop, the new variety is developed from the progeny of", ["many similar plants whose seeds are bulked", "a single homozygous plant", "a cross between two different varieties", "a mutant population after irradiation"], "b",
            "A pure line is the progeny of a single self-pollinated homozygous plant; bulking many similar plants is mass selection."),
    new_mcq(2, T, "Removing the growing tip of a shoot to encourage side branching (e.g. in chrysanthemum or tea) is called", ["pinching", "girdling", "layering", "budding"], "a",
            "Pinching removes the terminal bud, breaking apical dominance so lateral shoots grow."),
    new_mcq(3, T, "Swollen, club-shaped roots on cabbage and cauliflower are the typical symptom of", ["black rot", "club root (Plasmodiophora brassicae)", "damping off", "downy mildew"], "b",
            "Club root, caused by Plasmodiophora brassicae, makes the roots form large galls (clubs); it is favoured by acid, wet soils."),
    new_mcq(4, T, "The rice weevil, a major pest of stored cereal grains, is", ["Sitophilus oryzae", "Helicoverpa armigera", "Spodoptera frugiperda", "Leptocorisa acuta"], "a",
            "Sitophilus oryzae (rice weevil) bores into stored grain; Spodoptera frugiperda is the fall armyworm and Leptocorisa the rice gundhi bug in the field."),
    saq(1, T, "Define agro-ecological zone and briefly describe the farming system in the six agro-ecological zones of Bhutan. (5 marks)",
        [("Definition: a land area with a similar combination of climate (altitude, temperature, rainfall), soils and terrain, and so similar potential for crops and livestock", 1),
         ("Six zones with farming systems (about 2/3 mark each): alpine (about 3600-4600 m) - yak and sheep herding, little cropping; cool temperate (about 2600-3600 m) - yak/ cattle, potato, buckwheat, barley, wheat, temperate fruits; warm temperate (about 1800-2600 m) - rice in valleys, wheat, potato, apple, vegetables, dairy; dry subtropical (about 1200-1800 m) - maize, rice, citrus, vegetables, cattle; humid subtropical (about 600-1200 m) - rice, maize, citrus, cardamom, areca nut; wet subtropical (about 150-600 m) - rice, maize, areca nut, ginger, tropical fruits, cattle and pigs", 4)],
        """An agro-ecological zone (AEZ) is an area of land with a similar combination of climate (altitude, temperature, rainfall and length of growing season), soils and landform, so that it has similar potential and limits for crops, livestock and forestry. Bhutan is commonly divided into six AEZs by altitude:
(1) Alpine (about 3600-4600 m): very cold with a short season; mainly transhumant yak (and sheep) herding, dairy products from yak, very little cropping (some potato/ barley in the lower parts); collection of cordyceps.
(2) Cool temperate (about 2600-3600 m): potato as the main cash crop, buckwheat, barley and wheat, some temperate fruits, with cattle and yak rearing (e.g. Bumthang, upper Haa).
(3) Warm temperate (about 1800-2600 m): rice in the valleys (e.g. Paro and Thimphu), wheat and barley in winter, potato, apple and other temperate fruits, vegetables, and dairy cattle.
(4) Dry subtropical (about 1200-1800 m): maize-based farming on dryland with rice where irrigation exists, citrus, vegetables, legumes and cattle.
(5) Humid subtropical (about 600-1200 m): rice and maize, mandarin (citrus), cardamom, areca nut, ginger, and livestock.
(6) Wet subtropical (about 150-600 m, southern foothills): hot and very wet; rice (sometimes two crops), maize, areca nut, ginger, tropical fruits (mango, banana, pineapple), cattle, goats and pigs.
In all zones farming is integrated - crops, livestock and forests support each other (fodder, manure, leaf litter)."""),
    saq(2, T, """Briefly describe the following terms.
a) Plant disease (1 mark)
b) Global warming (1 mark)
c) Permanent wilting point (1 mark)
d) Integrated Pest Management (IPM) (1 mark)
e) Drought (1 mark)""",
        [("a) Plant disease: a harmful change in the normal structure or functions of a plant caused by continuous irritation from a pathogen (fungus, bacterium, virus, nematode) or an abiotic factor, shown by symptoms and loss of yield/ quality", 1),
         ("b) Global warming: the long-term rise in the Earth's average surface temperature, mainly due to greenhouse gases (CO2, CH4, N2O) from burning fossil fuels, deforestation and agriculture trapping heat", 1),
         ("c) Permanent wilting point: the soil water content at which plants wilt and do not recover even when placed in a humid atmosphere (about -15 bar/ -1.5 MPa); the lower limit of available water", 1),
         ("d) IPM: an ecosystem-based approach that combines cultural, mechanical, biological and (as a last resort) chemical methods to keep pests below the economic threshold with least harm to people and the environment", 1),
         ("e) Drought: a prolonged period of below-normal rainfall that leaves too little soil water for crops (meteorological, agricultural, hydrological drought), reducing growth and yield", 1)],
        """a) Plant disease is any harmful change in the normal structure, growth or functions of a plant, caused by continuous irritation from a pathogen (fungus, bacterium, virus, nematode) or an abiotic factor (nutrient deficiency, frost, pollution), which shows as symptoms and reduces yield or quality.
b) Global warming is the long-term rise in the Earth's average surface temperature caused mainly by increasing greenhouse gases (carbon dioxide, methane, nitrous oxide) from burning fossil fuels, deforestation and some farming practices, which trap heat in the atmosphere and drive climate change.
c) Permanent wilting point is the soil moisture content at which plants wilt and cannot recover even if placed in a saturated atmosphere; it corresponds to a soil water potential of about -15 bar (-1.5 MPa) and is the lower limit of plant-available water (field capacity is the upper limit).
d) Integrated Pest Management (IPM) is an ecological approach that combines all suitable methods - resistant varieties, cultural practices, mechanical and physical control, biological control and need-based, safe use of pesticides - to keep pest populations below the economic threshold level while protecting people, natural enemies and the environment.
e) Drought is a prolonged period of deficient rainfall compared with normal, causing a shortage of soil water for crops (agricultural drought) and of water in rivers and springs (hydrological drought), leading to crop stress and loss of yield."""),
    saq(3, T, "Explain the disease triangle. How do you manage disease by manipulating the environment? (5 marks)",
        [("Disease triangle: disease develops only when a susceptible host, a virulent pathogen and a favourable environment occur together (for enough time); removing or weakening any side prevents or reduces disease; sketch of the triangle", 2),
         ("Managing the environment: adjust sowing/ planting time to escape favourable weather; spacing, pruning and training for air flow and less humidity; good drainage, avoid waterlogging and overhead irrigation, raised beds; crop rotation, field sanitation, removal of residues; soil pH (e.g. liming for club root), balanced fertilisation; mulching; protected cultivation - ventilation and humidity/ temperature control in greenhouses; proper storage conditions (dry, cool) after harvest", 3)],
        """The disease triangle shows that a plant disease develops only when three factors occur together: a susceptible host, a virulent (disease-causing) pathogen in sufficient amount, and an environment favourable for infection and disease development (temperature, humidity, leaf wetness, soil moisture, pH). Time is sometimes added as a fourth factor (the disease tetrahedron). If any one side is missing or weakened, the disease does not occur or is less severe, so management aims at one or more sides.
Managing disease by manipulating the environment: (1) adjust sowing or planting time so the susceptible stage avoids weather that favours the pathogen (e.g. avoiding peak monsoon humidity for late blight); (2) wider spacing, pruning, training and weeding to improve air circulation and sunlight and reduce leaf wetness and humidity; (3) good drainage, raised beds and avoiding waterlogging and overhead irrigation to reduce root rots and damping off; (4) crop rotation, removal and destruction of infected residues and field sanitation to lower the inoculum in the field environment; (5) correcting soil conditions - liming acid soil against club root, balanced fertiliser and organic matter for healthy plants; (6) mulching to stop soil splash; (7) in greenhouses, ventilation, heating and humidity control to prevent fungal diseases; (8) drying and storing produce in cool, dry, clean stores to prevent storage rots."""),
    saq(4, T, "Define agro-meteorology. How could it help Bhutanese farmers to increase crop production? (5 marks)",
        [("Definition: the study of weather and climate (temperature, rainfall, humidity, wind, radiation, frost) and their interaction with crops, livestock and farming, and the use of this knowledge in agriculture", 1),
         ("Help to farmers: weather-based crop calendars (sowing, transplanting, harvesting); agro-met advisories and early warning of hail, heavy rain, dry spells, frost, floods; irrigation scheduling; pest and disease forecasting (e.g. late blight, rice blast) for timely spraying; choice of crops/ varieties and zones suited to the climate; climate-smart adaptation; crop insurance and planning of fertiliser/ pesticide application in good weather - together reducing losses and raising yields", 4)],
        """Agro-meteorology (agricultural meteorology) is the branch of science that studies weather and climate - rainfall, temperature, humidity, wind, solar radiation, frost and hail - and their effects on crops, livestock, soils, pests and farm operations, and applies this knowledge to agricultural planning and practice.
It can help Bhutanese farmers raise production in several ways: (1) Crop calendars based on local weather data guide the best time for sowing, transplanting and harvesting in each agro-ecological zone (e.g. timing rice transplanting with the onset of the monsoon). (2) Agro-met advisories and early warnings of heavy rainfall, hailstorms, dry spells, frost and floods let farmers protect crops, harvest early or delay operations. (3) Irrigation scheduling based on rainfall and evapotranspiration saves scarce water. (4) Pest and disease forecasting (e.g. late blight of potato, rice blast) from temperature and humidity allows timely, need-based spraying and fewer losses. (5) Climate information helps choose suitable crops and varieties for each zone and adapt to climate change (drought-tolerant or early varieties, shifting crops to higher altitudes). (6) Timing fertiliser and pesticide application to avoid rain wash-off, and planning post-harvest drying and storage. Shared by radio, television, SMS and extension agents, such information reduces risk and losses and increases yields and incomes."""),
]
C1 = """CASE I
Sustainable agriculture consists of environment friendly methods of farming that allow the production of crops or livestock without damage to human or natural systems. Organic farming is one of the several approaches found to meet the objectives of sustainable agriculture and it is gaining momentum worldwide mainly due to its clean production approaches, which contributes to environment health and healthy food system. As such, Bhutan has set a vision to adopt fully organic production system. In this context, please answer the following:"""
C2 = """CASE II
Covid-19 pandemic has been unprecedented and it has impacted all aspect of global affairs including the food system. Bhutan was not exceptional as the pandemic has disrupted our food production, accessibility and supply arrangement. At the same time, it has also presented us the opportunities to strengthen our food system and need to enhance food self-sufficiency goal. In this scenario, please describe and discuss the following;"""
Q += case("agriculture2021", 1, T, C1, items=[
    ("1. Explain in detail the four guiding principles of organic farming.", 20,
     [("Principle of health: organic agriculture should sustain and enhance the health of soil, plants, animals, humans and the planet as one and indivisible - healthy soil gives healthy crops, animals and people; avoid synthetic fertilisers, pesticides, growth hormones, antibiotics and GMOs that may harm health", 5),
      ("Principle of ecology: based on living ecological systems and cycles - work with them, emulate and sustain them; recycling of nutrients and organic matter, crop rotation, biodiversity, adapted to local conditions, landscape and habitat conservation", 5),
      ("Principle of fairness: build relationships that ensure fairness with regard to the common environment and life opportunities - fair to farmers, workers, processors, traders and consumers; good quality of life; animal welfare (natural behaviour); fair trade and resource use for future generations", 5),
      ("Principle of care: managed in a precautionary and responsible manner to protect the health and well-being of current and future generations and the environment; prudence about new technologies (e.g. GMOs); use of scientific and traditional knowledge", 5)],
     """The International Federation of Organic Agriculture Movements (IFOAM - Organics International) sets four principles that guide organic farming.
(1) Principle of health: organic agriculture should sustain and enhance the health of soil, plants, animals, humans and the planet as one and indivisible. Health of individuals and communities cannot be separated from the health of ecosystems: healthy soils produce healthy crops that support the health of animals and people. Organic farming therefore avoids synthetic fertilisers and pesticides, veterinary drugs used routinely, growth hormones, GMOs and additives that may have adverse health effects, and aims at nutritious, high-quality food and prevention rather than cure.
(2) Principle of ecology: organic agriculture should be based on living ecological systems and cycles, work with them, emulate them and help sustain them. Production follows ecological processes and recycling: soil fertility is built with compost, farmyard manure, green manure, legumes and crop rotation; pests are managed through biodiversity, natural enemies and habitat; inputs are reduced by reuse and recycling; and practices are adapted to local conditions, culture and scale, protecting landscapes, water, air and wildlife.
(3) Principle of fairness: organic agriculture should build on relationships that ensure fairness with regard to the common environment and life opportunities. This means equity, respect, justice and stewardship among all people involved - farmers, workers, processors, traders and consumers - a good quality of life, fair prices and trade, and food sovereignty. It also extends to animals: they should be kept in conditions that allow their natural behaviour and well-being. Natural and environmental resources should be used fairly and kept for future generations.
(4) Principle of care: organic agriculture should be managed in a precautionary and responsible manner to protect the health and well-being of current and future generations and the environment. New technologies are assessed carefully before adoption and risky ones (e.g. GMOs) are rejected; decisions draw on both science and practical, traditional and indigenous knowledge; and transparency and participation guide choices.
Together these principles describe organic farming not just as 'no chemicals' but as a whole system that is healthy, ecological, fair and careful - in line with Bhutan's values of environmental conservation and Gross National Happiness."""),
    ("2. Discuss challenges and opportunities for organic sector development for Bhutan.", 30,
     [("Production challenges: lower yields during and after conversion, pests/ diseases and weeds without synthetic chemicals, shortage and bulkiness of organic manure/ compost and certified organic inputs (seeds, biopesticides), labour shortage from rural-urban migration, small fragmented steep land, wildlife damage, climate risks - threatening food self-sufficiency", 8),
      ("Market, certification and institutional challenges: certification and inspection costs, limited labs/ capacity, weak market links and price premium, small volumes and inconsistent supply, competition with cheap imported (non-organic) food, consumer awareness, research and extension capacity, policy coordination, finance", 7),
      ("Opportunities: much farming already traditional/ low input ('organic by default'), clean environment and strong conservation policy, GNH values and political commitment, Brand Bhutan for niche/ high-value exports (e.g. lemongrass oil, mushrooms, red rice, buckwheat, cardamom, ginger, honey, quinoa), eco/ agri-tourism, health benefits and rising domestic and global demand, youth and farmer groups/ cooperatives, local resources for compost and biopesticides", 9),
      ("Way forward/ balanced view: phased, crop- and area-wise conversion (organic zones/ clusters), research on organic packages, input supply, participatory guarantee systems and certification, market and value-chain support, extension and training, linking with food security", 6)],
     """Challenges: (1) Productivity: yields often fall during and after conversion, and without synthetic fertilisers and pesticides farmers struggle with soil fertility, weeds, pests and diseases (e.g. late blight, fall armyworm, citrus pests), which conflicts with the goal of food self-sufficiency. (2) Inputs: organic manure and compost are bulky, labour-intensive and limited by fewer livestock; certified organic seed, biofertilisers and biopesticides are not readily available. (3) Labour and land: farm labour shortage due to rural-urban migration and an ageing farm population, small, fragmented, steep landholdings and fallow land, and heavy crop loss to wildlife make labour-intensive organic practices hard. (4) Certification and standards: certification, inspection and residue testing need trained staff, laboratories and money; small farmers find documentation and costs difficult. (5) Markets: small and irregular volumes, poor roads and storage, lack of aggregation and processing, limited price premium in the domestic market, and competition with cheaper imported conventional food. (6) Knowledge and institutions: limited research on organic packages for different zones, few extension staff trained in organic methods, weak coordination among agencies and limited credit. (7) Climate change adds new pest and disease pressure.
Opportunities: (1) Much of Bhutan's farming, especially in remote areas, is traditional and low-input ('organic by default'), so conversion is easier than in intensive systems. (2) A clean environment, high forest cover, strong environmental policies and the philosophy of Gross National Happiness give strong political and social support. (3) 'Brand Bhutan' - pure, green and unique - can earn premium prices for niche, high-value organic products such as lemongrass oil, mushrooms (including cordyceps), red rice, buckwheat, cardamom, ginger, turmeric, honey and herbal products in export markets. (4) Growing local and global demand for safe, healthy food, and links with tourism (farmstays, organic restaurants, eco- and agri-tourism). (5) Organic farming saves foreign exchange on imported agrochemicals, protects soil, water, biodiversity and pollinators, and supports climate change adaptation and mitigation. (6) Farmer groups and cooperatives, educated youth and agri-entrepreneurs can drive organic enterprises. (7) Abundant local resources (forest litter, farmyard manure, plants for biopesticides) and traditional knowledge.
Way forward: a phased and realistic approach - start with commodities and areas where organic is easy and markets exist (organic clusters/ zones); develop research and organic production packages; ensure supply of organic seed, compost and biocontrol agents; set up affordable certification such as participatory guarantee systems alongside third-party certification; build value chains, processing, branding and market access; train farmers and extension staff; and balance the organic vision with food security so that production does not fall. In this way Bhutan can turn its natural advantages into a sustainable and profitable organic sector."""),
])
Q += case("agriculture2021", 2, T, C2, items=[
    ("1. Discuss food security and food self-sufficiency.", 5,
     [("Food security: all people at all times have physical, social and economic access to sufficient, safe and nutritious food for an active and healthy life; four pillars - availability, access, utilisation, stability", 2),
      ("Food self-sufficiency: a country produces enough of its own food to meet domestic needs (measured by the self-sufficiency ratio), with less reliance on imports", 2),
      ("Relationship: self-sufficiency is one route to food security (availability and stability) but not the same - a country can be food secure by imports, or self-sufficient yet some people food insecure", 1)],
     """Food security exists when all people, at all times, have physical, social and economic access to sufficient, safe and nutritious food that meets their dietary needs and food preferences for an active and healthy life (FAO, 1996). It has four pillars: availability (production, stocks and imports), access (income, prices, markets and roads), utilisation (nutrition, safe food, water, sanitation and health) and stability (over time and through shocks).
Food self-sufficiency means that a country meets its food needs mainly from its own production rather than from imports; it is measured by the self-sufficiency ratio - domestic production as a percentage of domestic consumption.
The two are related but different. Self-sufficiency supports food security by securing availability and stability against border closures or price shocks, as COVID-19 showed. But a country can be food secure through trade without full self-sufficiency (e.g. Singapore), and a self-sufficient country can still have hungry or malnourished people if they lack access or good nutrition. For Bhutan, which imports much of its rice, oil, meat and vegetables, raising self-sufficiency in key foods is an important part of national food security."""),
    ("2. Discuss the challenges faced by Bhutan in terms of food production, accessibility and supply due to the COVID-19 pandemic in the recent past.", 15,
     [("Production: disruption to supply of seeds, fertilisers, machinery parts and other imported inputs; movement restrictions during lockdowns at critical sowing/ harvesting times; labour constraints; reduced extension services", 5),
      ("Accessibility: loss of jobs and incomes (tourism, construction, services) reducing purchasing power; price rises of imported food; lockdowns limiting movement to markets; vulnerable groups (poor, daily wage earners, remote households) most affected", 5),
      ("Supply: heavy dependence on imports (rice, oil, meat, vegetables, dairy) exposed by border closures and trade disruption; transport and logistic bottlenecks; panic buying; perishable produce wasted when markets/ transport closed; need for food reserves and distribution arrangements during lockdowns", 5)],
     """Production: Bhutan relies on imported seeds, fertilisers, agrochemicals, feed, machinery and spare parts; border restrictions and trade disruption delayed their supply. Lockdowns and movement restrictions sometimes fell at critical times for sowing, transplanting or harvesting, and many farm activities depend on shared labour that could not move freely. Field extension, input distribution and veterinary services were slowed. Existing problems - labour shortage, fallow land, small farms and wildlife damage - made it hard to respond quickly by producing more.
Accessibility: many people lost jobs or income, especially in tourism, hotels, construction and other services, and returning Bhutanese added to the need for support; this reduced their purchasing power just as prices of some imported food rose. During lockdowns people could not easily reach shops and markets, so the government and volunteers had to organise home delivery. Poor households, daily wage earners and people in remote areas were most vulnerable.
Supply: the pandemic exposed Bhutan's heavy dependence on imports of rice, cooking oil, pulses, meat, dairy products and vegetables, particularly in winter. Border closures, quarantine rules for drivers, and transport and logistics bottlenecks disrupted the supply chain; there was panic buying and fear of shortages, so national food reserves and distribution arrangements had to be used and strengthened. At the same time, farmers in some areas could not sell perishable produce (vegetables, dairy, fruit) because markets and transport were closed, causing losses. Weak storage, cold chains, processing and market information made these problems worse."""),
    ("3. Suggest strategies and the way forward for Bhutan to achieve food self-sufficiency.", 30,
     [("Raise production and productivity: irrigation (new and renovated schemes, water harvesting, drip/ sprinkler), improved and climate-resilient seed, quality planting material, soil fertility management, mechanisation suited to terraces, protected cultivation for winter vegetables, bring fallow land back into use, land pooling/ consolidation, protection from wildlife (electric fencing)", 8),
      ("Focus on priority commodities and commercialisation: rice, maize, vegetables, potato, oil crops, pulses, eggs, dairy, meat/ fish; area-based cluster/ commercial farming, contract farming, cooperatives and farmers' groups, youth and private sector in agriculture, credit and insurance", 7),
      ("Markets, post-harvest and value chains: farm roads, market infrastructure, cold storage, processing, aggregation, buy-back/ assured markets and minimum support prices, linking producers to schools, hospitals, armed forces (institutional procurement), reduce post-harvest losses, import substitution", 6),
      ("Food reserves and resilience: national food reserves and buffer stocks, early warning, diversified diets and local foods, climate-smart agriculture, disaster preparedness", 4),
      ("Enabling environment: coherent policies and plans, research and extension, digital agriculture, budget priority, monitoring of self-sufficiency ratios, attract and train youth; balance self-sufficiency with organic/ sustainability goals", 5)],
     """(1) Increase production and productivity: expand and renovate irrigation schemes, promote water harvesting and drip or sprinkler irrigation, and keep channels maintained; supply improved, high-yielding and climate-resilient seed and quality planting material; manage soil fertility with compost, manure and balanced nutrients; promote mechanisation suited to small, steep terraces (power tillers, transplanters, mini-tillers, threshers) through hiring services; use greenhouses and protected cultivation for winter and off-season vegetables; bring fallow land back into production through land pooling, leasing and consolidation; and reduce crop loss to wildlife with electric fencing and community guarding.
(2) Focus on priority commodities and commercial farming: target the foods Bhutan imports most - rice, vegetables, potato, maize, pulses and oilseeds, eggs, dairy, meat and fish - through area-based clusters, commercial farms and contract farming; organise farmers into cooperatives and groups to share labour and machinery and to bargain better; attract youth, returning workers and private investors into agriculture with land access, credit, subsidies, crop and livestock insurance, and training.
(3) Strengthen markets, post-harvest handling and value chains: build farm roads, collection centres and market sheds; develop cold storage, processing and packaging to reduce losses and extend supply into the lean season; provide assured markets through buy-back schemes, support prices and institutional procurement by schools, hospitals, the armed forces and monasteries; share market information digitally; and promote import substitution and 'buy local' campaigns.
(4) Build resilience and food reserves: maintain national food reserves and strategic stocks of rice, oil and other staples; strengthen early warning and agro-met advisories; promote climate-smart agriculture and crop diversification, including traditional crops (buckwheat, millet, barley, local rice); and prepare plans for supply during disasters and border closures, as learned from COVID-19.
(5) Enabling policies and institutions: align Five-Year Plans and policies on food and nutrition security, give agriculture higher budget priority, strengthen research and extension, and monitor self-sufficiency ratios for key foods; make farming attractive to youth with modern technology and better incomes; promote nutrition education and diverse local diets; and balance self-sufficiency with sustainability and organic goals so that natural resources are conserved. With coordinated action by government, farmers, the private sector and communities, Bhutan can steadily raise self-sufficiency in key foods and be better prepared for future shocks."""),
])
PATTERN = STANDARD
