"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2010 - real paper (RCSC PDF with a text
layer; exam date 24 November 2010, read on the cover). All 7 of 7 pages present; questions taken from the text layer and
checked against the page images. No figures.
Layout as printed: 30 MCQs x 1, four short answers x 5, two case options x 50 (answer one) - the same as the 2025
Horticulture paper (the latest, STANDARD), so it is ADDED to the pattern.
Re-layout notes: each case was printed as one 50-mark essay with no marks per ask. Case 1 (factors influencing the growth
and development of vegetable crops) is split into its printed asks: 1. internal factors (15), 2. external factors (15),
3. interventions in Bhutan (20) = 50. Case 2 (plant breeding) into: 1. main objectives of plant breeding (20), 2. why we
should use plant breeding to improve Bhutan's local chilli landraces (15), 3. how (15) = 50. Short answers are single
5-mark questions as printed. The case texts keep the printed lead sentence; Case 2 adds one line of context (chilli is the main vegetable and many local landraces are grown) before the asks.
Repeats (already live for Horticulture; recorded as 2010 appearances, NOT loaded and NOT padded): MCQ 1 (instrument for
TSS = refractometer; live 2019 'TSS content is one of the most important maturity indices ... Which equipment is used for
measuring TSS content?'), MCQ 8 (cause of apple scab = live 2025 'Apple scab is caused by?'), MCQ 21 (ethylene used after
harvest for de-greening or ripening = live 2016 'Ripening transforms a physically mature but inedible plant organ ...
Ripening can be achieved by' (application of ethylene) - same fact the other way), MCQ 30 (stratification = live 2025
'Stratification is a technique by which:'), short answer 1 (symptoms of citrus HLB = live 2025 Case I question 2 'What
are the typical symptoms produced by HLB? ...'). So Part I has 26 MCQs (23 real + 3 new) and Part II three short answers.
Kept although similar: MCQ 13 (olericulture) - the only similar live item is a NEW question Claude wrote (2011 N3), so
the real RCSC item is kept; MCQ 4 (origin of potato - the live MCQ asks where the variety Desiree originated); MCQ 6
(Tricholoma matsutake as the wild mushroom with export potential - the live MCQ asks which of four other species is
edible); MCQ 10 (iron as the mineral of the leafy vegetables; the live MCQ asks iron deficiency symptoms in plants); MCQ 11
(gibberellins - the live fill-in asks the fruit development gibberellin induces); MCQ 27 (soil pH = hydrogen ions - live
items ask nutrient availability at low pH); short answer 2 (three non-chemical treatments - the live short answer asks
five cultural controls only); short answer 3 (uses of PCR in horticulture research - the live MCQ asks what PCR does);
Case 2 (objectives of plant breeding and chilli landraces - the live case asks the meaning of plant breeding and its role
in food self-sufficiency).
Replaced by new MCQs of the same kind (marked new):
- 5 (main production constraint of chilli in Bhutan: Phytophthora blight/ wilt and Colletotrichum anthracnose are both
  major chilli diseases in Bhutan; which is 'the main' one could not be confirmed and may have changed) -> N1 (chilli
  anthracnose pathogen).
- 7 (crop that earned most of Bhutan's 2009 horticultural export value - a Bhutan trade figure that could not be confirmed
  on the web) -> N2 (botanical name of large cardamom).
- 17 (share of US soybean and maize area under GM seed - the 'about 1/2 and more than 1/3' figures are out of date: today
  over 90% of both crops are GM) -> N3 (Bt crops).
Checked on the web (my own words): MCQ 23 - Lauri gewog, Samdrup Jongkhar, is known for chirata (Swertia chirayita), now
cultivated and sold to Chanel under an access and benefit-sharing agreement (National Biodiversity Centre,
https://nbc.gov.bt/?p=15354 ; BBS, https://www.bbs.bt/183609); key d.
FLAGGED for a horticulturist: Case 1 and Case 2 model answers (Bhutan examples are general); short answer 4 (the
vegetables and health claims are written cautiously - vegetables support health but do not 'cure' diseases on their own).
Small fixes: MCQ 3 'deficieny' -> 'deficiency'; MCQ 6 'Wild edible mushrooms has' -> 'Wild edible mushrooms have',
'Chanterellus' -> 'Cantharellus'; MCQ 10 stem tidied ('It is richer in vegetables ...'); MCQ 11 'break dormancy' ->
'breaks dormancy'; MCQ 12 'Crucifereae' -> 'Cruciferae'; MCQ 14 'The crop need not have' -> 'Which crop does not need';
short answer 1 'Huanlongbing' -> 'Huanglongbing' (dropped); 'chili' -> 'chilli'.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1"
GROUP_TAG = "hort2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{"n": 2, "stem": "Citrus cultivation in Bhutan is dominated by", "opts": ["Citrus reticulata Blanco", "Citrus aurantifolia", "Citrus limon", "Citrus sinensis"]},
{"n": 3, "stem": "The first symptom is a yellowish-green blotch near the base of the leaf between the midrib and the outer edge. The yellow area enlarges until the only green remaining is at the tip and base of the leaf, as an inverted V-shaped area on the midrib. This is the sign of", "opts": ["Potassium deficiency", "Phosphorus deficiency", "Magnesium deficiency", "Nitrogen deficiency"]},
{"n": 4, "stem": "Potato originated in the highlands of", "opts": ["Europe", "South America", "Africa", "Asia"]},
{"n": 6, "stem": "Wild edible mushrooms have been collected and eaten in Bhutan since time immemorial. The most popular wild edible mushroom with export market potential is", "opts": ["Cantharellus cibarius", "Tricholoma matsutake", "Lyophyllum shimeji", "Auricularia auricula"]},
{"n": 9, "stem": "India is the second largest producer of vegetables, next only to", "opts": ["Australia", "Canada", "Mexico", "China"]},
{"n": 10, "stem": "Vegetables are richer in this mineral than fruit crops are. Most of the body's requirement can be met from green leaves, and even nutritional anaemia can be easily cured by leafy vegetables. It is an essential part of the red blood corpuscle and of the best-known oxygen carrier in the body. What mineral is it?", "opts": ["Calcium", "Iron", "Phosphorus", "Sodium"]},
{"n": 11, "stem": "An endogenous growth substance present in plants that increases cell division and cell elongation, promotes the growth of leaves, flowers and fruits, and also breaks dormancy and induces flowering. What is it?", "opts": ["Gibberellins", "Auxins", "Ethylene", "Abscisic acid"]},
{"n": 12, "stem": "Radish, Raphanus sativus L., belongs to the family", "opts": ["Cruciferae", "Chenopodiaceae", "Alliaceae", "Solanaceae"]},
{"n": 13, "stem": "Olericulture deals with the production, storage, processing and marketing of", "opts": ["Fruits", "Vegetables", "Nuts", "Medicinal plants"]},
{"n": 14, "stem": "Which crop does not need a pollinizer variety?", "opts": ["Apple", "Kiwi fruit", "Mango", "Banana"]},
{"n": 15, "stem": "Interspecific hybridisation refers to", "opts": ["Crossing of two different species of plants", "Crossing of two different genera of plants", "Crossing of three different sub-species", "None of the above"]},
{"n": 16, "stem": "A popular method of processing vegetables and fruits which employs an energy form termed ionising radiation is called", "opts": ["Pasteurisation", "Food irradiation", "Microwaving", "Freeze drying"]},
{"n": 18, "stem": "Vitamins and minerals are required by our body for", "opts": ["Providing energy", "Heat generation", "Muscle development", "Electrolyte balance and metabolic processes"]},
{"n": 19, "stem": "Glycaemic index is a", "opts": ["Measure of the effect of carbohydrate on blood sugar level", "Measure of the effect of proteins on blood sugar level", "Measure of the effect of carbohydrate on blood haemoglobin level", "Measure of the effect of proteins on blood haemoglobin level"]},
{"n": 20, "stem": "The WTO (World Trade Organization) was established on 1 January 1995 as a result of the Uruguay Round, and it replaced", "opts": ["GATT (General Agreement on Tariffs and Trade)", "GATS (General Agreement on Trade in Services)", "SAPTA (SAARC Preferential Trading Arrangement)", "SAFTA (South Asian Free Trade Area)"]},
{"n": 22, "stem": "A type of farming that uses ICT-based, within-field management of crops with technologies such as GIS, GPS and remote sensing, increasing production efficiency, improving produce quality, using inputs efficiently and conserving energy, is called", "opts": ["Precision farming", "Organic farming", "Conventional farming", "Nature farming"]},
{"n": 23, "stem": "One of the most important medicinal plants found in Bhutan in Lauri geog under Samdrup Jongkhar Dzongkhag is well known for its very bitter taste and its medicinal value. What is it?", "opts": ["Carum carvi", "Carthamus tinctorius", "Saussurea lappa", "Swertia chirayita"]},
{"n": 24, "stem": "Flowers which are highly suitable for making dried flowers without much intervention are", "opts": ["Tulips and daffodils", "Roses and carnations", "Statice and strawflower", "Geraniums and begonias"]},
{"n": 25, "stem": "A technique that transfers gene(s) of interest to develop and improve plants, animals and other organisms is called", "opts": ["Genetic engineering", "Conventional breeding", "Mutation", "None of the above"]},
{"n": 26, "stem": "It is a micaceous mineral that expands markedly when heated. Chemically it is a hydrated magnesium-aluminium-iron silicate, neutral in reaction with good buffering properties, insoluble in water, and widely used as a medium for propagating and growing nursery plants. What is it?", "opts": ["Peat", "Vermiculite", "Perlite", "Rockwool"]},
{"n": 27, "stem": "Soil reaction (or pH) is a measure of the concentration of", "opts": ["Hydrogen ions in the soil", "Oxygen ions in the soil", "Haze particles in the soil", "Carbon ions in the soil"]},
{"n": 28, "stem": "Many plant species have specific mechanisms that prevent self-pollination. A mechanism where pollen is shed at a different time from when the pistil is receptive is called", "opts": ["Dioecy", "Monoecy", "Dichogamy", "Gametophytic sterility"]},
{"n": 29, "stem": "A seed class which is the progeny of breeder's seed and is so handled as to maintain the highest standard of genetic identity and purity is called", "opts": ["Breeder's seed", "Certified seed", "Foundation seed", "Registered seed"]}
]"""

KEY = {
    2: ("a", "Mandarin (Citrus reticulata Blanco) is by far the main citrus of Bhutan and a major cash and export crop."),
    3: ("c", "Magnesium deficiency gives interveinal yellowing of older leaves; in citrus a green inverted V remains at the leaf base along the midrib."),
    4: ("b", "The potato was domesticated in the Andes of South America (Peru-Bolivia)."),
    6: ("b", "Matsutake (Tricholoma matsutake, 'Sangay shamu') is collected in Bumthang, Genekha and other areas and exported to Japan at high prices."),
    9: ("d", "China is the world's largest vegetable producer; India is second."),
    10: ("b", "Iron is part of haemoglobin, the oxygen carrier of red blood cells; green leafy vegetables are good sources and help prevent iron-deficiency anaemia."),
    11: ("a", "Gibberellins promote cell division and elongation (stem growth), break seed and bud dormancy, induce flowering in some plants and increase fruit size."),
    12: ("a", "Radish belongs to the Cruciferae (Brassicaceae, mustard family), with cabbage, cauliflower and turnip."),
    13: ("b", "Olericulture is the branch of horticulture dealing with vegetable crops; pomology covers fruits."),
    14: ("d", "Edible bananas are parthenocarpic (fruits develop without pollination and are seedless), so no pollinizer is needed; apple and kiwifruit need pollinizers."),
    15: ("a", "Interspecific hybridisation is crossing two different species (usually of the same genus); crossing genera is intergeneric."),
    16: ("b", "Food irradiation exposes food to ionising radiation (gamma rays, electron beams, X-rays) to kill pests and micro-organisms and delay sprouting or ripening."),
    18: ("d", "Vitamins and minerals give no energy; they are needed for metabolic reactions (as coenzymes, cofactors), electrolyte balance, bones and blood."),
    19: ("a", "The glycaemic index ranks carbohydrate foods by how much they raise blood glucose compared with glucose or white bread."),
    20: ("a", "The WTO (1995) replaced GATT (1947) as the body for international trade rules; GATS is one of the WTO agreements."),
    22: ("a", "Precision farming uses GPS, GIS, remote sensing and sensors to manage variation within fields and apply inputs exactly where needed."),
    23: ("d", "Chirata (Swertia chirayita), an intensely bitter medicinal herb, grows wild and is now cultivated in Lauri gewog, Samdrup Jongkhar."),
    24: ("c", "Statice (Limonium) and strawflower (Xerochrysum/ Helichrysum) are 'everlasting' flowers that dry naturally and keep their colour and shape."),
    25: ("a", "Genetic engineering (recombinant DNA technology) transfers chosen genes into an organism, across species barriers if needed."),
    26: ("b", "Vermiculite is a micaceous mineral expanded by heating; it holds water and nutrients and has good buffering and cation exchange. Perlite is volcanic glass."),
    27: ("a", "pH is the negative logarithm of the hydrogen ion concentration (activity) of the soil solution."),
    28: ("c", "Dichogamy is the maturing of anthers and stigma at different times (protandry or protogyny), which favours cross-pollination."),
    29: ("c", "Foundation seed is produced from breeder's seed and kept at the highest genetic purity; certified seed is produced from foundation seed for farmers."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Anthracnose of chilli, which causes sunken, dark spots with rings of spores on ripening fruits, is caused by the fungus",
            ["Colletotrichum spp. (e.g. C. capsici)", "Phytophthora infestans", "Venturia inaequalis", "Erwinia carotovora"], "a",
            "Chilli anthracnose (fruit rot, die-back) is caused by Colletotrichum species; P. infestans causes late blight of potato, Venturia apple scab and Erwinia (Pectobacterium) a bacterial soft rot."),
    new_mcq(2, T, "Large cardamom, an important cash crop of Bhutan, is botanically",
            ["Amomum subulatum", "Elettaria cardamomum", "Zingiber officinale", "Curcuma longa"], "a",
            "Large (black) cardamom is Amomum subulatum (Zingiberaceae); Elettaria cardamomum is small (green) cardamom, Zingiber ginger and Curcuma turmeric."),
    new_mcq(3, T, "Bt crops such as Bt cotton and Bt maize are genetically modified to",
            ["Produce an insecticidal protein from the bacterium Bacillus thuringiensis", "Tolerate the herbicide glyphosate", "Fix atmospheric nitrogen", "Delay fruit ripening"], "a",
            "Bt crops carry cry genes from Bacillus thuringiensis that make proteins toxic to certain insect larvae (bollworms, stem borers); herbicide tolerance is a different GM trait."),
]

SA = [
    ("The many different types of treatment devised to prevent or limit pests, diseases and disorders can be classified in several ways, but the simplest general distinction is between non-chemical and chemical treatments. Describe three non-chemical treatments in detail.",
     [("Any three non-chemical methods, each named and described with how it works and an example (about 1.67 marks each): cultural (crop rotation, resistant varieties, sanitation/ removal of infected material, timing of sowing, spacing, balanced nutrition, healthy seed/ planting material); physical/ mechanical (hand picking, traps - light, pheromone, sticky; barriers, nets, mulches, hot water/ solar treatment); biological (natural enemies - predators, parasitoids, pathogens such as Bt, Trichoderma); legal/ quarantine; host plant resistance", 5)],
     """Three non-chemical treatments:
1. Cultural control: changing the way the crop is grown so that pests and diseases are less able to build up. Examples: crop rotation (e.g. not growing potato or tomato after a solanaceous crop, which breaks the cycle of soil-borne diseases such as bacterial wilt and late blight inoculum); using healthy, certified seed and disease-free planting material (e.g. HLB-free citrus seedlings); sanitation - removing and destroying infected leaves, fruits and pruned branches (e.g. fallen apple leaves that carry scab); proper spacing, pruning and drainage to reduce humidity; adjusting sowing time to avoid the peak of a pest; and balanced fertilisation.
2. Biological control: using living natural enemies to keep pests below damaging levels. Predators (ladybird beetles and lacewings eat aphids), parasitoids (Trichogramma wasps lay eggs in moth eggs) and microbial agents (Bacillus thuringiensis against caterpillars, Trichoderma against soil-borne fungi, NPV viruses) are released or conserved by avoiding broad-spectrum pesticides and providing flowering plants for them.
3. Physical and mechanical control: directly removing, trapping or excluding pests. Examples: hand-picking of caterpillars and egg masses; pheromone traps (fruit fly traps in citrus), yellow sticky traps and light traps; nets and row covers; fruit bagging; mulches and barriers; and heat treatment such as hot-water treatment of seeds or soil solarisation with plastic sheets.
(Use of resistant varieties and legal measures such as plant quarantine are also accepted.)"""),
    ("The PCR (polymerase chain reaction) is a versatile technique that was invented in the mid-1980s. Since the introduction of thermostable DNA polymerases in 1988, the use of PCR in research and clinical laboratories has increased tremendously. Describe some of the uses of PCR in horticulture research.",
     [("Brief principle: PCR makes millions of copies of a chosen DNA segment by repeated cycles of denaturation, primer annealing and extension with a heat-stable (Taq) polymerase", 1),
      ("Uses (at least four, about 1 mark each): detection/ diagnosis of plant pathogens, including latent infection and indexing of planting material (e.g. HLB bacterium in citrus, viruses, phytoplasmas) and certification of disease-free nurseries; DNA fingerprinting/ variety identification and purity testing (SSR, RAPD, ISSR markers); genetic diversity studies and germplasm characterisation (landraces); marker-assisted selection and gene mapping in breeding; checking hybrids, transgenics and sex of seedlings; gene cloning and expression (RT-PCR)", 4)],
     """PCR amplifies a selected segment of DNA many millions of times through repeated cycles of denaturation (about 94 C), annealing of specific primers (50-65 C) and extension by a heat-stable DNA polymerase such as Taq (72 C). Because it is fast, sensitive and specific, it has many uses in horticulture research:
1. Diagnosis of plant diseases: detecting pathogens - bacteria, viruses, viroids, phytoplasmas and fungi - even before symptoms appear and at very low levels. For example, Candidatus Liberibacter asiaticus (citrus greening/ HLB) is confirmed by PCR in citrus leaves and in psyllid vectors; viruses of potato, apple and cardamom are detected by RT-PCR.
2. Indexing and certification of planting material: mother plants, budwood and nursery seedlings are tested so that only disease-free material is propagated (clean citrus and apple nurseries).
3. DNA fingerprinting and variety identification: PCR-based markers (SSR/ microsatellites, RAPD, ISSR, SNPs) identify cultivars and rootstocks, check the true-to-type nature and purity of seed and planting material, and protect breeders' rights.
4. Genetic diversity and germplasm studies: characterising landraces and wild relatives (e.g. Bhutanese chilli, citrus, mandarin and apple collections) for conservation and use in breeding.
5. Plant breeding: marker-assisted selection for genes of disease resistance or quality, mapping genes and QTLs, confirming hybrids, identifying the sex of seedlings in dioecious crops (e.g. kiwifruit, papaya) early, and checking transgenic plants.
6. Gene expression and molecular studies: RT-PCR and real-time (quantitative) PCR measure the activity of genes involved in ripening, flowering, stress tolerance and so on."""),
    ("Apart from providing nutrition, a few vegetables are also sources of antioxidants and are used to help cure some commonly occurring diseases in humans. List three such vegetables and describe their curing (health-protecting) properties.",
     [("Three suitable vegetables named, each with its antioxidant/ active compound and health property (about 1.67 marks each), e.g. tomato - lycopene: antioxidant, lower risk of prostate cancer and heart disease; carrot - beta-carotene (provitamin A): night blindness, eye and skin health, immunity; garlic/ onion - allicin, quercetin and sulphur compounds: lower blood pressure and cholesterol, antimicrobial; broccoli/ cabbage - sulforaphane, vitamin C: anti-cancer, immunity; spinach and leafy greens - lutein, folate, iron: eye health, anaemia; bitter gourd - charantin: lowers blood sugar; chilli - capsaicin and vitamin C: pain relief, metabolism; ginger, turmeric - gingerols, curcumin: anti-inflammatory, digestion", 5)],
     """Three vegetables with antioxidant and health-protecting properties:
1. Tomato: rich in lycopene (the red carotenoid), vitamin C and beta-carotene. Lycopene is a strong antioxidant that neutralises free radicals; diets rich in tomato products are linked with lower risk of prostate and some other cancers and of heart disease (cooking with a little oil increases lycopene absorption).
2. Garlic (and onion): contain sulphur compounds such as allicin (formed when garlic is crushed) and flavonoids such as quercetin (onion). They have antibacterial and antifungal action, help lower blood pressure and blood cholesterol and reduce platelet clumping, and so help protect against heart disease; they have long been used in traditional medicine for colds and infections.
3. Carrot: very rich in beta-carotene, which the body changes into vitamin A. It prevents vitamin A deficiency and night blindness, supports healthy eyes, skin and the immune system, and acts as an antioxidant.
(Other accepted examples: broccoli and cabbage - sulforaphane and vitamin C, with anti-cancer and immune effects; spinach and other leafy greens - lutein and zeaxanthin for the eyes, folate and iron against anaemia; bitter gourd - lowers blood sugar in diabetes; chilli - vitamin C and capsaicin; ginger and turmeric - anti-inflammatory gingerols and curcumin.)
Note: these vegetables support health and help prevent and manage disease as part of a balanced diet; they do not replace medical treatment."""),
]
for i, (s, kp, m) in enumerate(SA):
    Q.append(saq(i + 1, T, s, kp, m))

C1 = """CASE I
The growth and development of vegetable crops are influenced both by internal factors of the crop and by external factors prevailing around the crop. Describe all the dominating factors influencing the crops, and the major interventions that can be made to improve the growth and development of vegetable crops in Bhutan."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Describe the internal (genetic and physiological) factors that influence the growth and development of vegetable crops.", 15,
     [("Genetic factors: species and variety (yield potential, earliness, adaptation, resistance to pests/ diseases and stresses, photoperiod and vernalisation needs, quality); hybrids vs open-pollinated", 6),
      ("Physiological/ hormonal factors: plant hormones (auxins, gibberellins, cytokinins, ethylene, ABA) controlling growth, flowering, fruit set, dormancy, ripening; source-sink balance, photosynthetic efficiency, assimilate partitioning", 5),
      ("Seed and plant factors: seed quality and vigour, age of seedlings at transplanting, juvenility/ phase change, carbon:nitrogen ratio, root system", 4)],
     """Internal factors are those within the plant itself:
1. Genetic factors: the species and variety decide the potential yield, earliness or lateness, plant habit, quality (colour, taste, keeping quality), adaptation to altitude and climate, tolerance of heat, cold or drought, and resistance to pests and diseases. For example, some cabbage and onion varieties need vernalisation (cold) and a particular day length to bolt or bulb; F1 hybrids give higher yields and uniformity than many open-pollinated varieties.
2. Hormonal and physiological factors: plant hormones regulate growth and development - auxins (cell elongation, rooting, fruit set), gibberellins (stem elongation, bolting, breaking dormancy), cytokinins (cell division), ethylene (ripening, senescence, sex expression in cucurbits) and abscisic acid (dormancy, stomatal closure). Photosynthetic efficiency, respiration and the partitioning of assimilates between leaves, roots and fruits or tubers (source-sink relationship) decide how much yield is formed.
3. Seed and plant condition: seed quality and vigour, the age and hardiness of seedlings at transplanting, juvenility (a plant must reach a certain size before flowering), the carbon:nitrogen balance and the size and health of the root system all influence growth."""),
    ("2. Describe the external (environmental) factors that influence the growth and development of vegetable crops.", 15,
     [("Climatic: temperature (optimum ranges, cool- vs warm-season crops, frost, heat), light (intensity, photoperiod - bulbing in onion, flowering), rainfall/ humidity, wind, hail; altitude in Bhutan", 6),
      ("Edaphic (soil): texture, structure, drainage, pH, organic matter, nutrients (N, P, K, micronutrients), soil moisture and water supply", 5),
      ("Biotic and management: pests, diseases, weeds, wildlife, pollinators; cultural practices (spacing, irrigation, fertiliser, mulching, protected cultivation)", 4)],
     """External factors are those of the environment around the crop:
1. Climatic factors:
- Temperature: each vegetable has an optimum range. Cool-season crops (cabbage, cauliflower, broccoli, potato, radish, peas, leafy greens) grow best at about 15-20 C; warm-season crops (chilli, tomato, beans, cucurbits) need about 20-30 C and are killed by frost. Extremes cause bolting, poor fruit set or flower drop.
- Light: intensity affects photosynthesis; photoperiod controls bulbing in onion and flowering in some crops.
- Water: rainfall, irrigation and humidity - drought reduces growth, too much rain causes waterlogging and disease; high humidity favours blights.
- Wind, hail and frost cause physical damage. In Bhutan, altitude (from about 200 m in the south to over 3000 m in the north) creates very different climates within short distances.
2. Edaphic (soil) factors: soil texture and structure, depth, drainage, pH (most vegetables prefer pH 6-7), organic matter, and supply of nutrients (nitrogen, phosphorus, potassium, calcium, boron and other micronutrients) and water.
3. Biotic factors: insect pests (aphids, cutworms, fruit borers), diseases (blights, wilts, viruses), weeds competing for water and nutrients, damage by wild animals (wild pigs, deer, monkeys) and the presence of pollinators.
4. Management: sowing time, spacing, nutrient and water management, mulching and protection practised by the farmer."""),
    ("3. What major interventions can be made to improve the growth and development of vegetable crops in Bhutan?", 20,
     [("Varieties and seed: improved, high-yielding, adapted and resistant varieties (including hybrids) for each agro-ecological zone; quality seed and seedling supply; conserve and improve landraces", 4),
      ("Soil and nutrient management: soil testing, organic manure/ compost, balanced fertilisers, liming of acid soils, green manures; water management - irrigation, drip/ sprinkler, water harvesting, drainage", 4),
      ("Protected cultivation and season extension: greenhouses/ poly-tunnels, nurseries, mulching, low tunnels to produce off-season vegetables and in cold areas; zoning/ commercial pockets", 4),
      ("Plant protection: IPM, resistant varieties, crop rotation, biological control, safe use of pesticides; protection from wildlife (electric fencing)", 4),
      ("Support services: research and extension, farmer training, farm mechanisation (power tillers), credit, cooperatives, roads/ markets, post-harvest handling and storage, cold chains, price support/ buy-back, self-sufficiency targets", 4)],
     """Major interventions to improve vegetable growth and production in Bhutan:
1. Better varieties and seed: test and release improved, high-yielding varieties and hybrids adapted to each agro-ecological zone (low, mid and high altitude), with resistance to major diseases (e.g. chilli wilt and blight, late blight of potato); ensure a reliable supply of quality seed and healthy seedlings through the national seed centre and community seed production; conserve and improve good local landraces such as Bhutanese chillies.
2. Soil fertility and nutrient management: soil testing; use of farmyard manure, compost and green manures to improve organic matter; balanced use of fertilisers where allowed; liming of acid soils; crop rotation with legumes.
3. Water management: irrigation channels, water harvesting ponds and tanks, drip and sprinkler irrigation and mulching to grow vegetables in the dry winter and spring; drainage in the monsoon.
4. Protected cultivation and season extension: greenhouses and polyhouses, low tunnels, raised nursery beds and plastic mulch allow early raising of seedlings, off-season production and cultivation at high altitude, reducing imports in winter.
5. Plant protection: integrated pest management - resistant varieties, crop rotation, field sanitation, biological control, pheromone and sticky traps, and safe, judicious use of pesticides; protection of crops from wild animals by electric fencing and community guarding.
6. Good agronomic practices: correct sowing time, spacing, thinning, staking and weeding; farm mechanisation (power tillers, small machines) to overcome labour shortage.
7. Institutional support and marketing: research and extension services and farmer training; commercial vegetable pockets and cooperatives; credit and inputs; farm roads; collection centres, cold stores and better post-harvest handling to reduce losses; assured markets (schools, institutions, buy-back schemes) so that farmers can sell their produce, supporting the national goal of vegetable self-sufficiency."""),
])

C2 = """CASE II
Plant breeding aims to improve the characteristics of plants so that they become more desirable agronomically and economically. Chilli pepper is the most important vegetable in the Bhutanese diet, and many local chilli landraces are grown in different parts of the country."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Describe the main objectives of plant breeding.", 20,
     [("Higher yield and yield stability", 4),
      ("Better quality: nutritional value, taste, colour, size, pungency, shelf life, processing quality, market preferences", 4),
      ("Resistance/ tolerance to biotic stresses - diseases, insect pests, nematodes", 4),
      ("Tolerance to abiotic stresses - drought, cold, heat, frost, waterlogging, acid soils; wider adaptation to environments and climate change", 4),
      ("Other: earliness/ maturity to fit cropping systems, plant type suitable for mechanisation and dense planting, photoperiod/ temperature insensitivity, removal of undesirable traits (toxins, bitterness), uniformity (hybrids)", 4)],
     """The main objectives of plant breeding are:
1. Higher yield: developing varieties (including F1 hybrids) that give more produce per unit area through better plant architecture, more fruits or larger fruits, and more efficient use of light, water and nutrients; and stable yields from year to year.
2. Improved quality: better nutritional value (vitamins, minerals, protein), taste, flavour, colour, size and shape, pungency (in chilli), keeping quality and shelf life, and suitability for processing and for consumer and market preferences.
3. Resistance to biotic stresses: resistance or tolerance to diseases (fungal, bacterial and viral), insect pests and nematodes, which reduces crop losses and the need for pesticides.
4. Tolerance of abiotic stresses: tolerance of drought, cold and frost, heat, waterlogging, soil acidity or salinity, and adaptation to different altitudes and to climate change.
5. Change in maturity: early or late varieties that fit into cropping systems, escape stresses or extend the harvest season.
6. Desirable plant type and adaptation: compact, uniform plants suited to dense planting, protected cultivation or mechanical harvesting; varieties insensitive to day length or temperature for wider adaptation.
7. Removal of undesirable features, such as toxic or anti-nutritional substances, excessive bitterness, shattering or seed dormancy where it is not wanted."""),
    ("2. Why should we employ plant breeding techniques to improve our local chilli pepper landraces in Bhutan?", 15,
     [("Importance of chilli: staple vegetable (ema datshi), high demand, large imports in the off-season; income for farmers", 3),
      ("Value of landraces: adapted to local conditions, preferred taste/ pungency and fruit types (e.g. Sha ema, Bumthang/ Haa landraces, Dalle khorsani), genetic diversity - a resource that must be conserved", 4),
      ("Problems: low and variable yields, mixed/ impure seed, susceptibility to diseases (Phytophthora blight/ wilt, anthracnose, viruses) and pests, short season, loss of landraces to imported hybrids, climate change", 4),
      ("Benefits of breeding: higher yield, resistance, uniformity, quality kept, self-sufficiency, less import, farmers' income, conservation of local diversity, registered Bhutanese varieties", 4)],
     """Reasons to improve local chilli landraces by plant breeding:
1. Importance of chilli: chilli is eaten daily as a vegetable (ema datshi) and not just a spice; demand is very high and in the off-season large quantities are imported, so higher domestic production is needed for food self-sufficiency, food safety and farm income.
2. Value of landraces: local landraces from different regions have the taste, pungency, aroma, fruit shape and colour that Bhutanese consumers prefer and are adapted to local climates and soils. They represent valuable genetic diversity that has been selected by farmers for generations and must not be lost.
3. Weaknesses of landraces: yields are generally low and variable; seed is often mixed and impure because chilli cross-pollinates partly; many landraces are susceptible to diseases such as Phytophthora blight and wilt, anthracnose and viruses, and to pests; and fruiting may be short or late. Farmers are replacing them with imported hybrids, so local diversity is being lost.
4. Benefits of breeding: improving the landraces combines their good qualities (taste, adaptation) with higher yield, disease and pest resistance, uniformity and better shelf life. This raises production and income, reduces imports and pesticide use, conserves and adds value to Bhutan's own genetic resources, and allows registered Bhutanese varieties with reliable seed supply."""),
    ("3. How should we employ plant breeding techniques to improve our local chilli pepper landraces in Bhutan?", 15,
     [("Collection, conservation and characterisation of landraces (germplasm collection, gene bank, morphological and molecular characterisation, evaluation for yield, quality, resistance)", 4),
      ("Selection methods: pure-line/ mass selection within landraces and pedigree selection, with isolation/ bagging to control cross-pollination; participatory varietal selection with farmers in different locations", 4),
      ("Hybridisation: crossing good landraces with resistant/ high-yielding lines, backcrossing to add resistance genes; F1 hybrid development; use of male sterility; marker-assisted selection", 4),
      ("Testing, release and seed system: multi-location trials, release and registration of varieties, breeder/ foundation/ certified seed production, farmer seed groups", 3)],
     """Steps to improve local chilli landraces:
1. Collect and conserve: collect seed of local landraces from all regions; store it in the National Biodiversity Centre gene bank and maintain field collections.
2. Characterise and evaluate: describe each landrace for plant and fruit traits (shape, size, colour, pungency), yield, earliness and quality, and screen it for resistance to major diseases and pests and for tolerance of cold or heat; molecular markers can measure diversity and identify duplicates.
3. Selection: because landraces are mixtures, pure-line or mass selection of the best plants, with selfing under bags or isolation to prevent crossing, gives improved, uniform varieties quickly. Participatory varietal selection lets farmers choose the plants with the taste and type they want.
4. Hybridisation and backcrossing: cross selected landraces with lines carrying high yield or disease resistance (for example resistance to Phytophthora or viruses), then select in segregating generations (pedigree method) or backcross to the landrace to transfer the resistance while keeping its local quality. F1 hybrids between good local lines can give higher yields; male sterility can be used to make hybrid seed cheaply. Marker-assisted selection speeds up the transfer of resistance genes.
5. Testing and release: test promising lines in multi-location and on-farm trials in different agro-ecological zones, then release and register the best as varieties.
6. Seed production and maintenance: produce breeder, foundation and certified seed with isolation; train farmer seed-producer groups so that pure seed of the improved varieties reaches farmers."""),
])

PATTERN = STANDARD
