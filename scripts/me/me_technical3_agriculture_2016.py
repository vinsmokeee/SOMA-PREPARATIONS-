"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2016 - real paper (RCSC PDF; exam held 2 Oct 2016).
Standard pattern, same as the 2024 Agriculture paper (the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases (answer one).
Re-layout: none needed for marks. Each 2016 case is a single 50-mark essay question, so each case here has one question of
50 marks (the case statement is the passage, the essay task is the question).
Repeats (same question already live for Agriculture, recorded as 2016 appearances, NOT loaded and not padded):
MCQ 2 (de-hulled rice grain: caryopsis), 7 (Golden Rice and vitamin A: live 'Golden Rice is rich in', same options),
19 (CEC 5-15 meq/100 g), 23 (NOT an essential micronutrient), 24 (maize belongs to Poaceae), 30 (tariff on Indian rice and
the demand curve). So Part I has 24 MCQs here.
Kept although similar to a live item: MCQ 5 (Golden Rice biosynthesises beta-carotene; the live item asks the vitamin);
short answer 1 (disease-pathogen matching; one pair, potato late blight, is also a live MCQ).
Replaced by new MCQs of the same kind (marked new): 1 (colour that attracts the Chinese citrus fly: a Bhutan field study found
orange and green-yellow spheres best (J. Econ. Entomol. 99(5), 2006, https://doi.org/10.1603/0022-0493-99.5.1651), a Hunan study
found green (Florida Entomologist 101(2), 2018, https://doi.org/10.1653/024.101.0217): two options defensible) -> N1;
11 (stem says Bhutan has four agro-ecological zones; Bhutan uses six, so the stem is flawed) -> N2; 12 (Zhemgang spans several
zones: no single key) -> N3; 13 (number of traditional rice varieties recorded: figure could not be confirmed and changes) -> N4;
14 (which is NOT a high-altitude traditional rice variety: Bhutanese variety names could not be confirmed) -> N5; 16 (year farm
mechanisation started in Bhutan: sources show Japanese support from 1964 and the Agriculture Machinery Centre by 1983, no clear
start year) -> N6; 20 (aluminium toxicity of Bhutanese soils: rating could not be confirmed) -> N7; 21 (average N removed by a rice
crop: depends on yield; source of the figure unknown) -> N8.
Fixes: MCQ 15 option 'Subsequintial cropping' -> 'Sequential cropping'; MCQ 28 'f.spontanea' -> 'f. spontanea'; short answer 1
'Cersospora' -> 'Cercospora', 'Puccinia grammis' -> 'Puccinia graminis'.
Figures: short answer 3 (wheat flower, hand-drawn) cropped to public/papers/me/tech3-agriculture-2016-wheat-flower.png. Labels
read as a = awn, b = lemma, c = anther, d = filament, e = palea (an expert should confirm b/e: the drawing is simple).
Short answer 4 c) (interquartile range) depends on the quartile method: 4 by the median-of-halves method; other methods accepted.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2016, batch 1"
GROUP_TAG = "agri2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Agriculture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

MCQ = r"""[
{
"n": 1,
"stem": "The Chinese citrus fruit flies are found to be attracted to",
"opts": [
"blue colour.",
"green colour.",
"orange colour.",
"red colour."
]
},
{
"n": 2,
"stem": "De-hulled rice grain is called",
"opts": [
"Rachilla",
"Awn",
"Tegmen",
"Caryopsis"
]
},
{
"n": 3,
"stem": "The optimal temperature (in degree Celsius) for flowering of rice plant is",
"opts": [
"18-22",
"20-25",
"30-33",
"25-30"
]
},
{
"n": 4,
"stem": "The part of the cereal grain that we eat as food is",
"opts": [
"Endosperm",
"Lemma",
"Palea",
"Scutellum"
]
},
{
"n": 5,
"stem": "Golden rice, although a GMO crop, has earned much fame for its ability to biosynthesize",
"opts": [
"Folic acid",
"Beta-carotene",
"Vitamin C",
"Vitamin D"
]
},
{
"n": 6,
"stem": "Temperature which is one of the factors influencing physiological processes during crop growth, decreases as elevation increases. In general for every 100 metres increase in elevation, temperature (in degree Celsius) decreases by",
"opts": [
"0.1",
"1.0",
"0.6",
"1.7"
]
},
{
"n": 7,
"stem": "Golden rice, a genetically engineered rice variety, contains precursors for",
"opts": [
"Vitamin K",
"Vitamin A",
"Vitamin C",
"Vitamin D"
]
},
{
"n": 8,
"stem": "The gene for yellow colour in Golden Rice was taken from which of the following flowers?",
"opts": [
"Marigold",
"Chrysanthemum",
"Daffodil",
"Tulip"
]
},
{
"n": 9,
"stem": "In cereal breeding, hybrid vigor is expressed at",
"opts": [
"F1 generation",
"F2 generation",
"F5 generation",
"F7-F8 generation"
]
},
{
"n": 10,
"stem": "The New Rice for Africa (NERICA) is a cross between",
"opts": [
"O. sativa and O. glaberrima",
"O. sativa and O. nivara",
"O. sativa and O. rufipogon",
"O. sativa and O. spontanea"
]
},
{
"n": 11,
"stem": "In Bhutan, four agro-ecological zones have been identified based on altitude, temperature and rainfall. For example, a zone with 1200-1800 masl, 17oC mean temperature and 850- 1200 mm rainfall is classified as",
"opts": [
"Warm temperate",
"Dry subtropical",
"Humid subtropical",
"Wet subtropical"
]
},
{
"n": 12,
"stem": "Zhemgang Dzongkhag’s agro-ecological matches that of",
"opts": [
"Warm temperate",
"Dry subtropical",
"Humid subtropical",
"Wet subtropical"
]
},
{
"n": 13,
"stem": "Bhutanese farmers grow many traditional varieties of rice. How many have been recorded so far?",
"opts": [
"55",
"305",
"500",
"920"
]
},
{
"n": 14,
"stem": "Which of the following is NOT a high altitude traditional rice variety of Bhutan?",
"opts": [
"Jaswa",
"Naam",
"Hasey",
"Dumbja"
]
},
{
"n": 15,
"stem": "Raising a subsequent or second crop from the main crop is called",
"opts": [
"Ratooning",
"Double-cropping",
"Relay cropping",
"Subsequintial cropping"
]
},
{
"n": 16,
"stem": "The development of farm mechanization in Bhutan started in the year",
"opts": [
"1963",
"1973",
"1983",
"1993"
]
},
{
"n": 17,
"stem": "Nitrate-nitrogen can be lost from soil to the atmosphere by conversion to gaseous N2O or N2 under anaerobic conditions by a variety of bacteria. This process is called",
"opts": [
"Nitrification",
"Denitrification",
"Ammonification",
"Nitrogen mineralization"
]
},
{
"n": 18,
"stem": "A typical Japanese-made Kubota powertiller has",
"opts": [
"12 horsepower",
"40 horsepower",
"100 horsepower",
"300 horsepower"
]
},
{
"n": 19,
"stem": "Soils with cation exchange capacity in the range of 5-15 meq.100g-1 would be classified as having",
"opts": [
"Low CEC",
"Moderate CEC",
"High CEC",
"Very high CEC"
]
},
{
"n": 20,
"stem": "In general, with regard to aluminium toxicity, Bhutanese soils are characterized as having",
"opts": [
"Minimal toxicity",
"Medium toxicity",
"High toxicity",
"Very high toxicity"
]
},
{
"n": 21,
"stem": "Studies have found that on average a rice crop can remove",
"opts": [
"25 kg N per ha",
"46 kg N per ha",
"77 kg N per ha",
"92 kg N per ha"
]
},
{
"n": 22,
"stem": "Nutrient deficiency symptoms can usually show on leaves. For example deficiency of Mg, K and Mo are visible mostly in",
"opts": [
"young leaves.",
"mid-age leaves.",
"mature leaves.",
"leaves of any age."
]
},
{
"n": 23,
"stem": "Which of the following is NOT an essential micro-nutrient for plant growth?",
"opts": [
"Phosphorus",
"Iron",
"Zinc",
"Manganese"
]
},
{
"n": 24,
"stem": "When we say maize belongs to Poacea, we are referring to its",
"opts": [
"Order",
"Family",
"Sub-family",
"Genus"
]
},
{
"n": 25,
"stem": "Which of the following is a distinguishing feature of sedges?",
"opts": [
"Usually monocots with two ranked leaves.",
"Leaves have ligules and auricles.",
"Stems are usually triangular.",
"Have tap root system."
]
},
{
"n": 26,
"stem": "Which of the following is a broadleaved weed?",
"opts": [
"Potamogeton distinctus",
"Cyperus difformis",
"Cynodon dactylon",
"Setaria pumila"
]
},
{
"n": 27,
"stem": "The chemical Butachlor is a",
"opts": [
"Herbicide",
"Fungicide",
"Rodenticide",
"Insecticide"
]
},
{
"n": 28,
"stem": "Oryza sativa f.spontanea is a",
"opts": [
"Red rice variety exported to USA",
"Weedy rice",
"Upland rice",
"Lowland rice"
]
},
{
"n": 29,
"stem": "In general, when people’s income increase, the share of their demand for cereals in their food basket",
"opts": [
"increase",
"decrease",
"stays same",
"None of the above applies."
]
},
{
"n": 30,
"stem": "Suppose a tariff is put on import of Indian rice, the demand curve for Bhutanese-grown rice will",
"opts": [
"shift to left.",
"shift to right.",
"move vertically up.",
"move vertically down."
]
}
]"""

KEY = {
    3: ("c", "Rice flowering (anthesis) has an optimum of about 30-33 °C; above about 35 °C spikelets become sterile."),
    4: ("a", "The endosperm, the starchy food store of the grain, is the part eaten."),
    5: ("b", "Golden Rice was engineered to make beta-carotene (provitamin A) in the endosperm."),
    6: ("c", "Air temperature falls by about 0.6-0.65 °C for every 100 m rise in elevation (the normal lapse rate)."),
    8: ("c", "The phytoene synthase gene in the first Golden Rice came from daffodil (Narcissus pseudonarcissus); later Golden Rice 2 used a maize gene."),
    9: ("a", "Hybrid vigour (heterosis) is greatest in the F1 generation and declines in later generations."),
    10: ("a", "NERICA varieties come from crosses of Asian rice (Oryza sativa) with African rice (Oryza glaberrima)."),
    15: ("a", "Growing a second crop from the stubble (regrowth) of the harvested main crop is ratooning."),
    17: ("b", "Bacteria reduce nitrate to N2O and N2 gas under anaerobic conditions: denitrification."),
    18: ("a", "The common Kubota walking power tillers are about 12-14 hp; 40-300 hp are four-wheel tractors."),
    22: ("c", "Mg, K and Mo are mobile in the plant, so they move to new growth and deficiency shows first in older (mature) leaves."),
    25: ("c", "Sedges (Cyperaceae) usually have solid, triangular stems ('sedges have edges') and three-ranked leaves."),
    26: ("a", "Potamogeton distinctus (pondweed) is a broadleaved weed of paddy; Cyperus is a sedge, Cynodon and Setaria are grasses."),
    27: ("a", "Butachlor is a pre-emergence herbicide widely used in transplanted rice."),
    28: ("b", "Oryza sativa f. spontanea is weedy (red) rice, a weed of rice fields."),
    29: ("b", "As income rises the share of cereals (staples) in the food budget falls (Bennett's/ Engel's law), while spending on meat, dairy, fruit and vegetables rises."),
}
FIX = {
    15: {"opts": ["Ratooning", "Double-cropping", "Relay cropping", "Sequential cropping"]},
    28: {"stem": "Oryza sativa f. spontanea is a"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX)
Q += [
    new_mcq(1, T, "The Chinese citrus fly, a serious pest of mandarin in Bhutan, is scientifically known as", ["Bactrocera minax", "Bactrocera dorsalis", "Ceratitis capitata", "Dacus ciliatus"], "a",
            "The Chinese citrus fly is Bactrocera minax; B. dorsalis is the oriental fruit fly and C. capitata the Mediterranean fruit fly."),
    new_mcq(2, T, "In the six agro-ecological zones of Bhutan, the zone at about 150-600 masl with high rainfall is the", ["Wet subtropical zone", "Humid subtropical zone", "Dry subtropical zone", "Warm temperate zone"], "a",
            "The lowest zone (about 150-600 m, the southern foothills) is the wet subtropical zone; humid subtropical is about 600-1200 m and dry subtropical about 1200-1800 m."),
    new_mcq(3, T, "Agro-ecological zones are mainly delineated on the basis of", ["Climate (temperature and rainfall), altitude/ landform and soils", "Population density and markets", "Administrative boundaries", "Type of farm machinery used"], "a",
            "Agro-ecological zones group land with similar climate, landform/ altitude and soils, which decide which crops can be grown."),
    new_mcq(4, T, "The wild ancestor from which Asian cultivated rice (Oryza sativa) was domesticated is", ["Oryza rufipogon", "Oryza glaberrima", "Oryza longistaminata", "Oryza officinalis"], "a",
            "Asian rice was domesticated from the wild O. rufipogon (including its annual form O. nivara); O. glaberrima is African cultivated rice."),
    new_mcq(5, T, "Rice grown at high altitude is most at risk of spikelet sterility caused by", ["Low temperature at the booting and flowering stages", "High temperature at the seedling stage", "Excess sunshine at grain filling", "Deep flooding at tillering"], "a",
            "Cold (below about 15-20 °C) at booting (microspore stage) and flowering causes pollen sterility and empty grains, so high-altitude varieties need cold tolerance."),
    new_mcq(6, T, "The implement attached to a power tiller for preparing and puddling wet paddy fields is the", ["Rotary tiller (rotavator)", "Seed drill", "Thresher", "Reaper"], "a",
            "A rotary tiller (rotavator) churns the soil; in standing water it puddles the field for transplanting."),
    new_mcq(7, T, "Aluminium toxicity to crops is most common in soils that are", ["Strongly acidic (pH below about 5.5)", "Neutral (pH about 7)", "Calcareous", "Saline-sodic (pH above 8.5)"], "a",
            "Below about pH 5.5 aluminium dissolves as toxic Al3+, which damages roots; liming raises the pH and removes the toxicity."),
    new_mcq(8, T, "In flooded paddy fields, which nitrogen fertiliser is least suitable because its nitrogen is easily lost by denitrification and leaching?", ["Urea", "Ammonium sulphate", "Potassium nitrate", "Diammonium phosphate"], "c",
            "Nitrate nitrogen is lost by denitrification in the reduced layer and by leaching; ammonium-forming fertilisers (urea, ammonium sulphate) are preferred for paddy."),
]
Q += [
    saq(1, T, """Match the following diseases on the left with their causal agent on the right.
(a) Rice blast - (k) Magnaporthe grisea
(b) Wheat rust - (l) Phytophthora infestans
(c) Potato blight - (m) Cercospora
(d) Ginger rot - (n) Pythium aphanidermatum
(e) Maize gray leaf spot - (o) Puccinia graminis""",
        [("(a) Rice blast - (k) Magnaporthe grisea (Pyricularia oryzae)", 1), ("(b) Wheat rust - (o) Puccinia graminis", 1), ("(c) Potato blight - (l) Phytophthora infestans", 1),
         ("(d) Ginger rot - (n) Pythium aphanidermatum", 1), ("(e) Maize gray leaf spot - (m) Cercospora (C. zeae-maydis)", 1)],
        """(a) Rice blast - (k) Magnaporthe grisea (also called Magnaporthe oryzae; asexual stage Pyricularia oryzae).
(b) Wheat rust - (o) Puccinia graminis (stem/ black rust; other wheat rusts are also Puccinia species).
(c) Potato (late) blight - (l) Phytophthora infestans.
(d) Ginger (soft) rot - (n) Pythium aphanidermatum.
(e) Maize gray leaf spot - (m) Cercospora (Cercospora zeae-maydis)."""),
    saq(2, T, "Write five differences between monocots and dicots.",
        [("Any five, 1 mark each: cotyledons one vs two; leaf venation parallel vs net (reticulate); root system fibrous (adventitious) vs tap root; vascular bundles scattered vs in a ring; floral parts in threes vs fours/ fives; no vs present cambium/ secondary growth; pollen one pore vs three; examples (rice, maize, wheat vs beans, potato, mustard)", 5)],
        """1. Cotyledons: monocots have one cotyledon in the seed; dicots have two.
2. Leaf venation: monocot leaves have parallel veins; dicot leaves have net (reticulate) veins.
3. Roots: monocots have a fibrous (adventitious) root system; dicots usually have a tap root system.
4. Stem: in monocots the vascular bundles are scattered and there is no cambium, so there is normally no secondary growth; in dicots the bundles are arranged in a ring with cambium, allowing secondary thickening.
5. Flowers: monocot floral parts are in threes or multiples of three; dicot floral parts are in fours or fives.
(Also: monocot pollen has one pore, dicot pollen three. Examples: rice, maize, wheat, onion are monocots; beans, potato, mustard, apple are dicots.)"""),
    saq(3, T, "Name the parts labelled a to e in the following diagram of a wheat flower.",
        [("a - awn", 1), ("b - lemma", 1), ("c - anther", 1), ("d - filament", 1), ("e - palea", 1)],
        """a - awn (the bristle at the tip of the lemma).
b - lemma (the outer, larger bract enclosing the floret).
c - anther (holds the pollen).
d - filament (the stalk of the stamen).
e - palea (the inner, smaller bract).
The feathery structure in the centre is the stigma on top of the ovary.""",
        issues=["Hand-drawn figure: labels b (lemma) and e (palea) read from the drawing; an agronomist should confirm."], image="/papers/me/tech3-agriculture-2016-wheat-flower.png"),
    saq(4, T, """The following are data on the price (Nu/piece) of onion sold from 6 shops in Thimphu: 3, 7, 3, 4, 5, 8.
a) Find the median. (1 mark)
b) Find the mode. (1 mark)
c) Find the interquartile range. (1 mark)
d) Find the range. (1 mark)
e) If the price was collected from one more shop and the price was Nu. 18/piece, how would you describe that value in statistical terms? (1 mark)""",
        [("a) Ordered 3, 3, 4, 5, 7, 8: median = (4 + 5)/2 = Nu 4.5", 1), ("b) Mode = Nu 3 (occurs twice)", 1),
         ("c) Q1 = 3 (median of 3, 3, 4), Q3 = 7 (median of 5, 7, 8): IQR = 7 - 3 = Nu 4 (other quartile methods, e.g. 4.25, accepted with working)", 1),
         ("d) Range = 8 - 3 = Nu 5", 1), ("e) An outlier (extreme value): above Q3 + 1.5 x IQR = 7 + 6 = 13", 1)],
        """a) Arrange in order: 3, 3, 4, 5, 7, 8. With six values the median is the mean of the 3rd and 4th values: (4 + 5)/2 = Nu 4.5.
b) The mode is the most frequent value: Nu 3 (it occurs twice).
c) Lower half 3, 3, 4 gives Q1 = 3; upper half 5, 7, 8 gives Q3 = 7. Interquartile range = Q3 - Q1 = 7 - 3 = Nu 4. (With the (n + 1)/4 position method Q1 = 3 and Q3 = 7.25, IQR = 4.25; either is accepted with working.)
d) Range = largest - smallest = 8 - 3 = Nu 5.
e) Nu 18 is an outlier (an extreme value): it lies far above the rest of the data, beyond Q3 + 1.5 x IQR = 7 + 1.5 x 4 = 13. It would raise the mean and range sharply but hardly change the median."""),
]
C1 = """Case I
The agricultural subsidy provided to Bhutanese farmers is not adequate enough to encourage robust farming."""
C2 = """Case II
When inorganic fertilizer containing nitrogen, potassium and phosphorus is applied to the field soil, a chain of bio-chemical and physical processes takes place depending on the rate applied, soil type, cropping system and management decisions followed by the farmer. This determines the extent to which nutrients are taken up by crops or lost."""
Q += case("agri2016", 1, T, C1, items=[
    ("To what extent do you agree or disagree with this statement? Support your arguments with evidence.", 50,
     [("Introduction: what agricultural subsidies are (inputs, machinery, irrigation, fencing, transport, credit, price/ market support) and a clear stand on the statement", 5),
      ("Arguments that the subsidy is not adequate: small, scattered support that does not reach all farmers; high cost of labour, machinery and inputs; wildlife damage, small fragmented terraced farms, high transport costs, cheap imports and weak markets make farming unprofitable; youth leaving farms and fallow land rising; support not targeted or timely", 15),
      ("Arguments that subsidy is not the main problem/ is substantial: many inputs (seeds, seedlings, machinery hiring, irrigation, fencing, farm roads, extension) are already free or cost-shared; subsidies can create dependency, distort markets and are costly to the budget; the real constraints are labour, markets, wildlife, land, technology, attitudes", 15),
      ("Evidence and examples from Bhutan: rising food imports, fallow land, rural-urban migration, human-wildlife conflict losses, mechanisation and cost-sharing schemes, buy-back/ market support, results of commercial farming; uses data or reports where possible", 10),
      ("Conclusion and recommendations: smarter, targeted subsidies (for commercial and smallholder farmers, inputs plus markets, insurance, credit), invest in public goods (irrigation, roads, research, extension, fencing), monitor results", 5)],
     """Introduction: Agricultural subsidies are payments or support from the government that lower farmers' costs or raise their income: free or cost-shared seeds, seedlings and breeds, farm machinery and hiring services, irrigation channels, electric and chain-link fencing, farm roads, transport support, low-interest credit, buy-back schemes and free extension services. My view is that I partly agree: the level and targeting of subsidies are not enough on their own to make farming robust, but simply increasing subsidies would not solve the problem either.
Why the subsidy may be inadequate:
1. Bhutanese farming has high costs: steep, small and scattered terraced fields, difficult mechanisation, expensive and scarce labour, and high transport costs from remote villages. Subsidies cover only part of these extra costs.
2. Farmers face heavy losses from wild animals, pests, diseases and climate shocks (hailstorms, drought, floods), but compensation and crop insurance are limited.
3. Markets are small and cheap imported produce competes strongly, so even with input support many crops are not profitable; marketing and price support is weak.
4. Support is often spread thinly over many farmers and programmes, reaches some areas late or not at all, and is not always linked to what the farmer needs (inputs given without irrigation, markets or labour).
5. Evidence of weak incentives: continuing food imports (rice, vegetables, meat), large areas of fallow land, migration of youth to towns and an ageing farm population.
Why subsidy is not the whole answer:
1. Many services are already free or heavily subsidised: improved seeds and seedlings, machinery through cost-sharing and hiring, irrigation, fencing, farm roads and free extension. The problem is often how well they are used and maintained.
2. Too many subsidies can create dependency, reduce farmers' own investment, distort markets and are a heavy burden on a small national budget that depends on hydropower and grants.
3. The main constraints are structural: labour shortage, small landholdings, human-wildlife conflict, poor market access, low technology use, and the attitude that farming is not a respected career. These need investment and policy, not only subsidies.
Evidence and examples: farmers who joined commercial farming, contract farming or group marketing with assured buyers have expanded production, showing that markets matter as much as inputs; areas with good irrigation and fencing produce more and leave less land fallow; while subsidised inputs alone have not stopped fallow land rising.
Conclusion and recommendations: The statement is true to the extent that present support is not enough to make farming profitable and attractive, but the solution is better, smarter support rather than simply more subsidy: targeted support for commercial farmers and vulnerable smallholders; package support that links inputs with irrigation, fencing, mechanisation, credit and assured markets (buy-back, minimum support prices, school feeding); crop and livestock insurance; investment in public goods such as roads, research, extension and storage; and regular monitoring of whether subsidies actually increase production and incomes."""),
])
Q += case("agri2016", 2, T, C2, items=[
    ("Write an essay describing recommended practices that a farmer should follow in applying inorganic fertilizer, assuming a scenario where a farmer grows irrigated paddy followed by potato. Give examples, simple diagrams or chemical equations wherever necessary to better illustrate your points.", 50,
     [("Basic principles: soil testing, the 4R approach (right source, right rate, right time, right place), balanced NPK with organic manure, liming acid soils, using recommended rates for each crop", 10),
      ("Nitrogen processes and losses with equations: urea hydrolysis CO(NH2)2 + H2O -> 2NH3 + CO2; volatilisation of NH3; nitrification NH4+ -> NO2- -> NO3-; denitrification NO3- -> NO2- -> NO -> N2O -> N2 in flooded soil; leaching of nitrate", 10),
      ("Paddy practices: ammonium/ urea sources not nitrate; incorporate basal N into the reduced soil layer before transplanting (or deep placement of urea), split N top-dressing at tillering and panicle initiation into thin water; P and K basal; avoid applying on standing water/ before heavy rain; water management", 12),
      ("Potato practices: after draining the paddy, prepare well-drained ridges; NPK basal in furrows/ bands beside the seed tuber (not touching), N split with part at earthing-up; enough K (MOP or SOP) for tuber yield and quality; residual P/ K from paddy considered; FYM", 12),
      ("P and K behaviour and other good practice: P fixation by Fe/ Al in acid soils (band placement), flooding raises P availability; K leaching in light soils; safety, storage, records, avoiding water pollution; examples or a simple diagram", 6)],
     """Good fertiliser practice aims to give the crop the nutrients it needs while keeping losses and pollution low. The guiding idea is the "4R" approach: the right source, at the right rate, at the right time and in the right place, together with soil testing and organic manure.
1. General principles: test the soil for pH, organic matter, N, P and K and apply rates recommended for each crop and yield target; correct strong acidity with lime so that nutrients are available and aluminium is not toxic; combine inorganic fertiliser with farmyard manure or compost to improve soil structure and nutrient holding; keep records.
2. What happens to nitrogen in soil:
Urea is first hydrolysed by the urease enzyme: CO(NH2)2 + H2O -> 2NH3 + CO2. Ammonia can be lost to the air (volatilisation), especially at the surface and at high pH, or becomes ammonium (NH3 + H+ -> NH4+), which is held on clay and humus.
In aerated soil ammonium is nitrified by bacteria: NH4+ -> NO2- (Nitrosomonas) -> NO3- (Nitrobacter). Nitrate is not held by soil and is easily leached.
In flooded (anaerobic) soil nitrate is denitrified: NO3- -> NO2- -> NO -> N2O -> N2, and lost as gas.
Simple diagram of a flooded paddy soil: flood water / thin oxidised surface layer (nitrification, NH3 loss) / reduced layer below (ammonium stable, nitrate denitrified).
3. Practices for irrigated paddy:
- Use ammonium-forming sources (urea, ammonium sulphate, DAP) and avoid nitrate fertilisers.
- Apply the basal dose of N and all of the P and K at final puddling and mix it into the soil (the reduced layer) before transplanting, or place urea briquettes deep (5-10 cm), so that ammonium stays in the reduced layer and is not nitrified and then denitrified.
- Split nitrogen: about one-third to one-half basal, the rest as top-dressing at active tillering and at panicle initiation, applied into thin water (2-3 cm) when the field is not overflowing; do not apply before heavy rain or let fertilised water run off.
- Keep good water management and weed control so the crop uses the nutrients.
4. Practices for the potato that follows:
- Drain the paddy field early and prepare well-drained, fine ridges; potato needs aerated soil.
- Apply the basal dose of N, the full P and most of the K in furrows or bands beside the seed tubers (not in contact with them) and cover with soil; band placement reduces P fixation.
- Give the rest of the N at earthing-up (about 30-40 days after planting), mixing it into the soil to avoid volatilisation and leaching, as nitrate is easily leached in the drained soil.
- Supply enough potassium (muriate of potash, or sulphate of potash for better tuber quality) because potato removes much K, which improves tuber size, dry matter and storage.
- Allow for residual P and K from the paddy, and add well-rotted FYM.
5. Phosphorus and potassium behaviour: in acid soils P is fixed by iron and aluminium (and by calcium in alkaline soils) and becomes unavailable, so P is applied basally, placed near roots and acid soils are limed; flooding of paddy releases P, increasing its availability to rice. K can be leached from light sandy soils, so split K there.
6. Other good practice: use the recommended product and dose, do not over-apply (wasted money, lodging, pests, pollution of water by nitrate and phosphate), store fertiliser dry and safely, wash hands after handling, and follow up with crop observation and soil tests."""),
])
PATTERN = STANDARD
