"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Horticulture paper (the latest), so it is ADDED to the pattern. The 2021 layout already
matches it (30 MCQ x 1, 4 SAQ x 5, two 50-mark cases) except for the repeat dropped from Case II (below).
Fixes: MCQ 4 'Camellia theasinesis' -> 'Camellia sinensis'; MCQ 29 'ANNOVA' -> 'ANOVA'; MCQ 14 and 26 statement lists on
their own line.
Figure: MCQ 30 land rent graph cropped from the paper (public/papers/me/tech3-horti-2021-land-rent.png; axis labels
'Quality of Production' and 'Quality of Land' are as printed - 'Quantity' is probably meant).
Replaced by new MCQs (marked new): 1 (vertical farming and multi-tier cropping both maximise return per unit area -
two defensible answers), 6 (taste/ eating quality is itself a breeding objective, so 'tasty foods' is not clearly the
exception), 10 (mushrooms (fungi) are commonly classed as vegetables and 'berries' is not a standard vegetable group -
no single defensible answer), 15 (Bhutanese traditional-medicine uses of Rosa, Primula, Cordyceps and Meconopsis could
not be confirmed), 19 (fermentation is itself a recognised principle/ method of food preservation and 'inactivating
enzymes through removal of oxygen' is doubtful - no single defensible answer; the stem is also almost the same as the
live 2023 MCQ).
Repeat (recorded as a 2021 appearance, not loaded): Case II question 4 'concept of entrepreneurship and process of
entrepreneurship development' = live 2025 Case II question 1 (concept, characteristics and process of entrepreneurship
development). Case II re-marked to keep 50: question 1 (education and training) 10 -> 15 and question 3 (image of
agriculture) 10 -> 15; questions renumbered 1-4 (the paper's 5 becomes 4).
Drawing answer: SAQ 3 (orchard layouts with a sketch).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2021, batch 1"
GROUP_TAG = "horti2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Horticulture", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Land fragmentation is one of the biggest issues in Bhutan and has hampered commercialization of horticultural crops. In such case, which cropping system would you recommend to maximize return from per unit area of land?",
"opts": [
"Vertical farming system",
"Multi-tier cropping system",
"Precision farming system",
"Mixed cropping system"
]
},
{
"n": 2,
"stem": "___________________ is a Japanese National who lived for Bhutan and has played pivotal role in agriculture development in the country. He was awarded the Red Scarf by His Majesty the Fourth Druk Gyalpo in 1980.",
"opts": [
"Dasho Keiji Nishioka",
"Dasho Yuichi Tomiyasu",
"Dasho Watanabe Kozo",
"Dasho Yoichiro Ishihara"
]
},
{
"n": 3,
"stem": "The formation of seed from the maternal tissues of the ovule, avoiding the processes of meiosis and fertilization is known as",
"opts": [
"Asexual propagation",
"Chimera",
"Apomixes",
"Offsets"
]
},
{
"n": 4,
"stem": "Which one of the following crops is not a plantation crop?",
"opts": [
"Citrullus vulgaris",
"Areca catechu",
"Cocos nucifera",
"Camellia theasinesis"
]
},
{
"n": 5,
"stem": "All of the following sentences are correct, EXCEPT",
"opts": [
"Golden apple can be planted as a pollinizer for commercial apple production.",
"Avocado is a potential fruit crop for commercialization and can be grown in temperate region.",
"Hazelnut is cultivated in Bhutan by FDI Company.",
"Fuyu and Jiro are two varieties of Japanese persimmon."
]
},
{
"n": 6,
"stem": "Plant breeding is a very long and strenuous process. However, plant breeders spend lots of time and effort to develop following traits in new crop varieties, EXCEPT",
"opts": [
"Resistant to pests and diseases.",
"Resilient to climate change.",
"Good quality and high yielding crop varieties.",
"To produce tasty foods."
]
},
{
"n": 7,
"stem": "Why are the raised beds encouraged for vegetable gardening and especially for nursery raising?",
"opts": [
"Good drainage.",
"Easy cultural operations.",
"Raised beds warm up more quickly in spring.",
"All of the above."
]
},
{
"n": 8,
"stem": "Government grant paid to the farmers to supplement income and influence the overall cost and supply of certain commodities is known as",
"opts": [
"Buy back scheme",
"Subsidy scheme",
"Cost-sharing mechanism",
"Compensation"
]
},
{
"n": 9,
"stem": "Following are the nutrient deficiencies producing distinct color changes in foliage of vegetables. Which nutrient deficiency symptom described below do not match with the element?",
"opts": [
"New leaves develop light yellow color, first between veins. Later entire leaves become yellow----Iron",
"New leaves abnormally small and mottled with yellow, or uniformly chlorotic. Necrotic or dead areas are common----Zinc",
"Chlorosis first appears between veins of old leaves while veins remain green. Leaves become brittle and margins curl upward----Magnesium",
"Retarded growth with stems slender, fibrous and hard. Normal green of leaves fades to solid pattern of yellowish green----Zinc"
]
},
{
"n": 10,
"stem": "Vegetables are classified into following groups, EXCEPT",
"opts": [
"Fungi",
"Roots",
"Fruits",
"Berries"
]
},
{
"n": 11,
"stem": "Application of _____________________in horticulture help farmers to achieve increased production and reduce costs by enabling better management of land resources.",
"opts": [
"Artificial intelligence",
"Geographic information system",
"Drip irrigation system",
"Protected cultivation"
]
},
{
"n": 12,
"stem": "What is the difference between formal and informal garden?",
"opts": [
"Formal garden is based on geometric shapes.",
"Informal garden is looser and generally uses only natural materials.",
"Formal garden will have high degree of symmetry.",
"All of the above"
]
},
{
"n": 13,
"stem": "Which of the following is not a breeding technique to improve horticultural crops?",
"opts": [
"Introduction",
"Vernalization",
"Selection",
"Emasculation"
]
},
{
"n": 14,
"stem": "Which of the following are not experimental design method for horticultural crop research? (I: Symmetric, II: Split-plot, III: Buffer zoning, IV: Randomized complete block)",
"opts": [
"I & III",
"II & III",
"I & IV",
"All of the above"
]
},
{
"n": 15,
"stem": "The part of the plants used and its medical properties are mentioned below: Which one of the following is NOT TRUE?",
"opts": [
"Rosa macrophylla: The berry is used as an antidote and relieves constipation.",
"Primula sp.: Whole part of the plant is used for healing wounds and inflammation.",
"Cordyceps sinensis: Stem is used and contains anti-bleeding and anti-inflammatory properties.",
"Meconopsis simplicifolia: Whole part of the plant is used and contains anti-malarial property and alleviates liver cirrhosis."
]
},
{
"n": 16,
"stem": "Market is one of the biggest issues that has contributed to huge postharvest losses in horticultural crops? As a Horticulturist, which one of the following strategies would you recommend to solve such issues?",
"opts": [
"Market-led production",
"Production-led market",
"Farmer-led production",
"Consumer-led production"
]
},
{
"n": 17,
"stem": "Which of the following is wild-edible mushroom?",
"opts": [
"Russula rosacea (Pers.)",
"Stropharia semiglobata (Batsch)",
"Amanita rubrovolvata S.",
"Lactarius deliciosus (L.)"
]
},
{
"n": 18,
"stem": "Which of the following crop variety is INCORRECT?",
"opts": [
"Apple-----------------Royal delicious",
"Pear-------------------Hosui",
"Persimmon-----------G9",
"Potato-----------------Desiree"
]
},
{
"n": 19,
"stem": "All of the following are the principles of food preservation, EXCEPT",
"opts": [
"Removal of micro-organisms through radiation.",
"Inactivating enzymes through removal of oxygen.",
"Incorporating yeast for fermentation.",
"Delaying of chemical reactions."
]
},
{
"n": 20,
"stem": "Crop diseases are nuisance to the growers causing huge economic losses. Which one of the following diseases associated with given horticultural crops is CORRECT?",
"opts": [
"Apple------Woolly aphids",
"Citrus------Fruit fly",
"Peach------leaf curl",
"All of the above"
]
},
{
"n": 21,
"stem": "A physiological disorder with un-developed leaf blades, large bare midrib and ruffled and distorted leaves is known as",
"opts": [
"Malformation",
"Whiptail",
"Fasciation",
"Albinism"
]
},
{
"n": 22,
"stem": "A special horticultural practice in which terminal growing portion of a plant is removed to encourage production of axillary branches and also to control the height is known as",
"opts": [
"De-suckering",
"Disbudding",
"Pinching",
"Thinning"
]
},
{
"n": 23,
"stem": "Which of the following is not a fundamental principle of plant disease management?",
"opts": [
"Exclusion",
"Eradication",
"Protection",
"Alleviation"
]
},
{
"n": 24,
"stem": "The phases of different project management are matched with the relevant activities. Which one of the following is not correctly matched?",
"opts": [
"Project initiation phase: Create business case and complete project charter",
"Project planning phase: Define project scope, set a budget baseline",
"Project execution phase: Create project plans and define roles and responsibilities",
"Project Monitoring phase: Track effort and costs and ensure adherence to project plans"
]
},
{
"n": 25,
"stem": "What is N:P:K ratio of Suphala that is being widely used by the Bhutanese farmers?",
"opts": [
"15:20:30",
"15:15:15",
"20:20:20",
"30:30:30"
]
},
{
"n": 26,
"stem": "Which of the following is types of ecosystem services? (I: Provisioning, II: Regulating, III: Cultural, IV: Supporting)",
"opts": [
"I &II",
"II & III",
"I & IV",
"All of the above"
]
},
{
"n": 27,
"stem": "A measuring device used to measure the amount of actual evapotranspiration released by plants is known as",
"opts": [
"Evapometer",
"Transpirometer",
"Lysimeter",
"Refractometer"
]
},
{
"n": 28,
"stem": "__________________ is an enzyme involved in the first major step of carbon fixation, a process by which atmospheric carbon dioxide is converted by plants and other photosynthetic organisms to energy-rich molecules like glucose.",
"opts": [
"Rubisco",
"Carboxylate",
"Nicotinamide",
"Phospholate"
]
},
{
"n": 29,
"stem": "A statistical test used to determine whether two population means are different when the variances are known and the sample size is large is known as",
"opts": [
"Z-test",
"T-test",
"ANNOVA test",
"Chi-square test"
]
},
{
"n": 30,
"stem": "Following figure demonstrates land rent theory formulated by which one of the following renowned economists?",
"opts": [
"Karl Marx",
"Joseph Stiglitz",
"David Ricardo",
"Milton Friedman"
]
}
]"""
FIX = {4: {"opts": ["Citrullus vulgaris", "Areca catechu", "Cocos nucifera", "Camellia sinensis"]},
       14: {"stem": "Which of the following are not experimental design method for horticultural crop research?\n(I: Symmetric, II: Split-plot, III: Buffer zoning, IV: Randomized complete block)"},
       26: {"stem": "Which of the following is types of ecosystem services?\n(I: Provisioning, II: Regulating, III: Cultural, IV: Supporting)"},
       29: {"opts": ["Z-test", "T-test", "ANOVA test", "Chi-square test"]},
       30: {"image": "/papers/me/tech3-horti-2021-land-rent.png"}}
KEY = {
    2: ("a", "Dasho Keiji Nishioka, Japanese agricultural expert in Bhutan from 1964 until his death in 1992, received the title of Dasho (red scarf) from the Fourth Druk Gyalpo in 1980."),
    3: ("c", "Apomixis: seed formed from maternal tissue of the ovule without meiosis and fertilisation."),
    4: ("a", "Citrullus vulgaris (C. lanatus) is watermelon, a vegetable crop; areca nut, coconut and tea are plantation crops."),
    5: ("b", "Avocado is a subtropical crop (frost-sensitive); it is not suited to temperate regions. Golden Delicious is a good apple pollinizer, Mountain Hazelnuts is an FDI company in Bhutan, Fuyu and Jiro are Japanese persimmons."),
    7: ("d", "Raised beds drain well, make operations easy and warm up faster in spring - all are reasons."),
    8: ("b", "A subsidy is a government payment that supplements income and lowers the cost of a commodity or input."),
    9: ("d", "Slender, fibrous, hard stems with leaves fading to yellowish green is a nitrogen/ sulphur-type symptom, not zinc; the other three pairs are correct."),
    11: ("b", "GIS maps and analyses land resources (soil, slope, land use) for better land management and planning."),
    12: ("d", "Formal gardens are geometric and symmetrical; informal gardens are looser and use natural forms and materials."),
    13: ("b", "Vernalization is a cold treatment to induce flowering, not a breeding method; introduction, selection and emasculation (for hybridisation) are."),
    14: ("a", "Split-plot and RCBD are experimental designs; 'symmetric' and 'buffer zoning' are not."),
    16: ("a", "Market-led production: grow what the market demands, which cuts unsold produce and post-harvest losses."),
    17: ("d", "Lactarius deliciosus (saffron milk cap) is a well-known edible wild mushroom; Amanita rubrovolvata is poisonous, the other two are not eaten."),
    18: ("c", "G9 (Grand Naine) is a banana variety, not a persimmon; Royal Delicious (apple), Hosui (pear) and Desiree (potato) are correct."),
    20: ("c", "Peach leaf curl (Taphrina deformans) is a disease; woolly aphid and fruit fly are insect pests."),
    21: ("b", "Whiptail (molybdenum deficiency, e.g. cauliflower): leaf blades undeveloped, large bare midrib, ruffled distorted leaves."),
    22: ("c", "Pinching removes the growing tip to encourage axillary branches and control height."),
    23: ("d", "Principles of disease management are exclusion, eradication, protection, resistance (immunisation), avoidance and therapy - not 'alleviation'."),
    24: ("c", "Project plans, roles and responsibilities are created in the planning phase, not the execution phase."),
    25: ("b", "Suphala is a 15:15:15 NPK complex fertiliser."),
    26: ("d", "The Millennium Ecosystem Assessment lists provisioning, regulating, cultural and supporting services."),
    27: ("c", "A lysimeter measures actual evapotranspiration from a soil-plant block."),
    28: ("a", "Rubisco (ribulose-1,5-bisphosphate carboxylase/oxygenase) fixes CO2 in the first step of the Calvin cycle."),
    29: ("a", "The Z-test compares means when population variances are known and samples are large."),
    30: ("c", "David Ricardo's differential rent theory: rent is the surplus of better land over marginal (no-rent) land."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Growing tall, shade-tolerant and short crops together in layers on the same land (e.g. areca nut with black pepper and pineapple) is called", ["multi-tier (multi-storey) cropping", "monocropping", "relay cropping", "shifting cultivation"], "a",
            "Multi-tier cropping uses vertical space with crops of different heights growing together."),
    new_mcq(2, T, "Crossing two genetically different parents to combine their desirable traits in one variety is called", ["hybridisation", "vernalisation", "stratification", "scarification"], "a",
            "Hybridisation combines genes of two parents; vernalisation, stratification and scarification are seed or flowering treatments."),
    new_mcq(3, T, "Carrot, radish and beetroot belong to which group of vegetables?", ["Root vegetables", "Leafy vegetables", "Cole crops", "Cucurbits"], "a",
            "Their edible part is the swollen root, so they are root vegetables."),
    new_mcq(4, T, "The caterpillar fungus collected from the high alpine meadows of Bhutan is", ["Ophiocordyceps (Cordyceps) sinensis", "Ganoderma lucidum", "Pleurotus ostreatus", "Agaricus bisporus"], "a",
            "Ophiocordyceps sinensis grows on ghost moth larvae in alpine meadows; the others are cultivated mushrooms."),
    new_mcq(5, T, "Heating food to destroy micro-organisms and inactivate enzymes, as in pasteurisation and canning, works on which principle of food preservation?", ["Use of heat", "Use of low temperature", "Removal of moisture", "Addition of sugar"], "a",
            "Pasteurisation, blanching and canning preserve food by heat treatment."),
    saq(1, T, "What is SWOT analysis? Write two advantages and two limitations each of SWOT analysis in Project Management. (5 marks)",
        [("SWOT: a planning tool that lists internal Strengths and Weaknesses and external Opportunities and Threats of a project or organisation", 1),
         ("Two advantages, e.g. simple and low cost; gives a clear overview for decisions/ strategy; involves the team; identifies risks early; builds on strengths and opportunities", 2),
         ("Two limitations, e.g. subjective/ opinion-based; only lists factors and does not rank or weigh them; static snapshot; may oversimplify; gives no action plan by itself", 2)],
        "SWOT analysis is a strategic planning tool that examines the internal Strengths and Weaknesses and the external Opportunities and Threats of a project, organisation or enterprise, usually in a 2 x 2 matrix, so that plans build on strengths, correct weaknesses, use opportunities and guard against threats. Advantages in project management: (1) it is simple, quick and cheap, needing no special data or software; (2) it gives a clear overall picture of the project's situation and helps in setting objectives and strategies and in identifying risks early; it also brings stakeholders together. Limitations: (1) it is subjective - the lists depend on the opinions of the people involved and may be biased; (2) it only lists factors without ranking, weighting or quantifying them, and it is a snapshot in time that gives no action plan by itself, so it must be followed by detailed planning."),
    saq(2, T, "Describe in brief the different types of vegetable gardening. (5 marks)",
        [("Kitchen/ home (nutrition) garden - for the family's own needs", 1), ("Market garden - near towns, many vegetables for the local market", 1),
         ("Truck garden - specialised crops in large areas for distant markets", 1), ("Vegetable forcing/ protected cultivation (polyhouse, off-season) and vegetable growing for processing", 1),
         ("Others: vegetable seed production, floating garden, container/ roof-top/ vertical garden", 1)],
        "Kitchen (home or nutrition) garden: a small plot near the house where several vegetables are grown in succession to supply the family with fresh vegetables all year. Market garden: grown near towns and cities, producing many kinds of vegetables intensively for the local market. Truck garden: large-scale production of one or a few vegetables in areas with suitable soil and climate for distant markets, transported by trucks. Vegetable forcing: growing vegetables out of their normal season in polyhouses, greenhouses or tunnels to get high off-season prices. Vegetables for processing: large areas of crops such as tomato, chilli or peas grown under contract for canning or processing factories. Vegetable seed production: crops grown to produce seed. Others: floating gardens (on water bodies), and container, roof-top and vertical gardens in towns."),
    saq(3, T, "Describe the different types of orchard layouts with a simple sketch. (5 marks)",
        [("Square system: trees at the corners of a square, equal row and plant spacing; easy layout and cultivation in two directions", 1),
         ("Rectangular system: rows wider than plant spacing; room for intercrops and machinery", 1), ("Quincunx (diagonal): square plus one filler tree in the centre of each square - nearly double the trees", 1),
         ("Triangular and hexagonal (equilateral triangle; six trees around one) - about 15% more trees than square", 1), ("Contour system on hill slopes - trees along contour lines/ terraces to control erosion; sketches labelled", 1)],
        "Square system: trees are planted at the four corners of a square, with equal distance between rows and between plants (e.g. 6 m x 6 m); simple to lay out and cultivate in both directions. Rectangular system: trees at the corners of a rectangle, with rows wider than the spacing within a row; leaves space for intercrops and machines. Quincunx (diagonal) system: a square layout with one extra (filler) tree in the centre of each square, nearly doubling the number of trees; fillers such as papaya or guava are removed later. Triangular system: trees at the corners of triangles, with plants in alternate rows staggered. Hexagonal system: trees at the corners of equilateral triangles, so each tree is surrounded by six others at equal distance - about 15% more trees than the square system, but harder to lay out and cultivate. Contour system: on hill slopes, trees are planted along contour lines or terraces to reduce soil erosion - common in Bhutan. Sketch: dots for trees on square, rectangle, square-with-centre, staggered triangle/ hexagon patterns and along curved contour lines, labelled.",
        issues=DRAW),
    saq(4, T, "Describe at least five different cultural control of pests. (5 marks)",
        [("Any five, 1 mark each with a short description: crop rotation; field sanitation/ removal of crop residues and alternate hosts; deep ploughing/ tillage to expose pests; adjusting sowing/ planting and harvest time; resistant varieties; trap crops/ intercropping; proper spacing and balanced fertiliser/ irrigation; pruning and destruction of infested parts; clean planting material", 5)],
        "(1) Crop rotation: growing unrelated crops in turn breaks the life cycle of pests that attack one crop. (2) Field sanitation: removing and destroying crop residues, fallen fruit, weeds and alternate hosts where pests survive. (3) Deep summer ploughing and tillage: exposes soil-borne pupae and larvae to sun and birds. (4) Changing sowing or harvest time so the crop's susceptible stage avoids the pest's peak. (5) Trap crops and intercropping: e.g. marigold or mustard to attract pests away from the main crop. Others: resistant varieties, proper plant spacing and balanced fertiliser (too much nitrogen attracts sucking pests), water management, pruning and destroying infested shoots and fruit, and using clean, pest-free planting material."),
]
C1 = """CASE I
Contemporary agriculture is both victim and driver of climate change. When we look at the bigger picture, it becomes clear that contemporary agriculture in a painfully ironic way, is accelerating climate change and at the same time suffering the damages resulting from climate change. (Excerpt from reNature)."""
C2 = """CASE II
Agriculture and youth employment, the missing link: The agricultural sector has a huge potential to create jobs but needs to polish its image in order to attract more young people. To do this, governments should provide relevant education and training."""
Q += case("horti2021", 1, T, C1, items=[
    ("1. What are the climate challenges do you foresee as a result of contemporary agricultural practices? How will you solve such challenges?", 10,
     [("Challenges: greenhouse gases - CO2 from deforestation/ land clearing and fuel, methane from livestock and flooded rice, nitrous oxide from synthetic fertiliser; soil degradation and loss of soil carbon; biodiversity loss from monocultures and chemicals; water overuse", 5),
      ("Solutions: climate-smart agriculture - efficient fertiliser use, organic manure/ composting, conservation tillage and cover crops, agroforestry, improved rice and livestock management (AWD, feed, manure/ biogas), integrated pest management, efficient irrigation, renewable energy, reduced food loss", 5)],
     "Contemporary (intensive) agriculture contributes to climate change in several ways: clearing forests and grassland for farms releases stored carbon; ploughing and monocropping deplete soil organic carbon; synthetic nitrogen fertilisers release nitrous oxide; livestock (enteric fermentation) and flooded rice fields release methane; machinery, irrigation pumps, fertiliser manufacture and long-distance transport burn fossil fuels. It also degrades soils, reduces biodiversity and overuses water, making farms less resilient. Solutions (climate-smart agriculture): apply fertiliser according to soil tests and use compost, farmyard manure and green manure; use minimum tillage, mulching and cover crops to build soil carbon; plant trees on farms (agroforestry, orchards); manage rice with alternate wetting and drying and improve livestock feeding and manure management (biogas); use integrated pest management; adopt drip/ sprinkler irrigation and solar pumps; diversify crops; and reduce food loss and waste."),
    ("2. The environmentalists argue that agro-forestry may be a new weapon to fight climate challenges. Do you agree or disagree? Provide your justifications.", 10,
     [("Stand taken (agree, with conditions)", 1), ("Mitigation: trees store carbon in biomass and soil; less pressure on forests; less fertiliser need (N-fixing trees)", 4),
      ("Adaptation: shade and microclimate, windbreaks, soil and water conservation on slopes, diversified income (fruit, fodder, timber), resilience to crop failure; biodiversity", 4), ("Limitations: competition for light/ water, slow returns, need for planning and species choice", 1)],
     "Agree. Agroforestry - growing trees with crops and/ or livestock - helps both mitigation and adaptation. Mitigation: trees capture carbon in wood, roots and soil organic matter; nitrogen-fixing trees reduce the need for synthetic fertiliser; fuelwood and fodder from farm trees reduce pressure on natural forests. Adaptation: trees moderate temperature and provide shade, act as windbreaks, reduce soil erosion and landslides on Bhutan's steep slopes, improve infiltration and soil fertility, and diversify farm income with fruit, nuts, fodder and timber, so a bad season for one crop does not ruin the farmer. They also support biodiversity and pollinators. It is not a complete solution: trees compete with crops for light and water, returns are slow, and the right species and spacing must be chosen - but well-designed agroforestry (e.g. fruit trees with vegetables, cardamom under shade trees) is an effective tool against climate change."),
    ("3. Please explain in brief how climate change is currently impacting horticulture production in Bhutan?", 10,
     [("Erratic rainfall and drought/ drying water sources - irrigation shortage; heavy rain, flash floods, landslides, hailstorms and windstorms damage crops", 3),
      ("Rising temperature: shifts in suitable altitude (e.g. apple/ temperate fruits, upward movement of crops), insufficient chilling, early flowering, poor fruit set", 3),
      ("New and more pests and diseases (e.g. citrus greening/ HLB spread upward, fall armyworm, fruit flies); lower yield and quality, post-harvest losses, income loss", 3), ("Bhutan-specific examples", 1)],
     "Climate change affects horticulture in Bhutan in several ways. Erratic, more intense rainfall and longer dry spells: water sources and irrigation channels dry up in the dry season, while heavy monsoon rain causes flash floods, landslides and soil loss; hailstorms and windstorms damage fruit and vegetables. Rising temperatures: crops such as apple need winter chilling, and warmer winters at lower altitudes reduce flowering and fruit set, so suitable zones shift to higher altitudes; early flowering exposes blossoms to late frost. Pests and diseases: warmer conditions favour pests and diseases and let them spread to higher elevations - e.g. citrus greening (HLB) and its psyllid vector, fruit flies, and new invasive pests such as fall armyworm. The result is lower and less predictable yields, poorer quality, more post-harvest losses and less income for farmers, especially smallholders who depend on rain-fed farming."),
    ("4. Do you think organic agriculture is one of the solutions to combat climate crisis? Provide your views.", 10,
     [("Stand taken with reasons", 1), ("For: no synthetic nitrogen (less N2O and fossil energy for manufacture), builds soil organic carbon (compost, cover crops), diverse rotations and agroforestry, biodiversity, resilience to drought", 6),
      ("Limits: generally lower yields - may need more land; manure management emissions; needs to be combined with other climate-smart practices", 3)],
     "Yes, it is one of the solutions, though not the only one. Organic agriculture avoids synthetic nitrogen fertilisers, whose manufacture uses much fossil energy and whose use releases nitrous oxide. It builds soil organic matter through compost, manure, green manure, cover crops and rotations, which stores carbon and improves water-holding capacity, making farms more resilient to drought and heavy rain. Diverse crops, agroforestry and the absence of synthetic pesticides support biodiversity and pollinators, and local production for local markets reduces transport. However, organic yields are often lower, so more land may be needed for the same output, and poorly managed manure can still emit greenhouse gases. Organic agriculture is therefore best combined with other climate-smart practices such as efficient irrigation, improved varieties and reduced food waste."),
    ("5. Is it possible for Bhutan to go 100% organic in the next 20 years? Briefly write down some of the challenges in organic agriculture.", 10,
     [("Reasoned view (e.g. possible only in phases/ for selected crops and areas; full 100% difficult) with reasons", 3),
      ("Challenges: lower yields and food security/ import dependence; pests and diseases without chemicals; shortage of organic manure/ inputs and labour; certification, standards and cost; markets and premium prices; farmer knowledge and extension; human-wildlife conflict and fallow land reduce production", 7)],
     "View: Bhutan already uses relatively few agrochemicals and has long aimed at organic farming, so going organic is possible for many crops and areas, but reaching 100% in 20 years is very difficult without risking food security; a phased approach - organic by default where feasible, starting with high-value crops and suitable districts - is more realistic. Challenges: (1) lower yields at first, while Bhutan already imports much of its food; (2) controlling pests, diseases and weeds without synthetic chemicals; (3) not enough organic manure, compost and bio-inputs, and labour shortage on farms; (4) certification and standards are costly and need laboratories and inspection; (5) markets - farmers need premium prices and assured buyers to cover higher costs; (6) farmers' knowledge and the capacity of extension services; (7) human-wildlife conflict, fallow land and rural-urban migration already reduce production."),
])
Q += case("horti2021", 2, T, C2, items=[
    ("1. What types of education and trainings do you think is required to attract young people in agriculture?", 15,
     [("Formal education: agriculture in school curricula (school agriculture programme), diplomas and degrees with practical, business-oriented content (e.g. CNR), modern technology", 4),
      ("Technical/ vocational training: commercial horticulture, protected cultivation, nursery, mechanisation, irrigation, post-harvest and processing, organic farming", 4),
      ("Business and entrepreneurship: farm business planning, marketing, finance and credit, value chains, digital/ e-marketing; Agriculture 4.0 (ICT, sensors, drones)", 4), ("Practical approaches: farm attachments/ internships, incubation centres, demonstration farms, mentoring and study tours", 3)],
     "Young people are attracted when farming is shown as a modern, profitable business. Formal education: agriculture and school gardens in school curricula; practical, business-oriented diploma and degree courses (e.g. at the College of Natural Resources) that use modern technology. Technical and vocational training: commercial horticulture, protected cultivation in polyhouses, nursery and grafting, farm machinery, drip irrigation and fertigation, organic farming, post-harvest handling, processing and packaging. Business and entrepreneurship training: business plans, farm accounts, marketing and branding, access to credit, cooperatives and value chains, digital marketing and e-commerce. Modern technology (Agriculture 4.0): smart farming, sensors, drones and farm apps to reduce drudgery. Practical approaches: attachments and internships on successful commercial farms, incubation centres with land and start-up support, demonstration farms, mentoring by successful young farmers and study tours."),
    ("2. Youth unemployment is one of the national issues. How do you think agriculture sector can contribute towards alleviation of unemployment challenges in the country?", 10,
     [("Direct jobs: commercial farming on leased/ fallow land, youth groups and cooperatives, protected cultivation, livestock, nurseries", 4),
      ("Value chain jobs: input supply, mechanisation services, processing, storage, transport, marketing, export, agri-tourism", 4), ("Support needed: land, credit, markets, training; import substitution creates domestic demand", 2)],
     "Agriculture can absorb many young job-seekers. Direct jobs: commercial vegetable, fruit, mushroom, dairy and poultry farms run by youth groups and cooperatives on leased or fallow land; nurseries and protected cultivation; land development and irrigation work. Value-chain jobs: supply of seed, fertiliser and equipment; machinery hire and repair services; aggregation, grading and packing; storage and cold chains; processing (juice, jam, dried and pickled products); transport, marketing, e-commerce and export; agri-tourism and farm stays. Because Bhutan imports much of its food, import substitution creates a ready domestic market for these businesses. To make this work, youth need access to land (leasing, land pooling), affordable credit, training, assured markets and insurance."),
    ("3. How do you think the government should polish image of agriculture to attract young people into farming and other associated jobs?", 15,
     [("Make it profitable: assured markets/ buy-back, fair prices, insurance, credit, subsidies, value addition", 4), ("Modernise: mechanisation and Agriculture 4.0 to reduce drudgery; infrastructure (roads, irrigation, electric fencing against wildlife)", 4),
      ("Recognition and status: awards, media stories of successful young farmers, role models, farming as a business/ career; social protection", 4), ("Education/ policy: practical training, land access, youth schemes, linking school and college programmes to farming", 3)],
     "Farming is often seen as hard, poorly paid and low-status work. The government can change this image by: (1) making farming profitable - assured markets and buy-back schemes, fair prices, crop and livestock insurance, low-interest credit and support for processing and value addition; (2) modernising it - farm machinery and Agriculture 4.0 tools (polyhouses, drip and automated irrigation, drones, farm apps) to reduce drudgery; roads, irrigation and electric fencing to cut losses from wildlife; (3) raising its status - national awards, media coverage and social-media stories of successful young agri-entrepreneurs, role models and mentoring, presenting farming as a business career rather than a last resort; social security and housing for farmers; (4) education and policy - practical, business-oriented training, school agriculture programmes, easy access to land through leasing, and dedicated youth employment and start-up schemes in agriculture."),
    ("4. Why communication is important in agri-business management?", 10,
     [("Internal: coordination of staff and partners, clear roles, motivation, decision-making, problem solving", 3), ("External: marketing and customers (branding, advertising, feedback), suppliers, buyers and contracts, negotiation, market information", 4),
      ("Other: access to finance/ government support, extension and technology transfer, building trust and relationships, crisis/ risk management, use of ICT", 3)],
     "Communication is the link that makes an agri-business work. Internally, it coordinates workers, managers and partners, makes roles and targets clear, motivates staff, and supports problem solving and good decisions. With the market, it builds the business: advertising and branding attract customers, customer feedback improves products, and negotiation with buyers, suppliers and transporters secures good prices and contracts. It brings in information on prices, demand, weather, pests and new technology, and helps the business work with extension agents, banks and government programmes for credit and support. Good communication builds trust and long-term relationships in the value chain, helps manage risks and crises (e.g. product recalls, supply delays), and through ICT (mobile phones, social media, e-commerce) lets even small farm businesses reach wider markets."),
])
PATTERN = STANDARD
