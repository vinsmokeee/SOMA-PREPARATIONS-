"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2016 - real paper (PDF sent by the founder; exam date 2 October 2016).
Layout as printed: 30 MCQs x 1, four short answers x 5, two case options x 50 (answer one) - the same as the 2025
Horticulture paper (the latest), so it is ADDED to the pattern. No re-layout needed: Case 1 (20/15/15) and Case 2
(10/20/10/10) both total 50 as printed; Case 2 c)'s three fruits are written as (i)-(iii) inside the case question.
Repeats (already in the bank; recorded as 2016 appearances, NOT loaded and NOT padded): MCQ 10 (growth regulator that
induces dormancy/ abscission = abscisic acid), MCQ 20 (national flower of Bhutan), MCQ 28 (TSS measured with a
refractometer) and short answer 4 (types of fruit-tree planting systems = live short answer 'different types of orchard
layouts'). So this paper loads 23 real MCQs + 4 new, 3 short answers and both cases.
Replaced by new MCQs (marked new): 8 (most common citrus nursery diseases: options a and d both contain real citrus
nursery problems - ambiguous), 9 (the 10-year income-tax holiday for commercial farming was in the Economic Development
Policy 2010, which was revised in 2016 and its fiscal incentives later moved to separate fiscal incentive laws - out of
date), 14 ('up until now 16 essential elements': most texts now list 17 (nickel added) - out of date/ flawed) and 22
(most popular apple variety in Bhutan: Red Delicious, Royal Delicious and Golden Delicious are all named as the main
varieties, and no current statistic ranks them - Daily Bhutan, https://www.dailybhutan.com/article/what-are-the-popular-agricultural-produce-in-bhutan;
FAO, https://www.fao.org/4/ab985e/ab985e05.htm).
Checked on the web: MCQ 6 - Bhutan is still not a WTO member (accession talks resumed with the 5th Working Party meeting
on 9 July 2026: WTO news, https://www.wto.org/english/news_e/news26_e/acc_09jul26_455_e.htm), so 'Did not join yet' stays correct.
Kept although similar to live items: MCQ 5 (HLB is caused by a bacterium; live items ask the vector and the acronym),
MCQ 24 (ripening by ethylene application; a live fill-in asks the ripening hormone), MCQ 26 (bulbs; live items ask
other propagation structures), Case 1 (food self-sufficiency, plant breeding, fortification; the live 2022 case is on
the Ukraine war and commodity supply), Case 2 (propagation essay; live short answers cover parts of the topic).
Small fixes: MCQ 5 'Huanglongbin' -> 'Huanglongbing'; MCQ 7 'Cinnamomumbejolghota, Amomium' -> 'Cinnamomum bejolghota,
Amomum'; MCQ 19 'Gibberillic acid', 'Benzyle adenine' -> 'Gibberellic acid', 'Benzyl adenine'; MCQ 13 'polyhydrosis' -> 'polyhedrosis'.
Case 1 quotes the 2016 self-sufficiency figures (vegetables 86%, rice 45%) as printed; the model answers do not state newer figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1"
GROUP_TAG = "horti2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{
"n": 1,
"stem": "Polymerase chain reaction is a laboratory technique used in molecular biology to",
"opts": [
"make DNA bigger.",
"make multiple copies of a segment of DNA.",
"make cell undergo mitosis.",
"make cell under meiosis."
]
},
{
"n": 2,
"stem": "Plants go through two primary kinds of cycles. One of these is the seasonal cycle in which plants respond to the environment such as through spring, summer, autumn and winter, or through wet-dry periods. What is it called?",
"opts": [
"Ontogeny",
"Phenology",
"Competence",
"Determinism"
]
},
{
"n": 3,
"stem": "The scientific name of Quinoa is",
"opts": [
"Chenopodium album",
"Chenopodium quinoa",
"Brassica quinoa",
"Amaranthus retroflexus"
]
},
{
"n": 4,
"stem": "The centre of origin of potato is",
"opts": [
"South America",
"North America",
"Europe",
"Asia"
]
},
{
"n": 5,
"stem": "Huanglongbin (HLB) is caused by",
"opts": [
"Virus",
"Fungus",
"Bacteria",
"Nematodes"
]
},
{
"n": 6,
"stem": "When did Bhutan join World Trade Organization?",
"opts": [
"1999",
"2008",
"2015",
"Did not join yet"
]
},
{
"n": 7,
"stem": "Some of the medicinal plants are collected from high altitude areas for making traditional medicines and they are",
"opts": [
"Aquilaria malaccensis, Piper mullesus & Terminalia chebula",
"Aconitum orochryseum, Gentiana urnula & Meconopsis horridula",
"Terminalia bellirica, Punica granatum & Phyllanthus emblica",
"Cinnamomumbejolghota, Amomium subulatum & Zingiber officinale"
]
},
{
"n": 8,
"stem": "The most common nursery diseases of citrus which can cause potential economic losses are",
"opts": [
"Anthracnose, Bacterial Canker & Crown Gall",
"Bacterial Spot, Brown Rot & Leaf Spot",
"Fire blight, Leaf blight & Scab",
"HLB, CTV and Powdery mildew"
]
},
{
"n": 9,
"stem": "A legal document enables exemption of sales taxes & import duties on farm machineries, sales taxes & customs duty on agricultural inputs, and income tax holiday of 10 years for commercial farming & related processing of products. Which legal document is it?",
"opts": [
"Food Act of Bhutan 2005",
"The Economic Development Policy of the Kingdom of Bhutan 2010",
"The Seeds Act of Bhutan 2000",
"Cooperatives Act of Bhutan 2001 (amended in 2009)"
]
},
{
"n": 10,
"stem": "Plant growth regulators are well known to be involved in physiological processes governing growth and development of plants. Which growth regulator induces leaf and fruit abscission and also induces dormancy.",
"opts": [
"Abscisic acid",
"Auxins",
"Gibberellins",
"Cytokinins"
]
},
{
"n": 11,
"stem": "Long day plants flower when the length of photoperiod is more than 14 hours. The example of long day plants are",
"opts": [
"Sweet potato and chayote",
"Tomato and pepper",
"Beans and potato",
"Radish and carrot"
]
},
{
"n": 12,
"stem": "The availability of plant nutrients in the soil is affected by the soil reaction (soil pH). When the soil pH goes below 6.5, the following nutrients become unavailable:",
"opts": [
"Phosphorus, magnesium, molybdenum and calcium",
"Iron, manganese, boron and zinc",
"Carbon, hydrogen, oxygen and nitrogen",
"Potassium, sulphur, copper and chlorine"
]
},
{
"n": 13,
"stem": "Nuclear polyhydrosis virus (NPV), a bio-control agent was found effective in controlling",
"opts": [
"Helicoverpa armigera",
"Empoasca species",
"Meloidogyne species",
"All of the above"
]
},
{
"n": 14,
"stem": "Up until now, ___ essential elements have been identified",
"opts": [
"3",
"6",
"12",
"16"
]
},
{
"n": 15,
"stem": "Which are the major constituents of organic compounds like carbohydrates and fats found in the plants and provide energy required for growth and development?",
"opts": [
"Carbon, hydrogen & oxygen",
"Nitrogen, phosphorus and potassium",
"Calcium, magnesium and sulphur",
"Iron, manganese and copper"
]
},
{
"n": 16,
"stem": "The use of nitrification inhibitors is to",
"opts": [
"decrease the nitrogen-use efficiency.",
"increase the nitrogen-use efficiency.",
"stop the release of nutrient from soil.",
"no effect."
]
},
{
"n": 17,
"stem": "Soils having low pH, low cation exchange capacity, low status of base especially Ca, Mg and K along with toxicity of Al and Mn. What soil type is this?",
"opts": [
"Alkali soils",
"Acid soils",
"Saline soils",
"None of the above"
]
},
{
"n": 18,
"stem": "_________________ are considered to be the most efficient and effective pollinators of apple trees.",
"opts": [
"Birds",
"Butterflies & moths",
"Beetles",
"Honeybees"
]
},
{
"n": 19,
"stem": "Presence of a chemical inhibitor is responsible for dormancy in seeds of most temperate fruits such as apple, pear, peach, etc. What chemical inhibitor is it?",
"opts": [
"Abscisic acid",
"Gibberillic acid",
"Ethrel",
"Benzyle adenine"
]
},
{
"n": 20,
"stem": "The national flower of Bhutan is __________.",
"opts": [
"Meconopsis horridula",
"Magnolia campbellii",
"Rhododendron hodgsonii",
"Phaius flavus"
]
},
{
"n": 21,
"stem": "Pumice is a kind of growing media having",
"opts": [
"Volcanic origin",
"Organic origin",
"Aquatic origin",
"Swamp origin"
]
},
{
"n": 22,
"stem": "The most popular apple variety in Bhutan is",
"opts": [
"Red Delicious",
"Royal Delicious",
"Golden Delicious",
"Lobo"
]
},
{
"n": 23,
"stem": "The scientific name for shiitake mushroom is",
"opts": [
"Agaricus bisporus",
"Pleurotus ostreatus",
"Lentinula edodes",
"Volvariella volvacea"
]
},
{
"n": 24,
"stem": "Ripening transforms a physically mature but inedible plant organ into a visually attractive taste and smell sensation. Ripening can be achieved by",
"opts": [
"application of ethylene.",
"increasing CO2 concentration.",
"storing at low temperature.",
"skin coating with wax."
]
},
{
"n": 25,
"stem": "One of the most common permitted food preservative is",
"opts": [
"Magnesium sulphate",
"Sodium benzoate",
"Calcium chloride",
"Boric acid"
]
},
{
"n": 26,
"stem": "The most easiest method of propagating tulips, daffodils and narcissus is through",
"opts": [
"Cuttings",
"Seeds",
"Bulbs",
"Rhizomes"
]
},
{
"n": 27,
"stem": "The purpose of the “pad and fan” system commonly used in the greenhouses is to",
"opts": [
"reduce air temperature.",
"reduce relative humidity.",
"increase air temperature.",
"supply more carbon dioxide."
]
},
{
"n": 28,
"stem": "TSS (Total Soluble Solids) level can be measured by using a simple instrument called",
"opts": [
"Penetrometer",
"Chlorophyll Meter",
"Spectrophotometer",
"Refractometer"
]
},
{
"n": 29,
"stem": "One vitamin deficiency is a major public health concern in lower income countries and is the leading cause of preventable childhood blindness & night blindness. Which one is it?",
"opts": [
"Vitamin A deficiency",
"Vitamin B deficiency",
"Vitamin C deficiency",
"Vitamin E deficiency"
]
},
{
"n": 30,
"stem": "A trap crop is a plant that attracts agricultural creatures usually insects, away from nearby crops. An example of a trap crop is",
"opts": [
"Cotton",
"Marigold",
"Rose",
"Soybeans"
]
}
]
"""
FIX = {
    5: {"stem": "Huanglongbing (HLB) is caused by"},
    7: {"opts": ["Aquilaria malaccensis, Piper mullesus & Terminalia chebula", "Aconitum orochryseum, Gentiana urnula & Meconopsis horridula",
                 "Terminalia bellirica, Punica granatum & Phyllanthus emblica", "Cinnamomum bejolghota, Amomum subulatum & Zingiber officinale"]},
    13: {"stem": "Nuclear polyhedrosis virus (NPV), a bio-control agent, was found effective in controlling"},
    19: {"opts": ["Abscisic acid", "Gibberellic acid", "Ethrel", "Benzyl adenine"]},
}
KEY = {
    1: ("b", "PCR amplifies (makes millions of copies of) a chosen segment of DNA through repeated cycles of denaturation, primer annealing and extension."),
    2: ("b", "Phenology is the study of seasonal, recurring plant events (bud break, flowering, fruiting, leaf fall) in response to climate."),
    3: ("b", "Quinoa is Chenopodium quinoa; Chenopodium album is fat hen/ lamb's quarters and Amaranthus retroflexus is pigweed."),
    4: ("a", "Potato (Solanum tuberosum) originated in the Andes of South America (Peru-Bolivia region)."),
    5: ("c", "HLB (citrus greening) is caused by phloem-limited bacteria, 'Candidatus Liberibacter' species, spread by citrus psyllids."),
    6: ("d", "Bhutan applied in 1999 but has not yet joined the WTO; accession talks resumed in 2026."),
    7: ("b", "Aconitum, Gentiana urnula and Meconopsis horridula are high-altitude (alpine) medicinal plants; the other sets are low/ mid-altitude species."),
    11: ("d", "Radish and carrot are long-day plants (they bolt and flower in long days); sweet potato and chayote are short-day; tomato and pepper are day-neutral."),
    12: ("a", "In acid soils (pH below about 6-6.5) phosphorus, calcium, magnesium and molybdenum become less available, while iron, manganese, zinc and boron become more available."),
    13: ("a", "NPV of Helicoverpa armigera (HaNPV) is a widely used bio-pesticide against the gram pod borer/ tomato fruit borer; it does not control leafhoppers or nematodes."),
    15: ("a", "Carbon, hydrogen and oxygen (from CO2 and water) make up carbohydrates and fats - over 90% of plant dry matter."),
    16: ("b", "Nitrification inhibitors slow the conversion of ammonium to nitrate, reducing leaching and denitrification losses, so nitrogen-use efficiency rises."),
    17: ("b", "Low pH, low CEC, low Ca, Mg and K and Al/ Mn toxicity are the features of acid soils."),
    18: ("d", "Honeybees are the main and most effective pollinators of apple, which needs cross-pollination."),
    19: ("a", "Abscisic acid in the seed coat/ embryo keeps temperate fruit seeds dormant; it is broken down by stratification (moist chilling)."),
    21: ("a", "Pumice is a light, porous volcanic rock used as a growing medium for drainage and aeration."),
    23: ("c", "Shiitake is Lentinula edodes; Agaricus bisporus is button mushroom, Pleurotus ostreatus oyster mushroom, Volvariella volvacea paddy-straw mushroom."),
    24: ("a", "Ethylene triggers and speeds ripening of climacteric fruits; high CO2, low temperature and waxing delay it."),
    25: ("b", "Sodium benzoate is a widely permitted preservative (effective in acidic foods); boric acid is not permitted in food."),
    26: ("c", "Tulips, daffodils and narcissus are bulbous plants propagated most easily by offset bulbs (bulblets)."),
    27: ("a", "In a pad-and-fan system air is drawn through wet pads; evaporation cools the air (it raises, not lowers, humidity)."),
    29: ("a", "Vitamin A deficiency is the leading cause of preventable childhood blindness and causes night blindness."),
    30: ("b", "Marigold is a classic trap crop, e.g. attracting Helicoverpa away from tomato and repelling/ trapping nematodes."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Citrus tristeza virus (CTV) is spread from tree to tree in the field mainly by",
            ["aphids, especially the brown citrus aphid", "citrus psyllids", "soil nematodes", "wind-blown spores"], "a",
            "CTV is transmitted by aphids (Toxoptera citricida is the most efficient vector) and by infected budwood; psyllids spread HLB, not CTV."),
    new_mcq(2, T, "The Codex Alimentarius international food standards are set by a commission run jointly by",
            ["FAO and WHO", "WTO and UNEP", "UNICEF and WFP", "IFAD and UNDP"], "a",
            "The Codex Alimentarius Commission was set up by FAO and WHO in 1963; its standards are the reference for food safety in international trade."),
    new_mcq(3, T, "Which of the following is a MICRONUTRIENT for plants?",
            ["Nitrogen", "Potassium", "Boron", "Calcium"], "c",
            "Boron is needed in very small amounts (micronutrient); N and K are primary and Ca a secondary macronutrient."),
    new_mcq(4, T, "Which of the following apple varieties has a LOW chilling requirement and can be grown in warmer, lower-elevation areas?",
            ["Red Delicious", "Golden Delicious", "Anna", "Royal Delicious"], "c",
            "Anna needs only about 200-300 chilling hours, while the Delicious group needs roughly 800-1000 or more."),
    saq(1, T, "Answer the following on photoperiodism.\na) What do you understand by day-neutral, long-day and short-day plants? (2 marks)\nb) What are the advantages of growing day-neutral plants? (2 marks)\nc) Name some day-neutral plants. (1 mark)",
        [("a) Long-day plants flower when days are longer than a critical length (short nights), e.g. radish, carrot, spinach, lettuce; short-day plants flower when days are shorter than a critical length (long nights), e.g. chrysanthemum, poinsettia, sweet potato", 1.2),
         ("a) Day-neutral plants flower regardless of day length, once they reach a certain age/ size", 0.8),
         ("b) Can be grown in any season/ latitude/ altitude, year-round and off-season production, staggered planting, continuous harvest, fewer flowering failures, wide adaptability, higher income", 2),
         ("c) Any of: tomato, chilli/ pepper, cucumber, day-neutral strawberry, maize, beans, rose, sunflower", 1)],
        "a) Plants respond to the length of day and night (photoperiodism). Long-day plants flower only when the day is longer than a critical length (the night shorter), as in late spring and summer - e.g. radish, carrot, spinach, lettuce, beetroot. "
        "Short-day plants flower only when the day is shorter than a critical length (the night longer), as in autumn - e.g. chrysanthemum, poinsettia, sweet potato, many rice varieties. "
        "Day-neutral plants flower regardless of day length, once they reach a certain age or size.\n"
        "b) Advantages of day-neutral plants: they can be grown in any season and at different latitudes and altitudes; they allow year-round, off-season and staggered production and continuous harvesting (e.g. day-neutral strawberries fruit through the season); flowering is not delayed or prevented by an unsuitable day length; one variety suits many areas; and farmers can time harvests for better prices.\n"
        "c) Examples: tomato, chilli/ sweet pepper, cucumber, day-neutral strawberry, maize, French bean, rose and sunflower."),
    saq(2, T, "There are several systems of classifying the diverse vegetable crops grown throughout the world. What are they?",
        [("Botanical classification: by family, genus, species (e.g. Solanaceae - tomato, potato, brinjal; Cucurbitaceae; Brassicaceae)", 1),
         ("Classification by edible part used: roots, tubers, bulbs, stems, leaves, flowers (inflorescence), fruits, seeds (e.g. carrot, potato, onion, asparagus, spinach, cauliflower, tomato, pea)", 1),
         ("Classification by temperature/ season: cool-season (cabbage, pea) and warm-season (tomato, cucurbits); hardy, semi-hardy, tender", 1),
         ("Classification by life cycle: annual, biennial, perennial", 1),
         ("Classification by method of culture/ use: e.g. cole crops, root crops, bulb crops, solanaceous, cucurbits, salad crops, greens/ potherbs, legumes; also by tolerance to soil acidity, salinity or rooting depth", 1)],
        "Vegetables can be classified in several ways: "
        "1. Botanical classification - by family, genus and species, which groups crops with similar flowers, pests and needs: Solanaceae (tomato, potato, brinjal, chilli), Cucurbitaceae (cucumber, pumpkin, squash), Brassicaceae (cabbage, cauliflower, radish), Fabaceae (beans, peas), Alliaceae/ Amaryllidaceae (onion, garlic). "
        "2. By the edible part used - root (carrot, radish), tuber (potato), bulb (onion, garlic), stem (asparagus, kohlrabi), leaf (spinach, cabbage, lettuce), flower/ inflorescence (cauliflower, broccoli), immature or mature fruit (tomato, okra, cucumber) and seed (pea, beans). "
        "3. By temperature requirement/ season - cool-season crops (cabbage, peas, carrot, spinach) and warm-season crops (tomato, chilli, beans, cucurbits); or hardy, semi-hardy and tender to frost. "
        "4. By life cycle - annual (tomato, okra), biennial (cabbage, carrot, onion grown for seed) and perennial (asparagus, chayote). "
        "5. By method of cultivation and use (horticultural classification) - cole crops, root crops, bulb crops, solanaceous fruit vegetables, cucurbits, legumes, salad crops, greens/ potherbs and perennial vegetables. Other bases are tolerance to soil acidity or salinity and rooting depth."),
    saq(3, T, "The overall 'quality' of a seed lot is composed of several different aspects, each of which can be separately defined and determined. What are they?",
        [("Genetic purity (true to variety/ trueness to type) and physical purity (free from inert matter, weed seeds, other crop seeds)", 1.5),
         ("Germination capacity and seed vigour", 1.5),
         ("Moisture content (safe storage)", 0.5),
         ("Seed health (free from seed-borne diseases and insects)", 1),
         ("Physical attributes: size, weight/ uniformity, colour, test weight; freedom from damage", 0.5)],
        "The quality of a seed lot is made up of: "
        "1. Genetic purity - the seed is true to the named variety (trueness to type), without off-types or admixture with other varieties. "
        "2. Physical (analytical) purity - the percentage by weight of pure seed of the crop, free from inert matter (soil, chaff, stones), weed seeds and seeds of other crops. "
        "3. Germination - the percentage of seeds that produce normal seedlings under standard laboratory conditions. "
        "4. Vigour - the ability of the seeds to emerge quickly and uniformly and to establish strong seedlings under field conditions, including stress. "
        "5. Moisture content - low enough for safe storage (often 8-12% depending on the crop), as high moisture lowers viability and encourages fungi and insects. "
        "6. Seed health - freedom from seed-borne pathogens (fungi, bacteria, viruses) and insect infestation. "
        "7. Physical attributes - seed size, weight (test weight), uniformity and colour, and freedom from mechanical damage. "
        "Each is measured separately by standard seed tests (e.g. ISTA rules), and certified seed must meet minimum standards for each."),
]
C1 = """Case 1
The primary mandate of Department of Agriculture is to enhance crop production towards improving food and nutrition security, reducing poverty and increasing household income. However, crop production is far less than what is required. For example, vegetable self-sufficiency stands at 86% and rice self-sufficiency stands at 45%. We need to enhance production further in order to make Bhutan self-sufficient in food production and also to improve the household income and nutritional status of Bhutanese people. Your write-up should cover the following key questions."""
C2 = """Case 2
Propagation is an art of multiplication of plants. The fruit plants are propagated both by sexual or asexual methods. In sexual method, the plants are raised from seeds whereas in asexual method, the plants are raised from a vegetative part. Both the methods have their own advantages and disadvantages. Please write an essay on propagation covering the following topics."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What are the key interventions that need to be implemented to make Bhutan self-sufficient in food production?", 20,
     [("Land and water: protect and bring back fallow/ uncultivated land, land development and terracing, irrigation (new schemes, renovation, drip/ sprinkler, water harvesting)", 4),
      ("Inputs and technology: quality seeds and planting materials of improved/ hybrid varieties, soil fertility (organic manure, balanced fertilisers), protected cultivation (greenhouses) for off-season vegetables, integrated pest management", 4),
      ("Farm mechanisation (power tillers, transplanters, harvesters) to overcome labour shortage; human-wildlife conflict control (electric fencing, insurance)", 4),
      ("Extension, research and capacity: commercial/ cluster farming, youth in agriculture, training, research on varieties and practices, climate-resilient agriculture", 4),
      ("Markets and support: farm roads, collection and storage (cold stores), post-harvest management, buy-back/ minimum support prices, credit, cooperatives, import substitution policies; monitoring of self-sufficiency", 4)],
     "Bhutan's low self-sufficiency (in 2016 about 86% for vegetables and 45% for rice) comes from small, steep and scattered farms, land left fallow, shortage of farm labour as youth migrate, limited irrigation, crop losses to wild animals, pests and climate, and weak marketing. Key interventions:\n"
     "Land and water: protect agricultural land from conversion, bring fallow land back into use, develop terraces and land, and expand irrigation - new and renovated canals, water harvesting ponds, and efficient drip and sprinkler systems so that a second crop or winter vegetables can be grown.\n"
     "Inputs and technology: supply quality seeds and planting materials of high-yielding, hybrid and climate-resilient varieties on time; improve soil fertility with compost, farmyard manure, green manure and balanced fertilisers; promote protected cultivation (polyhouses, low tunnels) for off-season and winter vegetables; use integrated pest and disease management to cut losses.\n"
     "Mechanisation and wildlife: farm machinery suited to terraces (power tillers, mini-tillers, transplanters, threshers) to overcome labour shortage, with hiring services; solar/ electric fencing, guarding and crop insurance against human-wildlife conflict, a major cause of fallow land.\n"
     "Extension, research and people: cluster and commercial farming, group/ cooperative farming, incentives for youth to farm, strong extension and farmer training, and research on improved varieties and practices, climate-smart agriculture and adaptation.\n"
     "Markets and support: farm roads, collection centres, cold storage and post-harvest handling to cut losses; assured markets (buy-back schemes, school and institutional feeding using local produce, support prices), access to credit, and policies favouring import substitution; regular monitoring of production and self-sufficiency targets. Together these raise yields, area and income, making Bhutan more self-sufficient and its people better nourished."),
    ("2. What do you understand by the term 'plant breeding'? How can plant breeding play a role in increasing Bhutan's food self-sufficiency target?", 15,
     [("Definition: the art and science of changing the genetic make-up of plants to develop improved varieties (yield, quality, resistance, adaptation)", 3),
      ("Methods: introduction and selection (mass, pure-line), hybridisation and selection, hybrid varieties (heterosis), mutation breeding, polyploidy, molecular marker-assisted selection/ biotechnology", 4),
      ("Role: high-yielding varieties and hybrids for rice, maize and vegetables; resistance to diseases and pests (blast, late blight, HLB-tolerant rootstocks); tolerance of cold, drought, flood and climate change", 5),
      ("Role: varieties for different altitudes/ seasons (off-season, early/ late), better nutrition (biofortified), quality and shelf life; local seed production and conserving local landraces; Bhutan examples (released rice/ maize/ vegetable varieties)", 3)],
     "Plant breeding is the art and science of improving the genetic make-up of crop plants to produce new varieties that are better than the existing ones in yield, quality, resistance to pests and diseases, and adaptation to the environment.\n"
     "Main methods: plant introduction and adaptation trials; selection (mass and pure-line selection) from local landraces; hybridisation followed by selection (pedigree, bulk, backcross); F1 hybrid varieties that exploit heterosis; mutation breeding; polyploidy; and modern tools such as marker-assisted selection and tissue culture.\n"
     "Role in food self-sufficiency: (1) High-yielding varieties and hybrids of rice, maize, potato and vegetables raise output from the same small area of land, which is critical in Bhutan where arable land is limited. (2) Resistance and tolerance - varieties resistant to rice blast, potato late blight, maize diseases and insect pests, and tolerant of cold at high altitude, drought, flooding and other effects of climate change, reduce crop losses. "
     "(3) Adaptation to Bhutan's very different altitudes and seasons - early, late and off-season varieties, cold-tolerant rice for higher valleys, varieties suited to winter cropping in the south - extend the growing season and cropping intensity. "
     "(4) Quality and nutrition - biofortified varieties (e.g. zinc or iron-rich rice, vitamin A-rich crops), better taste and keeping quality improve nutrition and reduce post-harvest losses. "
     "(5) Using and conserving local landraces (e.g. red rice) as breeding material and producing seed of released varieties within the country make the seed system self-reliant. Bhutan's agricultural research centres have released many improved rice, maize and vegetable varieties through introduction, selection and hybridisation; continued breeding and seed multiplication are a long-term base for self-sufficiency."),
    ("3. What is food fortification? Should Bhutan go for food fortification in order to improve our food and nutrition security? If so, which food or crop should we fortify?", 15,
     [("Definition: deliberately adding essential micronutrients (vitamins, minerals) to commonly eaten foods to improve nutritional quality and public health; types - mass, targeted, market-driven; biofortification through breeding/ agronomy", 4),
      ("Should Bhutan: yes, as a cost-effective complement to dietary diversity and supplementation, because micronutrient deficiencies (anaemia/ iron, vitamin A, iodine, zinc, folate) persist, especially in women and children; reasoned argument with conditions (standards, monitoring, costs)", 5),
      ("Which foods: staples eaten widely - rice (fortified rice kernels with iron, folic acid, B12), wheat flour, edible oil (vitamins A and D), salt (iodine - already iodised in Bhutan), and biofortified crops (orange-fleshed sweet potato, zinc rice, iron beans), with justification", 6)],
     "Food fortification is the deliberate addition of essential micronutrients - vitamins and minerals such as iron, folic acid, vitamin B12, zinc, iodine and vitamins A and D - to foods that people commonly eat, in order to improve the nutritional quality of the diet and public health with little change in eating habits. It can be mass (staples for everyone), targeted (e.g. foods for young children or school meals) or market-driven; biofortification raises nutrient levels in the crop itself through breeding or fertilisers.\n"
     "Should Bhutan fortify? Yes - as a cost-effective complement to (not a replacement for) a diverse diet, nutrition education and supplementation. Micronutrient deficiencies such as anaemia (iron deficiency) in women and children, and deficiencies of vitamin A, zinc and B-vitamins, have been public health concerns, while diets are dominated by rice and many people cannot afford a varied diet throughout the year. Fortification reaches large numbers of people through foods already eaten, needs no change in behaviour and has a high return. It needs food standards and legislation, quality control at mills and importers, monitoring and attention to cost, so that it is safe and effective.\n"
     "What to fortify: rice, the main staple (fortified rice kernels with iron, folic acid, vitamin B12 and zinc, starting with school feeding and institutions); wheat flour and noodles; edible oil with vitamins A and D; salt with iodine (Bhutan already uses iodised salt, which controlled iodine deficiency); and, through agriculture, biofortified crops such as orange-fleshed sweet potato and vitamin A maize, zinc- and iron-rich rice and iron-rich beans. Staples that are centrally processed or imported are the most practical to fortify."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Advantages and disadvantages of sexual and asexual methods of propagation.", 10,
     [("Sexual - advantages: easy and cheap, large numbers, long-lived and vigorous deep-rooted trees, only way for some crops (papaya, many vegetables) and for raising rootstocks, new varieties in breeding, polyembryony (true-to-type nucellar seedlings in mango/ citrus), virus-free mostly", 2.5),
      ("Sexual - disadvantages: not true to type (variable), long juvenile period/ late bearing, tall trees hard to manage, cannot use rootstock benefits, seedless crops cannot be raised", 2.5),
      ("Asexual - advantages: true to type (uniform), early bearing, dwarf/ manageable trees, use of rootstocks (disease/ soil tolerance, dwarfing), seedless varieties, top-working/ changing varieties, repairing trees", 2.5),
      ("Asexual - disadvantages: costly, needs skill, fewer plants, shorter-lived and shallow-rooted in some, can spread viruses/ diseases, no new variation", 2.5)],
     "Sexual propagation (from seed). Advantages: simple and cheap; large numbers of plants can be raised; seedling trees are vigorous, long-lived and deep-rooted, tolerant of drought; it is the only practical method for some crops (papaya, many vegetables, arecanut, coconut) and for raising rootstocks; it creates variation used by breeders to develop new varieties; most viruses are not carried through seed; in polyembryonic mango and citrus, nucellar seedlings come true to type. "
     "Disadvantages: seedlings of cross-pollinated fruit trees are not true to type and vary in yield and quality; they have a long juvenile period and bear late; trees are tall and hard to spray, prune and harvest; the benefits of special rootstocks cannot be used; seedless varieties cannot be raised.\n"
     "Asexual (vegetative) propagation. Advantages: plants are true to type and uniform; they bear earlier; rootstocks give dwarfing, tolerance to soil problems, pests and diseases (e.g. collar rot, woolly aphid); seedless varieties (banana, pineapple, grape) can be multiplied; varieties can be changed by top-working and damaged trees repaired (bridge grafting). "
     "Disadvantages: more costly and needs skilled labour; fewer plants from one mother; some vegetatively raised plants are shorter-lived or shallow-rooted; viruses and other diseases pass from mother plants; no new variation is produced."),
    ("2. Describe the different vegetative methods of propagation.", 20,
     [("Cuttings: stem (hardwood, semi-hardwood, softwood, herbaceous), root and leaf cuttings, use of rooting hormones (IBA), examples (grape, fig, pomegranate, rose)", 4),
      ("Layering: simple/ tongue, trench, mound (stool), air layering (gootee), serpentine, tip layering, examples (litchi, guava, apple rootstocks)", 4),
      ("Grafting: whip/ tongue, cleft, veneer, side, approach (inarching), soft-wood/ epicotyl, bridge grafting, examples (apple, mango, walnut)", 4),
      ("Budding: T or shield budding, patch, chip, ring, I-budding, examples (citrus, peach, apple, rose)", 4),
      ("Specialised structures: runners/ stolons, suckers, offsets, crowns/ slips, bulbs, corms, tubers, rhizomes, tuberous roots; and micropropagation (tissue culture)", 4)],
     "1. Cuttings: a detached piece of stem, root or leaf is made to form roots and shoots. Stem cuttings may be hardwood (dormant mature wood - grape, fig, pomegranate, apple rootstocks), semi-hardwood (lemon, olive), softwood (rose, hibiscus) or herbaceous (chrysanthemum, carnation); root cuttings (blackberry, breadfruit) and leaf cuttings (begonia) are also used. Rooting hormones such as IBA, mist and suitable media improve rooting.\n"
     "2. Layering: roots are formed on a stem while it is still attached to the mother plant, then it is detached. Types: simple layering (bending a shoot into the soil), tongue, tip layering (blackberry), serpentine, trench, mound or stool layering (apple rootstocks such as M9, MM106; guava), and air layering or gootee (litchi, guava, pomegranate), where a ringed shoot is wrapped in moist moss and polythene.\n"
     "3. Grafting: a scion (shoot of the desired variety) is joined to a rootstock so that their cambium layers unite and grow as one plant. Methods: whip and tongue (apple, pear), cleft (top-working, walnut, mango), veneer and side grafting (mango, cashew), approach grafting or inarching (mango, sapota), softwood and epicotyl/ stone grafting (mango), and bridge grafting to repair damaged trunks.\n"
     "4. Budding: a single bud with a piece of bark is inserted into the rootstock - a form of grafting that saves scion wood. Types: T or shield budding (citrus, rose, peach, apple), patch budding (thick-barked plants such as walnut, mango), chip budding (apple, grape), ring and I-budding.\n"
     "5. Specialised vegetative structures: runners and stolons (strawberry), suckers (banana, pineapple), slips and crowns (pineapple), offsets (date palm), bulbs (onion, tulip), corms (gladiolus), stem tubers (potato), rhizomes (ginger, turmeric, cardamom) and tuberous roots (sweet potato, dahlia).\n"
     "6. Micropropagation: aseptic culture of small plant parts on nutrient media to produce large numbers of identical, disease-free plants (banana, strawberry, potato)."),
    ("3. What is the most common method of propagating the following fruits and nuts: (i) apple; (ii) mandarin; (iii) arecanut?", 10,
     [("(i) Apple: grafting (whip and tongue/ tongue grafting in winter) or T/ chip budding of the scion variety on seedling (crab apple) or clonal rootstocks (M9, M26, MM106, MM111) raised by mound/ stool layering", 4),
      ("(ii) Mandarin: seedlings (polyembryonic, nucellar - common in Bhutan) and T-budding/ shield budding on rootstocks such as rough lemon, Rangpur lime, trifoliate orange/ Troyer citrange; disease-free certified budwood", 3),
      ("(iii) Arecanut: only by seed (sexual) - selected mother palms, ripe nuts sown in nursery, seedlings transplanted; no vegetative method", 3)],
     "(i) Apple: by grafting and budding. The scion variety (e.g. Red/ Royal/ Golden Delicious) is tongue (whip and tongue) grafted in late winter or T/ chip budded in summer onto rootstocks - seedling (crab apple) rootstocks or clonal Malling and Malling-Merton rootstocks (M9, M26, MM106, MM111) which are themselves multiplied by mound (stool) layering.\n"
     "(ii) Mandarin: traditionally by seed - mandarin is polyembryonic, so nucellar seedlings are largely true to type, and seedling orchards are common in Bhutan; for improved orchards, by T (shield) budding of selected scions onto rootstocks such as rough lemon, Rangpur lime, trifoliate orange or Troyer/ Carrizo citrange, using certified disease-free (HLB- and CTV-free) budwood raised in insect-proof nurseries.\n"
     "(iii) Arecanut: only by seed. Fully ripe nuts from high-yielding, regular-bearing mother palms are sown in a nursery; seedlings are raised in beds or polybags for 12-18 months and the vigorous ones transplanted. Arecanut, a single-stemmed palm, cannot be propagated vegetatively."),
    ("4. Micropropagation and its advantages and disadvantages.", 10,
     [("Definition and stages: in-vitro aseptic culture of small explants (shoot tip, meristem, node) on nutrient medium with growth regulators; stages - establishment, multiplication, rooting, hardening/ acclimatisation", 4),
      ("Advantages: rapid mass multiplication, true to type, disease-/ virus-free (meristem culture), year-round in small space, uniform plants, conservation and exchange of germplasm, difficult-to-propagate crops", 3),
      ("Disadvantages: costly lab, equipment and skilled staff; contamination; somaclonal variation; hardening losses; risk of mass multiplying a hidden pathogen or error; not economic for all crops", 3)],
     "Micropropagation is the rapid multiplication of plants in vitro: small pieces of tissue (explants such as shoot tips, meristems or nodal segments) are surface-sterilised and grown under aseptic conditions on a nutrient medium (e.g. MS medium) with sugar and growth regulators (cytokinins for shoot multiplication, auxins for rooting) under controlled light and temperature. "
     "Stages: (1) selection and preparation of the mother plant; (2) establishment of a clean culture; (3) shoot multiplication by repeated subculture; (4) rooting; (5) hardening (acclimatisation) in a greenhouse before field planting. It is used for banana, strawberry, potato, orchids, apple rootstocks and many ornamentals.\n"
     "Advantages: very rapid multiplication of large numbers of plants from a small amount of material; plants are true to type and uniform; disease- and virus-free plants through meristem culture; production all year round in a small space independent of season; useful for crops that are hard to propagate by conventional methods or seedless; safe exchange and conservation of germplasm.\n"
     "Disadvantages: high cost of laboratory, equipment, chemicals and skilled staff; risk of contamination that can wipe out cultures; somaclonal variation (off-types) after many subcultures; losses during hardening; a hidden pathogen or a wrong clone can be multiplied on a large scale; not economic for crops easily propagated by cheaper methods."),
])
PATTERN = STANDARD
