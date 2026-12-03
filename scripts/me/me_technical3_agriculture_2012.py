"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2012 - real paper (RCSC PDF; exam held 14 Oct 2012).
The PDF is a scanned image with no text layer: every question, option and the hormone table were typed from the page images.
Standard pattern, same as the 2024 Agriculture paper (the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases (answer one).
Re-layout: Part I and Part II already match (30 x 1; 4 x 5). Each case was printed as one 50-mark essay question without marks per
part. Case 1 (ecosystems) is split into its printed asks: 1. what is an ecosystem (5); 2. forest (15), 3. aquatic (15) and
4. agricultural ecosystem (15) - features, opportunities and threats in Bhutan. Case 2 ('Bhutan is seeking to adopt 100% organic
agriculture... What is your opinion on this?') has only one printed ask, split into 1. your opinion, with the benefits and
opportunities (25) and 2. the challenges and risks and how to address them (25). Short answer 4 (match the five classes of plant
hormones with their functions) was printed as a table; it is typed as a list (a) to e) with functions (1) to (5)), wording kept.
Repeats: none. Every item was checked against the live Agriculture stems (spstems.json); live items on plant hormones (single MCQs
on cytokinin, ethylene), drip irrigation (why it is efficient), organic certification and the 17th essential nutrient are different
questions, so the 2012 items are kept.
Replaced by new MCQs of the same kind (marked new): 6 (which statement on organic agriculture is NOT true: b 'seeks to reduce
chemical inputs' and d 'synonymous with sustainable agriculture' are both untrue, and a is not strictly true either) -> N1;
11 (main purpose of pruning fruit trees: 'quality' and 'quantity' of fruit are both defensible) -> N2; 14 (share of agriculture in
Bhutan's GDP as of 2010: the 16.8% option could not be confirmed from National Statistics Bureau sources found on the web) -> N3;
23 (manure from decomposition of plants and dead animals: 'compost' is intended but 'all of them' is also arguable) -> N4;
25 (main reason for record keeping: all four options are true and overlap) -> N5; 27 (drenching is giving liquid medicine by mouth,
not 'treatment using a tube to the stomach' - the only plausible option is technically wrong) -> N6.
Checked on the web: MCQ 16 - George Bogle planted potatoes in Bhutan on his 1774 mission (Wikipedia 'Agriculture in Bhutan',
https://en.wikipedia.org/wiki/Agriculture_in_Bhutan; 'George Bogle (diplomat)', https://en.wikipedia.org/wiki/George_Bogle_(diplomat)).
MCQ 13: India is still the world's largest milk producer (FAO). MCQ 18: the first GM plant was tobacco (1983).
Fixes (typing): MCQ 7 options 'Capsicum annum' -> 'Capsicum annuum', 'Sollanum tuberose' -> 'Solanum tuberosum'; MCQ 15 'Dependant'
-> 'Dependent'; MCQ 30 'need' -> 'needs'; short answer 4 'Abscicic' -> 'Abscisic', 'Ethylenes' -> 'Ethylene'.
FLAGGED for an agriculture officer: short answer 2 b) (the fourth group of crop diseases: insect-/ vector-borne given, water-borne
accepted); short answer 2 d) OGTP = One Gewog Three Products (the 2012 MoAF strategy); Case 1 (Bhutan forest cover, protected-area
and farmland figures given as approximate); Case 2 (organic policy history: aim announced in 2012, National Organic Programme,
National Organic Flagship Programme; the 100% target date was later dropped/ revised - given in general terms).
Figures: none (the hormone table is typed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2012, batch 1"
GROUP_TAG = "agri2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Agriculture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

_M = [
    (1, "Phosphorus in plants is associated with which of the following role", ["Transfer and storage of energy", "Efficient water relationships", "Formation of essential amino acids", "Formation of cell walls"]),
    (2, "Shifting cultivation is also known as", ["Organic agriculture", "Swidden agriculture", "Conservation agriculture", "Conventional agriculture"]),
    (3, "Foal is an offspring of", ["Goat", "Horse", "Pig", "Buffalo"]),
    (4, "Which of the following is a zoonotic disease", ["Anthrax", "Foot and mouth disease", "Bovine Johne's disease", "Gid"]),
    (5, "Which of the following cattle type is associated with migratory pastoralism in Bhutan", ["Jersey", "Brown Swiss", "Siri", "Ayrshire"]),
    (6, "Which of the following is not true", ["Organic agriculture seeks to eliminate chemical and inorganic inputs", "Organic agriculture seeks to reduce chemical and inorganic inputs", "Organic agriculture seeks to promote soil micro-organisms", "Organic agriculture is synonymous with sustainable agriculture"]),
    (7, "Scientific name of tapioca is", ["Capsicum annuum", "Solanum tuberosum", "Manihot esculenta", "Triticum aestivum"]),
    (8, "World Food Day is celebrated in honour of", ["Food and Agriculture Organization", "United Nations Development Program", "World Food Program", "None of above"]),
    (9, "World Food Day is celebrated on", ["16 October", "16 November", "16 December", "16 January"]),
    (10, "Triticale is the hybrid of", ["Wheat and barley", "Wheat and oat", "Wheat and rye", "Barley and rice"]),
    (11, "What is the main purpose of pruning fruit trees?", ["To have beautiful canopy shape", "To maximize quality of fruits", "To maximize quantity of fruits", "To avoid fruit drop before harvest"]),
    (12, "When making silage for winter feeding of animals, the most important thing is to", ["Make the whole thing as anaerobic as possible", "Make the whole thing as aerobic as possible", "Aim for maximum production of butyric acid", "None of above"]),
    (13, "Which of the following country is currently the largest producer of milk", ["USA", "China", "India", "Australia"]),
    (14, "As of 2010, the share of agriculture to Bhutan's GDP is", ["7.9%", "16.8%", "22.3%", "65.8%"]),
    (15, "In analyzing the effect of fertilizer levels on yield of crops, the yield variable is", ["Independent", "Dependent", "Dummy", "Covariable"]),
    (16, "Which of the following British visitor to Bhutan is often credited with the introduction of potato in Bhutan", ["Ashley Eden", "Samuel Turner", "George Bogle", "Hooker"]),
    (17, "Which of the following person is regarded as \"Father of the Green Revolution\"", ["John Deere", "Norman Borlaug", "George Harrison Shull", "Henry A. Wallace"]),
    (18, "In which of the following crop was the first genetically modified organism produced?", ["Cotton", "Tobacco", "Soybean", "Sugarcane"]),
    (19, "Which of the following is a mixture of decomposed organic matter and is usually dark in colour?", ["Clay", "Humus", "Loam", "Podzol"]),
    (20, "Soil acidity is measured by the concentration of which ion?", ["Magnesium", "Sodium", "Hydrogen", "Calcium"]),
    (21, "Which system is commonly used to describe the colour of a soil?", ["USDA soil type table", "FAO soil classification chart", "Munsell colour chart", "Fluorimeter"]),
    (22, "The advantages of transplanting are", ["It increases crop production", "Seedlings can be planted at proper distance", "The farmer can select only the healthy seedlings", "All of above"]),
    (23, "Which of the following types of manure is obtained by the decomposition of plants and dead animals?", ["Compost", "Green manure", "Farmyard manure", "All of them"]),
    (24, "Burrowing of soil by earthworms will", ["Dissolve plant nutrients present", "Improve soil drainage, aeration and soil structure", "Help in photosynthesis and microbes living in the soil", "Provide mechanical support and nutrients to plants"]),
    (25, "The main reason for record keeping in the management of agricultural enterprises is to gain", ["Data for management analysis", "Information for production and marketing", "Information for making management decisions", "Data for determining the profitability of an enterprise"]),
    (26, "Post-harvest handling is important for maintaining and promoting product", ["Texture and ripeness", "Freshness and aroma", "Quantity and added value", "Quality and market requirements"]),
    (27, "Drenching animals is a method for", ["Separation based on performance", "Treatment using tube to the stomach", "Breeding by artificial insemination", "Marking with tags for identification"]),
    (28, "Which of the following is a common disease of poultry?", ["Mastitis", "Coccidiosis", "Scrapie", "Blackquarter"]),
    (29, "Which of the following is not an essential element for plant growth?", ["Boron", "Iodine", "Zinc", "Copper"]),
    (30, "Nitrogen fixation by legumes needs", ["Phosphorus", "Magnesium", "Calcium", "Molybdenum"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    1: ("a", "Phosphorus is part of ATP/ ADP and nucleic acids: it transfers and stores energy in the plant (also root growth and flowering)."),
    2: ("b", "Swidden ('slash and burn') is the other name for shifting cultivation - in Bhutan called tseri."),
    3: ("b", "A foal is a young horse (a colt is a young male, a filly a young female)."),
    4: ("a", "Anthrax (Bacillus anthracis) passes from animals to people by contact, eating meat or inhaling spores - a classic zoonosis. FMD, Johne's disease and gid are animal diseases (human cases are extremely rare or unproven)."),
    5: ("c", "Local Siri (Nublang) cattle herds are moved seasonally between high and low pastures; exotic dairy breeds (Jersey, Brown Swiss, Ayrshire) are kept stall-fed or semi-intensively."),
    7: ("c", "Tapioca (cassava) is Manihot esculenta; Capsicum annuum is chilli, Solanum tuberosum potato and Triticum aestivum bread wheat."),
    8: ("a", "World Food Day marks the founding of the Food and Agriculture Organization (FAO) of the United Nations on 16 October 1945."),
    9: ("a", "World Food Day is held on 16 October, the day FAO was founded in 1945."),
    10: ("c", "Triticale (x Triticosecale) is a man-made hybrid of wheat (Triticum) and rye (Secale)."),
    12: ("a", "Silage is preserved by lactic acid bacteria working without air; air lets moulds and spoilage organisms grow, and butyric acid is a sign of bad fermentation."),
    13: ("c", "India is the world's largest milk producer (FAO data), ahead of the USA."),
    15: ("b", "Yield responds to the fertiliser level, so yield is the dependent variable and fertiliser level the independent variable."),
    16: ("c", "George Bogle, sent by Warren Hastings in 1774, planted potatoes in Bhutan on his way to Tibet and is usually credited with their introduction."),
    17: ("b", "Norman Borlaug bred the high-yielding, disease-resistant semi-dwarf wheats behind the Green Revolution (Nobel Peace Prize 1970)."),
    18: ("b", "The first genetically modified plant was an antibiotic-resistant tobacco produced in 1983."),
    19: ("b", "Humus is the dark, fairly stable organic matter left after plant and animal residues decompose."),
    20: ("c", "Soil acidity (pH) is a measure of the hydrogen ion (H+) concentration: pH = -log[H+]."),
    21: ("c", "Soil colour is described with the Munsell colour chart (hue, value, chroma)."),
    22: ("d", "Transplanting allows correct spacing, use of only healthy seedlings and a shorter field period, which together raise production."),
    24: ("b", "Earthworm burrows create channels for air and water and their casts bind soil into stable aggregates."),
    26: ("d", "Good post-harvest handling keeps the produce's quality and meets market requirements (grading, packing, cooling, storage)."),
    28: ("b", "Coccidiosis (Eimeria) is a common protozoan disease of young chickens; mastitis affects dairy animals, scrapie sheep and black quarter cattle."),
    29: ("b", "Boron, zinc and copper are essential micronutrients; iodine is not essential for plants."),
    30: ("d", "Molybdenum is part of the nitrogenase enzyme that fixes nitrogen in root nodules, so legumes need it for fixation."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Under organic farming standards, which of the following inputs is generally NOT permitted?", ["Synthetic urea fertiliser", "Well-made compost", "Farmyard manure", "Green manure from a legume crop"], "a",
            "Organic standards prohibit synthetic fertilisers and pesticides such as urea; compost, farmyard manure and green manure are the basis of organic soil fertility."),
    new_mcq(2, T, "In fruit trees, 'heading back' (cutting a shoot back to a bud) usually", ["Stimulates growth of the buds just below the cut", "Stops all new growth on that branch", "Removes the whole branch at its point of origin", "Makes the tree flower only once"], "a",
            "Heading back removes the shoot tip and its apical dominance, so buds below the cut break and grow; thinning out removes a whole branch at its origin."),
    new_mcq(3, T, "In Bhutan, the official national accounts (GDP) statistics, including the share of agriculture, livestock and forestry, are published by the", ["National Statistics Bureau", "Royal Monetary Authority", "Gross National Happiness Commission", "Royal Audit Authority"], "a",
            "The National Statistics Bureau (NSB) compiles and publishes Bhutan's National Accounts Statistics, including each sector's share of GDP."),
    new_mcq(4, T, "Green manuring means", ["Growing a crop, often a legume, and ploughing it into the soil while it is still green", "Spreading fresh cattle dung on the field", "Burning crop residues in the field", "Applying compost made of kitchen waste"], "a",
            "In green manuring a crop such as dhaincha (Sesbania), sunn hemp or cowpea is ploughed in at flowering to add organic matter and nitrogen."),
    new_mcq(5, T, "A farm financial statement that lists all assets and liabilities at a given date, to show the farm's net worth, is the", ["Balance sheet", "Cash flow statement", "Enterprise budget", "Production record"], "a",
            "The balance sheet (net worth statement) shows assets, liabilities and net worth at one point in time; a cash flow statement covers money in and out over a period."),
    new_mcq(6, T, "In livestock management, 'drenching' means", ["Giving a liquid medicine (such as a dewormer) by mouth", "Dipping animals in an insecticide bath", "Injecting a vaccine under the skin", "Washing the animal's udder before milking"], "a",
            "A drench is a liquid dose given by mouth with a drenching gun or bottle, most often an anthelmintic (dewormer)."),
]
DIS = ["2 b): the usual fourth group is insect-borne (vector-borne); water-borne is also accepted - check. 2 d): OGTP = One Gewog Three Products (MoAF strategy, 2012) - an officer should confirm."]
Q += [
    saq(1, T, """Aum Tashi Lham noticed that her barley plants were showing unusual leaf colouring and concluded that they were symptoms of nutrient deficiencies. She took some samples to the lab at Semtokha to be checked and was told that her plants were showing symptoms of potassium deficiency.
a) Give two symptoms that Aum Tashi Lham would have seen. (2 marks)
b) Give two functions of potassium in plant growth. (2 marks)
c) Which nutrient group does potassium belong to: (i) micro-nutrient or (ii) macro-nutrient? (1 mark)""",
        [("a) Any two, 1 each: yellowing (chlorosis) and then browning/ scorching of the tips and margins of the older (lower) leaves; brown spots/ necrosis; weak straw and lodging; stunted growth, small shrivelled grain", 2),
         ("b) Any two, 1 each: activates many enzymes; regulates stomata and water balance (osmotic regulation, drought tolerance); helps photosynthesis and transport of sugars/ starch to grain; protein synthesis; strengthens stems/ straw and increases resistance to disease, frost and lodging", 2),
         ("c) (ii) Macro-nutrient (a primary nutrient with N and P)", 1)],
        """a) Potassium is mobile in the plant, so symptoms appear first on the older, lower leaves: (1) yellowing of the leaf tips and margins that turns brown and scorched (marginal necrosis); (2) weak straw, lodging and stunted plants with small, shrivelled grain.
b) (1) Potassium activates many enzymes involved in photosynthesis, respiration and protein synthesis, and helps move sugars to the grain. (2) It controls the opening and closing of stomata and the water balance of cells, so it improves drought tolerance; it also strengthens straw and increases resistance to disease, frost and lodging.
c) (ii) Macro-nutrient - potassium is one of the three primary macronutrients (N, P, K), needed in large amounts."""),
    saq(2, T, """Fill in the blanks (write the answers only).
a) The process of separating the grains from the chaff by means of a current of air is called ________. (1 mark)
b) Crop diseases can be divided into four general groups. They are air-borne, soil-borne, seed-borne and ________. (1 mark)
c) An adult female pig is called ________. (1 mark)
d) OGTP is a strategy pursued by the Ministry of Agriculture, Bhutan. OGTP stands for ________. (1 mark)
e) Irrigation system in which water drops are placed right at the roots of plants by means of a network of valves, pipes and tubing in order to save water is called ________. (1 mark)""",
        [("a) Winnowing", 1), ("b) Insect-borne (vector-borne); water-borne also accepted", 1), ("c) Sow", 1),
         ("d) One Gewog Three Products", 1), ("e) Drip (trickle) irrigation", 1)],
        """a) Winnowing.
b) Insect-borne (vector-borne) diseases - spread by insects such as aphids, leafhoppers and whiteflies (water-borne is also accepted).
c) A sow (a young female that has not farrowed is a gilt).
d) One Gewog Three Products - each gewog identifies and promotes three products in which it has a comparative advantage.
e) Drip (trickle) irrigation.""",
        issues=DIS),
    saq(3, T, """The acidity or alkalinity of a soil exerts a strong influence on the nutrient availability and uptake, and hence on crop growth.
a) How does a soil become acidic over time? (2 marks)
b) How does acidic soil affect plant growth? (2 marks)
c) Mention one remedial action to improve acidic soils. (1 mark)""",
        [("a) Any two, 1 each: high rainfall leaches basic cations (Ca, Mg, K, Na) and leaves H+ and Al3+; use of acid-forming (ammonium) fertilisers such as urea and ammonium sulphate; decomposition of organic matter and root/ microbial respiration produce organic acids and carbonic acid; removal of bases in harvested crops; acidic parent material", 2),
         ("b) Any two, 1 each: aluminium (and manganese) toxicity damages roots; phosphorus is fixed by Al and Fe and becomes unavailable; deficiencies of Ca, Mg and Mo; reduced microbial activity, nodulation and nitrogen fixation; poor root growth and low yield", 2),
         ("c) Liming - apply agricultural lime (CaCO3) or dolomite (also accept adding organic matter/ wood ash)", 1)],
        """a) Soils become acidic as (1) heavy rainfall leaches the basic cations (calcium, magnesium, potassium, sodium) out of the soil, leaving hydrogen and aluminium ions on the exchange sites; and (2) acid-forming nitrogen fertilisers (urea, ammonium sulphate), the decomposition of organic matter and respiration by roots and microbes release acids, while harvested crops remove bases.
b) (1) Aluminium and manganese become soluble and toxic, damaging roots so they cannot take up water and nutrients. (2) Phosphorus is fixed by aluminium and iron and becomes unavailable, and calcium, magnesium and molybdenum become deficient; microbial activity and legume nodulation fall. The result is stunted roots and low yield.
c) Apply lime (ground limestone, CaCO3, or dolomite) according to a soil test to raise the pH."""),
    saq(4, T, """Match the following five classes of plant hormones with their main functions. Functions: (1) release apical dominance, prevent senescence, mobilize nutrients; (2) cell elongation, cell division, prevent abscission; (3) stomatal closure, induces dormancy, control of embryo development; (4) cell elongation (particularly stem extension), inhibit organ formation, accelerate germination; (5) ripening of fruit, senescence, epinasty.
a) Auxins (1 mark)
b) Cytokinins (1 mark)
c) Gibberellins (1 mark)
d) Ethylene (1 mark)
e) Abscisic acid (1 mark)""",
        [("a) Auxins - (2)", 1), ("b) Cytokinins - (1)", 1), ("c) Gibberellins - (4)", 1), ("d) Ethylene - (5)", 1), ("e) Abscisic acid - (3)", 1)],
        """a) Auxins - (2): cell elongation, cell division (e.g. in cambium and rooting) and prevention of abscission (leaf and fruit drop).
b) Cytokinins - (1): promote cell division, release lateral buds from apical dominance, delay senescence and mobilise nutrients.
c) Gibberellins - (4): stem elongation (bolting, internode extension), break seed dormancy and speed germination.
d) Ethylene - (5): a gas that ripens fruit and causes senescence and leaf epinasty (downward bending).
e) Abscisic acid - (3): the stress hormone - closes stomata, induces bud and seed dormancy and controls embryo development."""),
]
C1 = """Case 1
Ecosystems can be categorized as forest ecosystem, aquatic ecosystem and agricultural ecosystem. Describe what is an ecosystem? Describe the important features of each of the three ecosystems mentioned above in the context of Bhutan, including opportunities and threats."""
C2 = """Case 2
Bhutan is seeking to adopt 100% organic agriculture in the near future. What is your opinion on this?"""
ECO = ["Bhutan figures (forest cover about 70%, constitutional minimum of 60% forest, more than half the country in protected areas and biological corridors, under 3% of land cultivated) are approximate: an officer should check the latest values."]
ORG = ["Organic policy history (aim announced in 2012, National Organic Programme, National Organic Flagship Programme; the 100% target date was later dropped/ revised) is given in general terms: an agriculture officer should check it. Either a supportive or a critical opinion earns full marks if well argued."]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Describe what is an ecosystem.", 5,
       [("Definition: a community of living organisms (plants, animals, micro-organisms) interacting with each other and with their non-living (physical, chemical) environment as one unit", 2),
        ("Components: biotic (producers, consumers, decomposers) and abiotic (soil, water, air, climate, nutrients); processes: energy flow from the sun through food chains and recycling of nutrients", 3)],
       """An ecosystem is a community of living organisms - plants, animals and micro-organisms - interacting with one another and with their non-living environment (sunlight, air, water, soil, minerals and climate) as a functional unit.
It has biotic components - producers (green plants), consumers (herbivores, carnivores) and decomposers (bacteria, fungi) - and abiotic components. Two processes link them: energy flows one way from the sun through food chains and webs, and nutrients (carbon, nitrogen, phosphorus, water) are recycled. Ecosystems can be natural (forest, grassland, lake, river) or man-made (farmland, plantation, fish pond)."""),
    it("2. Describe the important features of the forest ecosystem in the context of Bhutan, including opportunities and threats.", 15,
       [("Features: forest cover about 70% (constitution requires at least 60% for all time); altitude zones - subtropical broadleaf, warm and cool broadleaf, blue pine/ chir pine, mixed conifer, fir, alpine scrub and meadows; very high biodiversity, protected areas and corridors over half the country; watershed protection", 5),
        ("Opportunities: timber and non-wood forest products (cordyceps, mushrooms, cane and bamboo, medicinal plants), fodder and leaf litter for farms, ecotourism, carbon credits/ payment for ecosystem services, water for hydropower and irrigation, community forestry income", 5),
        ("Threats: forest fires, illegal logging and over-harvesting, development (roads, hydropower, transmission lines, mining), grazing, invasive species, pests and diseases (e.g. bark beetle), human-wildlife conflict, climate change", 5)],
       """Features: Forests cover about 70% of Bhutan, and the Constitution requires that at least 60% of the land remain under forest for all time. They range with altitude from subtropical broadleaf and chir pine forests in the south, through warm and cool broadleaf, blue pine and mixed conifer forests, to fir forests, rhododendron and juniper scrub and alpine meadows. More than half the country lies in protected areas and biological corridors, and the forests hold rich biodiversity (tiger, snow leopard, red panda, takin, golden langur, hundreds of bird species). They protect watersheds, prevent erosion and landslides and store carbon.
Opportunities: (1) sustainably managed timber and non-wood forest products - cordyceps, mushrooms, cane and bamboo, lemongrass oil, medicinal plants; (2) community forests that give rural households income and wood; (3) fodder and leaf litter for livestock and farmyard manure; (4) ecotourism and high-value tourism; (5) carbon neutrality and possible carbon credits and payments for ecosystem services; (6) clean water for hydropower, drinking and irrigation.
Threats: (1) forest fires, mostly man-made, in the dry winter and spring; (2) illegal logging and over-harvesting of products such as cordyceps and cane; (3) clearing for roads, hydropower, transmission lines, mining and settlements; (4) over-grazing and invasive plants; (5) pests and diseases such as bark beetle outbreaks in conifers; (6) climate change shifting tree lines and increasing fire and pest risk; (7) human-wildlife conflict at the forest edge."""),
    it("3. Describe the important features of the aquatic ecosystem in the context of Bhutan, including opportunities and threats.", 15,
       [("Features: glacial lakes and glaciers in the north; fast-flowing snow- and rain-fed rivers (Amo Chhu, Wang Chhu, Punatsang Chhu, Mangde Chhu, Drangme Chhu) flowing south to the Brahmaputra; wetlands, high-altitude lakes and marshes (e.g. Phobjikha, Bumdeling - black-necked cranes); cold-water fish (snow trout, mahseer) and warm-water fish in the south", 5),
        ("Opportunities: hydropower (main export earner), irrigation and drinking water, fisheries and aquaculture (carp in the south, trout), water-based tourism (rafting, angling, birdwatching), wetlands as habitat", 5),
        ("Threats: glacial lake outburst floods (GLOFs), climate change and glacier retreat, flash floods and landslides, dams blocking fish migration, sand and stone mining, pollution from towns, farms and industries, overfishing, drying springs", 5)],
       """Features: Bhutan's aquatic ecosystems begin with glaciers and glacial lakes in the high north and include fast-flowing, cold, snow- and rain-fed rivers - the Amo Chhu, Wang Chhu, Punatsang Chhu, Mangde Chhu and Drangme Chhu systems - that run south to the Brahmaputra; high-altitude lakes, marshes and wetlands such as Phobjikha and Bumdeling (winter homes of the black-necked crane); and slower, warmer streams in the southern foothills. They support snow trout, golden mahseer, other native fish and many aquatic insects and birds.
Opportunities: (1) hydropower, Bhutan's largest export and source of revenue; (2) water for irrigation, drinking and industry; (3) fisheries and aquaculture - warm-water carps in the south and trout in cool areas - for nutrition and income; (4) tourism such as rafting, kayaking, catch-and-release angling and bird watching; (5) wetland conservation and ecosystem services.
Threats: (1) glacial lake outburst floods and glacier retreat due to climate change; (2) flash floods, landslides and sedimentation; (3) dams and diversions that block fish migration and change river flows; (4) sand and boulder mining in riverbeds; (5) pollution from urban sewage, solid waste, agrochemicals and industries; (6) overfishing and illegal fishing; (7) drying springs and reduced water in the dry season."""),
    it("4. Describe the important features of the agricultural ecosystem in the context of Bhutan, including opportunities and threats.", 15,
       [("Features: under 3% of land cultivated, steep slopes and terraces; integrated crop-livestock-forestry farming; altitude-based zones (rice in the valleys and south, maize in the east, wheat/ barley/ buckwheat and potato higher up, yak herding in the alpine); wetland, dryland and orchards; mostly smallholder, subsistence, low chemical use", 5),
        ("Opportunities: organic and niche high-value products (red rice, cardamom, mandarin, apples, potato, vegetables), diverse agro-climatic zones for off-season produce, irrigation and farm mechanisation, value addition, markets in India/ Bangladesh, agro-tourism, youth employment", 5),
        ("Threats: small, scattered landholdings on steep land; human-wildlife conflict; labour shortage and fallow land due to rural-urban migration; pests and diseases; climate change (erratic rain, drought, hail, floods); land conversion for development; soil erosion and fertility loss; dependence on food imports", 5)],
       """Features: Less than 3% of Bhutan's land is cultivated, mostly on steep slopes and terraces in narrow valleys. Farming is an integrated crop-livestock-forestry system: forests supply leaf litter and fodder, livestock give draught power and manure, and crops feed the household. Crops follow altitude - paddy in the warm valleys and the south, maize in the east and south, wheat, barley, buckwheat and potato at higher altitude, and yak herding in the alpine zone - with citrus, cardamom, areca nut, apples and vegetables as cash crops. Farms are small and mostly subsistence, and use of agrochemicals is low.
Opportunities: (1) organic and 'naturally grown' branding for niche, high-value products such as red rice, cardamom, mandarin, apple, potato, mushrooms and vegetables; (2) different altitude zones allow off-season vegetables for Indian markets; (3) irrigation, farm roads, mechanisation and cluster/ group farming can raise productivity; (4) value addition and processing; (5) agro-tourism and farm stays; (6) employment for youth in commercial farming.
Threats: (1) human-wildlife conflict (wild boar, monkeys, elephants); (2) shortage of farm labour and fallow land as young people move to towns; (3) small, fragmented landholdings and conversion of farmland to buildings and roads; (4) pests and diseases (e.g. citrus greening, rice blast, fall armyworm); (5) climate change - erratic monsoon, drought, hail, windstorms, floods; (6) soil erosion and declining fertility; (7) high costs and cheap imports, so Bhutan still depends on imported rice and other foods."""),
], issues=ECO)
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What is your opinion on Bhutan's goal of 100% organic agriculture? State your position and explain the benefits and opportunities.", 25,
       [("Clear position (support, support with conditions/ phased approach, or oppose) with a definition of organic agriculture (no synthetic fertilisers, pesticides, GMOs; soil health, biodiversity, ecological cycles; certification)", 6),
        ("Benefits for Bhutan: fits GNH, Constitution's environmental conservation and carbon neutrality; protects soil, water, biodiversity and health; most farms already use few chemicals (organic by default); farmers' safety", 7),
        ("Opportunities: premium prices and niche export markets (red rice, cardamom, apples, mandarins, vegetables, herbs), national brand, tourism, value addition, lower import bill for agrochemicals, rural livelihoods", 7),
        ("Bhutan context: policy background (aim announced 2012, National Organic Programme, later flagship programme), realistic phasing and food security considered", 5)],
       """Organic agriculture is a production system that relies on ecological processes, biodiversity and cycles adapted to local conditions - compost, manure, green manure, crop rotation and biological pest control - instead of synthetic fertilisers, pesticides and genetically modified organisms, with standards and certification to assure buyers.
My position: I support the goal, but as a gradual, area- and crop-wise transition rather than an immediate ban on all chemical inputs, because food security must not be put at risk.
Benefits: (1) it fits Gross National Happiness, the constitutional duty to conserve the environment and Bhutan's carbon-neutral image; (2) it protects soil fertility, water, pollinators and biodiversity, and the health of farmers and consumers by avoiding pesticide residues; (3) much of Bhutanese farming already uses few or no agrochemicals, especially in remote areas, so many farms are 'organic by default' and conversion is easier than elsewhere; (4) it reduces dependence on imported fertilisers and pesticides.
Opportunities: (1) premium prices for certified organic niche products - red rice, buckwheat, cardamom, ginger, turmeric, apples, mandarins, mushrooms, lemongrass oil and herbs - in India, the Middle East, Europe and among tourists; (2) a strong national brand ('organic Bhutan') linked with high-value tourism and farm stays; (3) value addition and processing that create rural jobs; (4) use of local resources - livestock manure, forest leaf litter and bio-pesticides - in integrated farms.
(A critical opinion, arguing that 100% organic is unrealistic and that Bhutan should aim at 'safe' or good agricultural practice farming with organic zones, also earns full marks if well argued.)"""),
    it("2. What challenges and risks do you see in adopting 100% organic agriculture in Bhutan, and how should they be addressed?", 25,
       [("Challenges: possible yield fall and lower food self-sufficiency; shortage of organic manure/ compost and labour; pests, diseases and weeds without chemicals (e.g. rice blast, citrus pests); higher costs; certification, standards, laboratories and traceability; small volumes and market access; farmers' awareness; the 2012 aim's target date later revised", 13),
        ("Measures: phased, zone- and crop-wise conversion (start with areas and crops already chemical-free); research on organic varieties, bio-fertilisers, bio-pesticides, IPM; compost/ manure production, farm mechanisation; participatory guarantee systems and national certification/ standards; market linkages, branding, cooperatives, premium prices; extension and training; support for farmers during conversion; keep food security safeguards", 12)],
       """Challenges and risks:
1. Yield and food security: without synthetic fertilisers and pesticides, yields of rice, maize and vegetables may fall, at least during conversion, while Bhutan already imports much of its rice and vegetables.
2. Nutrients: there is not enough manure, compost and leaf litter to supply nitrogen to all farmland, and making compost needs labour that is already short because of rural-urban migration.
3. Pests, diseases and weeds: organic methods are less effective against outbreaks such as rice blast, citrus pests or fall armyworm, and weeding by hand takes time.
4. Certification and markets: national standards, inspection, laboratories and traceability are costly; volumes are small and scattered, transport is expensive, and premium markets are hard to reach.
5. Knowledge and attitudes: farmers and extension staff need training; some farmers already depend on chemical inputs for commercial crops.
6. Policy realism: the aim announced in 2012 proved hard to meet by its target date and was later revised, which shows the need for a realistic plan.
How to address them:
1. Convert in phases - first the areas and crops that are already chemical-free (remote dzongkhags, red rice, buckwheat, cardamom, fruit) - while keeping food security safeguards for staple crops.
2. Research and inputs: organic-suited varieties, bio-fertilisers, bio-pesticides, integrated pest management, crop rotation and legumes; promote compost, vermicompost and manure through integrated crop-livestock farming.
3. Labour and mechanisation: small machines, group/ cluster farming and support during the conversion years (subsidies, crop insurance, price support).
4. Standards and certification: a national organic standard, participatory guarantee systems for local markets and accredited third-party certification for export.
5. Markets: branding, cooperatives, collection and processing, contracts with hotels, schools and exporters, so that farmers earn a premium.
6. Extension and awareness for farmers, staff and consumers, with monitoring of yields and incomes to adjust the programme."""),
], issues=ORG)
PATTERN = STANDARD
