"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2011 - real paper (RCSC PDF with a text
layer; exam date 30 October 2011). All 7 of 7 pages present; questions taken from the text layer and checked against the
page images. No figures.
Layout as printed: 30 MCQs x 1 (MCQs 1-17 with four options, 18-30 printed as fill-in-the-blanks), four short answers x 5,
two case options x 50 (answer one) - the same as the 2025 Horticulture paper (the latest), so it is ADDED to the pattern.
Re-layout notes:
- Fill-in-the-blank items 18-30 are written as MCQs: the paper's stem is kept and Claude added four options (the expected
  answer plus three plausible wrong ones). MCQ 22 asked for the local and the botanical name of betel vine: the local name
  (pani) is now given in the stem and the MCQ asks the botanical name.
- Each case was printed as one 50-mark calculation with no marks per ask. Case 1 (potato cost of production) is split into
  its five printed asks, 10 marks each; Case 2 (fertiliser for an apple orchard) into its four printed asks, 12 + 12 + 12 +
  14 = 50.
- Short answers 1-3 are single 5-mark questions (one mark per item asked).
Repeats (already live for Horticulture; recorded as 2011 appearances, NOT loaded and NOT padded): MCQ 4 (bulk of Bhutan's
apples exported to = live 2020 MCQ 'The major export markets for apple and citrus are'), MCQ 15 (macronutrient element =
live 2025 MCQ 'Example of macronutrient in plants:'), MCQ 27 (growing plants by misting the roots = aeroponics; live 2015
MCQ 'Aeroponic is a technology of growing plants without soil but with the use of' - same fact asked the other way),
MCQ 28 (yellowing from low chlorophyll = chlorosis; live 2018 MCQ 'Chlorosis is defined as' - same fact the other way),
short answer 4 (differentiate organic from conventional farming = live 2018 case question 'Write in detail the differences
between organic agriculture and conventional agriculture systems'). So this paper loads 21 real MCQs + 5 new (26), three
short answers and both cases.
Kept although similar: MCQ 23 (parthenocarpy) - the only similar live item is a Claude-written new blank (2022 short answer
2 c), so the real RCSC item is kept; MCQ 5 (Sangay Shamong = matsutake; live items ask the shiitake name and wild edible
mushrooms); MCQ 24 (micropropagation as a fill-in; the live 2020 case question asks its advantages and disadvantages);
short answer 1 (types of five fruits; a live MCQ asks only the botanical class of tomato); MCQ 10 (step not part of
hybridisation; the live MCQ asks the term emasculation).
Replaced by new MCQs (marked new):
- 1 (coordination centre for horticulture research: the key was RNRRDC Wengkhar in Mongar, but the centres were renamed
  ARDCs in 2016 and research was reorganised again in 2023, so the option names are out of date) -> N1 (CIP genebank).
- 2 (order four vegetables by Bhutan production: the 'options' are only the four vegetables, with no orders to choose from,
  and the ranking needs Bhutan figures that change every year) -> N2 (Solanaceae vegetable).
- 6 (term related to horticulture: floriculture was meant, but arboriculture is also treated as a branch of horticulture -
  two defensible answers) -> N3 (olericulture).
- 14 (transpiration NOT affected by: the number of branches changes leaf area and so the plant's total transpiration - no
  option is clearly unaffected) -> N4 (stomata).
- 20 (element commonly found in leafy greens: iron, calcium and magnesium are all correct) -> N5 (iron deficiency symptom).
Small fixes: MCQ 3 'It is originated from' -> 'It originated in'; MCQ 6/ 8/ 13/ 16 grammar; MCQ 17 stem made clear (the
storage that extends shelf life longest, to more than five months - cold storage alone also keeps some apples for months);
MCQ 25 'Gibberellins is' -> 'Gibberellin is'; Case 1 'potato is Chhokhor' -> 'potato in Chhokhor'.
Checked on the web (my own words): MCQ 1 - Wengkhar's main mandate is horticulture (FAO e-Agriculture profile,
https://www.fao.org/e-agriculture/users/sonam-rinchen; JICA, Horticulture Research and Development Project 2010-2015,
https://www2.jica.go.jp/en/evaluation/pdf/2016_0900523_4_f.pdf). Short answer 3 (apple): no Bhutan source ranks the apple
diseases - the key accepts apple scab, Marssonina blotch (premature leaf fall), powdery mildew or collar rot
(Vikaspedia, 'Apple diseases and symptoms', https://en.vikaspedia.in/agriculture/crop-production/integrated-pest-managment/ipm-for-fruit-crops/ipm-strategies-for-apple/apple-diseases-and-symptoms);
FLAGGED for a horticulturist.
Case 1: the paper does not define 'gross profit', 'net profit' and 'net return', and gives only direct (variable) costs, so
net profit and net return come out the same; the model states its definitions (1 ha = 2.471 acres) and the key accepts
other standard definitions with correct working - FLAGGED for an expert. Case 2 assumes 20:20:20 means kg of N, P2O5 and
K2O per acre, with urea 46% N, SSP 16% P2O5 and MOP 60% K2O.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2011, batch 1"
GROUP_TAG = "horti2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Horticulture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{"n": 3, "stem": "Desiree is one of the most popular potato varieties in Bhutan. It originated in", "opts": ["Bangladesh", "India", "Pakistan", "Netherlands"]},
{"n": 5, "stem": "The Latin name of Sangay Shamong is", "opts": ["Cantharellus cibarius", "Lentinus edodes", "Tricholoma matsutake", "Lyophyllum shimeji"]},
{"n": 7, "stem": "The Latin name of loquat is", "opts": ["Eriobotrya japonica", "Pieris japonica", "Camellia japonica", "Lonicera japonica"]},
{"n": 8, "stem": "Colocasia is a modified underground stem. It is classified as a", "opts": ["Bulb", "Tuber", "Corm", "Rhizome"]},
{"n": 9, "stem": "Which of the following is an artificial vegetative propagation technique?", "opts": ["Roots", "Buds", "Stolon", "Inarching"]},
{"n": 10, "stem": "Identify the step that is not related to hybridization.", "opts": ["Selfing of parent plants", "Layering", "Emasculation", "Crossing"]},
{"n": 11, "stem": "The process of uptake of oxygen and production of carbon dioxide in light by photosynthesizing tissue is called", "opts": ["Photolysis", "Photophosphorylation", "Photorespiration", "Photosynthesis"]},
{"n": 12, "stem": "Transfer of pollen by insects is called", "opts": ["Ornithophily", "Cheiropterophily", "Entomophily", "Anemophily"]},
{"n": 13, "stem": "Stunted growth and dark green leaves in mature plants are always associated with a deficiency of", "opts": ["Nitrogen", "Phosphorus", "Chlorine", "Zinc"]},
{"n": 16, "stem": "Malathion is a widely used pesticide. It is an", "opts": ["Carbamate", "Organochlorine", "Organophosphate", "Pyrethroid"]},
{"n": 17, "stem": "The storage method that can extend the shelf life of fruits such as apples the longest, to more than five months, is", "opts": ["Zero energy storage", "Cold storage", "Controlled atmosphere storage", "Well ventilated storage"]},
{"n": 18, "stem": "The Latin name of cabbage is Brassica oleracea var. ______", "opts": ["capitata", "botrytis", "gemmifera", "italica"]},
{"n": 19, "stem": "A hardy shrub native to Mongolia and Siberia (Hippophae rhamnoides) is found along the roads and riverbanks in Bumthang valley. Its common name is", "opts": ["Sea buckthorn", "Barberry", "Juniper", "Wild rose"]},
{"n": 21, "stem": "Grading of apples is done based on shape, colour and a third characteristic, which is", "opts": ["Size", "Taste", "Aroma", "Number of seeds"]},
{"n": 22, "stem": "The botanical name of betel vine, whose leaf (locally called pani) is chewed with areca nut, is", "opts": ["Piper betle", "Piper nigrum", "Areca catechu", "Piper longum"]},
{"n": 23, "stem": "Formation of fruit without fertilization is called", "opts": ["Parthenocarpy", "Apomixis", "Polyembryony", "Parthenogenesis"]},
{"n": 24, "stem": "______ is the multiplication of plants by the tissue culture technique.", "opts": ["Micropropagation", "Layering", "Stooling", "Cuttage"]},
{"n": 25, "stem": "Gibberellin is a hormone that can induce the development of fruit", "opts": ["Without seeds (parthenocarpic fruit)", "Abscission (fruit drop)", "Ripening through ethylene production", "Dormancy"]},
{"n": 26, "stem": "Plants that grow and obtain their nourishment from dead and decaying organic matter of plants and animals are called", "opts": ["Saprophytes", "Parasites", "Epiphytes", "Autotrophs"]},
{"n": 29, "stem": "The edible part of apple is the", "opts": ["Fleshy thalamus (receptacle)", "Endocarp", "Seed coat", "Endosperm"]},
{"n": 30, "stem": "The acceleration of the ability to flower by a chilling treatment is called", "opts": ["Vernalisation", "Stratification", "Scarification", "Photoperiodism"]}
]"""
KEY = {
    3: ("d", "Desiree is a red-skinned potato variety bred in the Netherlands (released in 1962)."),
    5: ("c", "Sangay Shamong is the matsutake mushroom, Tricholoma matsutake, collected in Bhutan's pine forests (e.g. Genekha, Ura); Lentinus edodes is shiitake."),
    7: ("a", "Loquat is Eriobotrya japonica (family Rosaceae); Camellia japonica is a camellia and Lonicera japonica a honeysuckle."),
    8: ("c", "Colocasia (taro) stores food in a corm, a short, swollen, solid vertical underground stem."),
    9: ("d", "Inarching (approach grafting) is a man-made method; stolons, roots and buds are natural means of vegetative reproduction."),
    10: ("b", "Hybridisation involves selecting and selfing the parents, emasculation, bagging and crossing; layering is a propagation method."),
    11: ("c", "Photorespiration: in light, RuBisCO fixes oxygen instead of CO2, so the tissue takes up O2 and releases CO2."),
    12: ("c", "Entomophily is pollination by insects; ornithophily by birds, chiropterophily by bats and anemophily by wind."),
    13: ("b", "Phosphorus deficiency gives stunted plants with dark green (often purplish) leaves; nitrogen deficiency gives pale yellow leaves."),
    16: ("c", "Malathion is an organophosphate insecticide (it inhibits acetylcholinesterase)."),
    17: ("c", "Controlled atmosphere storage (low O2, raised CO2 at low temperature) slows respiration and ripening, keeping apples for 6-12 months."),
    18: ("a", "Cabbage is Brassica oleracea var. capitata; botrytis is cauliflower, gemmifera Brussels sprouts and italica broccoli."),
    19: ("a", "Hippophae rhamnoides is sea buckthorn, a hardy, nitrogen-fixing shrub with vitamin C-rich orange berries."),
    21: ("a", "Apples are graded for size (diameter or weight) as well as shape and colour, and for freedom from defects."),
    22: ("a", "Betel vine is Piper betle (family Piperaceae); Piper nigrum is black pepper and Areca catechu the areca palm."),
    23: ("a", "Parthenocarpy is the development of fruit without fertilisation, giving seedless fruit (e.g. banana, some grapes)."),
    24: ("a", "Micropropagation is the rapid multiplication of plants from small explants grown aseptically in tissue culture."),
    25: ("a", "Gibberellins can set fruit without fertilisation (parthenocarpy) and enlarge it, e.g. seedless grapes; abscisic acid and ethylene are linked with dormancy, abscission and ripening."),
    26: ("a", "Saprophytes (e.g. most mushrooms) feed on dead and decaying organic matter; parasites feed on living hosts."),
    29: ("a", "Apple is a false fruit (pome): the edible flesh develops mainly from the thalamus (receptacle/ floral tube); the core is the true fruit."),
    30: ("a", "Vernalisation is the induction or hastening of flowering by a period of cold; stratification breaks seed dormancy."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The International Potato Center (CIP), which holds the world's largest genebank of potato and sweet potato, is located in",
            ["Peru", "Netherlands", "India", "Philippines"], "a",
            "CIP is a CGIAR centre based in Lima, Peru - in the Andes, the centre of origin of potato."),
    new_mcq(2, T, "Which of the following vegetables belongs to the family Solanaceae?",
            ["Eggplant (brinjal)", "Cabbage", "Radish", "Cauliflower"], "a",
            "Eggplant belongs to the Solanaceae with tomato, potato and chilli; cabbage, radish and cauliflower are crucifers (Brassicaceae)."),
    new_mcq(3, T, "Olericulture is the branch of horticulture that deals with the production of",
            ["Vegetables", "Fruits", "Flowers and ornamental plants", "Trees for timber"], "a",
            "Olericulture is vegetable growing; pomology is fruit growing and floriculture is flower growing."),
    new_mcq(4, T, "Most of the water lost by plants in transpiration escapes through the",
            ["Stomata", "Lenticels", "Cuticle", "Hydathodes"], "a",
            "About 90% of transpiration is stomatal; small amounts are lost through the cuticle and lenticels, and hydathodes release liquid water (guttation)."),
    new_mcq(5, T, "Iron deficiency in plants first shows as yellowing between the veins (interveinal chlorosis) of the",
            ["Young leaves", "Oldest leaves", "Roots", "Fruits only"], "a",
            "Iron is immobile in the plant, so its deficiency appears first on the youngest leaves; mobile nutrients such as N and Mg show first on older leaves."),
    saq(1, T, "Mango is classified as a drupe (a fleshy fruit). What is the classification (type of fruit) of each of the following fruits: pineapple, tomato, gourd, apple and orange?",
        [("Pineapple: multiple (composite) fruit - sorosis", 1),
         ("Tomato: berry", 1),
         ("Gourd: pepo (a modified berry with a hard rind)", 1),
         ("Apple: pome (false fruit with a fleshy thalamus)", 1),
         ("Orange: hesperidium (a modified berry with a leathery rind and juice sacs)", 1)],
        "Pineapple - a multiple (composite) fruit called a sorosis: the whole inflorescence of many flowers fuses into one fleshy fruit.\n"
        "Tomato - a berry: the whole pericarp is fleshy and the seeds are embedded in the pulp.\n"
        "Gourd - a pepo: a berry formed from an inferior ovary, with a hard or firm rind and fleshy interior (as in cucumber, pumpkin and melon).\n"
        "Apple - a pome: a false (accessory) fruit; the edible flesh develops from the thalamus/ floral tube and the papery core is the true fruit.\n"
        "Orange - a hesperidium: a berry with a leathery, oil-glanded rind and segments filled with juice sacs (hairs of the endocarp)."),
    saq(2, T, "Horticulture is often mentioned as an important sector in Bhutan. Give five reasons to prioritise horticulture.",
        [("High value per unit of land: fruits, vegetables, spices and cash crops earn more than cereals - suits small, sloping farms", 1),
         ("Export earnings and import substitution: export crops (e.g. mandarin, cardamom, apple, potato, areca nut) bring foreign exchange; vegetables grown at home cut imports", 1),
         ("Nutrition and food security: fruits and vegetables supply vitamins, minerals and diversity in the diet", 1),
         ("Employment and rural income: labour-intensive production, processing and marketing create jobs, including for youth, and reduce rural-urban migration", 1),
         ("Any one more: wide range of agro-climatic zones allows many crops and off-season production; agro-processing/ value addition; organic and niche markets; perennial fruit trees protect slopes from erosion", 1)],
        "1. Higher income per unit of land - horticultural crops give much more value per acre than cereals, which matters on Bhutan's small, steep landholdings.\n"
        "2. Export earnings and import substitution - crops such as mandarin, large cardamom, apple, potato and areca nut are traditional exports that bring foreign exchange, and growing more vegetables and fruit at home reduces imports from India.\n"
        "3. Nutrition and food security - fruits and vegetables supply vitamins, minerals and fibre and diversify a rice-based diet.\n"
        "4. Employment and rural livelihoods - production, processing, packing and marketing are labour-intensive, create jobs (including for youth) and help reduce rural-urban migration.\n"
        "5. Natural advantages and other benefits - Bhutan's range of altitudes and climates allows many crops and off-season vegetables for Indian markets; there is scope for processing, organic and niche products; and perennial fruit trees protect sloping land from erosion."),
    saq(3, T, "List the most destructive disease of each of the following crops in Bhutan: citrus, apple, cardamom, chilli and ginger.",
        [("Citrus: citrus greening/ Huanglongbing (HLB), spread by the citrus psyllid (citrus decline; also accept Phytophthora gummosis/ foot rot)", 1),
         ("Apple: accept apple scab (Venturia inaequalis), Marssonina blotch/ premature leaf fall, powdery mildew or collar rot", 1),
         ("Cardamom (large cardamom): viral diseases chirke (mosaic/ streak) and foorkey (bunchy top)", 1),
         ("Chilli: Phytophthora blight/ wilt (also accept anthracnose/ fruit rot or bacterial wilt)", 1),
         ("Ginger: rhizome rot/ soft rot (Pythium) (also accept bacterial wilt, Ralstonia)", 1)],
        "Citrus - citrus greening (Huanglongbing, HLB), a bacterial disease spread by the Asian citrus psyllid; it is the main cause of citrus decline, together with Phytophthora gummosis/ foot rot.\n"
        "Apple - apple scab (Venturia inaequalis) is the classic destructive fungal disease; Marssonina blotch (premature leaf fall), powdery mildew and collar rot (Phytophthora) also cause heavy losses in humid areas.\n"
        "Large cardamom - the viral diseases chirke (mosaic/ streak) and foorkey (bunchy top), spread by aphids and infected planting material; infected plants must be rogued.\n"
        "Chilli - Phytophthora blight and wilt (with damping-off in nurseries); anthracnose fruit rot is also serious.\n"
        "Ginger - rhizome rot (soft rot) caused by Pythium, often with bacterial wilt (Ralstonia solanacearum); it rots the rhizomes in the field and in storage."),
]
C1 = """Case 1
You have completed a survey on estimating the cost of production of potato in Chhokhor, Chumey, Tang and Ura gewogs of Bumthang Dzongkhag. The data compiled from the 4 gewogs are as follows:
1. Potato yield (kg/acre): 8000
2. Price of potato (Nu./kg): 20
3. Material cost (Nu./acre): 15600
4. Labour cost (Nu./acre): 7200
5. Draught cost (Nu./acre): 400
Calculate the following using the above data. (Please show the details of the calculation.)"""
C2 = """Case 2
You, as the Dzongkhag Agriculture Officer in Paro, received an application from 10 farmers of Dogar gewog. The farmers, who own a 10-year-old apple orchard, want to buy chemical fertilisers for 25 acres of apple orchard.
Please calculate the quantity of chemical fertilisers (the recommended rate may be taken as 20:20:20 NPK kg/acre). (Please show the details of the calculation.)"""
HA = "1 hectare = 2.471 acres (accept 2.47 or 2.5 with consistent working)"
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Total direct cost (Nu./hectare).", 10,
     [("Direct cost per acre = material + labour + draught = 15,600 + 7,200 + 400 = Nu. 23,200/acre", 5),
      (f"Converted to hectare: {HA}; 23,200 x 2.471 = about Nu. 57,327/ha", 5)],
     "Total direct cost per acre = material cost + labour cost + draught cost = 15,600 + 7,200 + 400 = Nu. 23,200 per acre.\n"
     "1 hectare = 2.471 acres, so total direct cost = 23,200 x 2.471 = Nu. 57,327 per hectare (about Nu. 57,300/ha)."),
    ("2. Gross profit (Nu./hectare).", 10,
     [("Gross return (value of output) per acre = yield x price = 8,000 x 20 = Nu. 160,000/acre", 4),
      ("Per hectare: 160,000 x 2.471 = about Nu. 395,360/ha", 3),
      ("Definition stated: gross profit taken as the gross return/ value of production (if gross profit is defined as gross return minus direct costs, Nu. 338,033/ha with working is accepted)", 3)],
     "Gross profit is taken here as the gross return (gross income), the value of the crop before costs:\n"
     "Gross return per acre = yield x price = 8,000 kg x Nu. 20/kg = Nu. 160,000 per acre.\n"
     "Per hectare = 160,000 x 2.471 = Nu. 395,360 per hectare.\n"
     "(Some texts call gross return minus direct (variable) costs the 'gross margin' or gross profit; on that definition the answer is 395,360 - 57,327 = Nu. 338,033/ha.)"),
    ("3. Net profit (Nu./hectare).", 10,
     [("Net profit = gross return - total cost = 160,000 - 23,200 = Nu. 136,800/acre", 5),
      ("Per hectare: 136,800 x 2.471 = about Nu. 338,033/ha (or 395,360 - 57,327)", 3),
      ("Notes that only direct costs are given, so fixed costs (land rent, depreciation, interest) are taken as nil", 2)],
     "Net profit = gross return - total cost of production.\n"
     "Per acre: 160,000 - 23,200 = Nu. 136,800.\n"
     "Per hectare: 136,800 x 2.471 = Nu. 338,033 (the same as 395,360 - 57,327).\n"
     "Only direct costs are given in the survey, so fixed costs such as land rent, depreciation of tools and interest on capital are taken as nil; if they were known they would be subtracted as well."),
    ("4. Net return (Nu./hectare).", 10,
     [("Net return = gross return - total (direct) costs = about Nu. 338,033/ha (equal to net profit because no fixed costs are given)", 6),
      ("Return per Nu. invested shown: 338,033 / 57,327 = about Nu. 5.9 per Nu. 1 spent (benefit-cost ratio 395,360 / 57,327 = about 6.9)", 4)],
     "Net return per hectare = gross return - total cost = 395,360 - 57,327 = Nu. 338,033 per hectare. Because the survey gives only direct costs, the net return equals the net profit.\n"
     "Expressed per Nu. invested: 338,033 / 57,327 = Nu. 5.90 net return for every Nu. 1 spent (benefit-cost ratio = 395,360 / 57,327 = 6.9). Potato in Bumthang is therefore highly profitable at these yields and prices."),
    ("5. Cost of production (Nu./kg).", 10,
     [("Cost of production = total cost / yield = 23,200 / 8,000 = Nu. 2.90 per kg", 7),
      ("Same per hectare (57,327 / 19,768 kg = Nu. 2.90/kg); compared with the price of Nu. 20/kg, a margin of Nu. 17.10/kg", 3)],
     "Cost of production per kg = total cost / total yield = Nu. 23,200 / 8,000 kg = Nu. 2.90 per kg.\n"
     "Per hectare the result is the same: yield = 8,000 x 2.471 = 19,768 kg/ha and cost = Nu. 57,327/ha, so 57,327 / 19,768 = Nu. 2.90/kg.\n"
     "With a selling price of Nu. 20/kg, the farmer earns a margin of Nu. 17.10 per kg."),
], issues=["Case 1 does not define gross profit, net profit and net return; accept any standard definition with correct working. FLAGGED for an expert."])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Quantity of urea needed per acre (kg/acre).", 12,
     [("Urea contains 46% N", 4),
      ("Urea = 20 / 0.46 (or 20 x 100/46) = 43.5 kg/acre", 8)],
     "Urea contains 46% nitrogen. To supply 20 kg N per acre:\n"
     "Urea = 20 x 100 / 46 = 43.5 kg per acre."),
    ("2. Quantity of single super phosphate (kg/acre).", 12,
     [("SSP contains 16% P2O5", 4),
      ("SSP = 20 / 0.16 (or 20 x 100/16) = 125 kg/acre", 8)],
     "Single super phosphate contains 16% P2O5 (the 20 kg 'P' of the recommendation is taken as P2O5). To supply 20 kg P2O5 per acre:\n"
     "SSP = 20 x 100 / 16 = 125 kg per acre."),
    ("3. Quantity of muriate of potash (kg/acre).", 12,
     [("MOP contains 60% K2O", 4),
      ("MOP = 20 / 0.60 (or 20 x 100/60) = 33.3 kg/acre", 8)],
     "Muriate of potash contains 60% K2O. To supply 20 kg K2O per acre:\n"
     "MOP = 20 x 100 / 60 = 33.3 kg per acre."),
    ("4. Total quantity of fertilisers that will be purchased from the supplier based on the farmers' request (kg).", 14,
     [("Urea for 25 acres = 43.5 x 25 = about 1,087 kg", 3),
      ("SSP for 25 acres = 125 x 25 = 3,125 kg", 3),
      ("MOP for 25 acres = 33.3 x 25 = about 833 kg", 3),
      ("Total = 1,087 + 3,125 + 833 = about 5,045 kg (about 201.8 kg per acre x 25)", 3),
      ("Practical note: about 22 + 63 + 17 = 102 bags of 50 kg; apply with FYM, in split doses in the tree basin", 2)],
     "For 25 acres:\n"
     "Urea = 43.5 x 25 = 1,087 kg (about 22 bags of 50 kg)\n"
     "Single super phosphate = 125 x 25 = 3,125 kg (63 bags of 50 kg, rounded up)\n"
     "Muriate of potash = 33.3 x 25 = 833 kg (about 17 bags of 50 kg)\n"
     "Total fertiliser = 1,087 + 3,125 + 833 = 5,045 kg (check: 43.5 + 125 + 33.3 = 201.8 kg per acre x 25 acres = 5,045 kg), i.e. about 102 bags.\n"
     "Advice to the farmers: apply the fertilisers together with well-rotted FYM in the tree basin under the canopy spread, with the phosphate and potash in late winter/ early spring and the urea split into two doses, and base future rates on a soil test."),
])

PATTERN = STANDARD
