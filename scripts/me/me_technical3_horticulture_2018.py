"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2018 - real paper (PDF sent by the founder; exam date 7 October 2018).
Standard pattern, same as the 2025 Horticulture paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short
answers x 5, two case options x 50. No re-layout needed: Case I (15/15/10/10) and Case II (10/15/10/15) both total 50 as
printed.
Repeats: none found. Checked against all live Horticulture questions (2019-2025); similar topic only, kept: MCQ 17
(origin of the M series - live 2022 asks which crop M9 is a rootstock of), MCQ 27 (branches of horticulture, different
options from 2023), MCQ 9 (crop-disease pairs, different pairs from 2021), short answer 4 (propagation through specialised
structures - live 2020 is an MCQ), Case I (climate change - a different case from 2021), Case II Q4 (can Bhutan become 100%
organic - live 2021 Case I Q5 asks the same idea within a climate case, 10 marks; this one asks opportunities and
challenges in an organic-agriculture case).
Replaced by new MCQs (marked new): 5 (pollinizer percentage per acre - sources give 10-33 %, no single figure), 6
('Onion: Anthocyanin' is not clearly false - red onions contain anthocyanins), 7 (waxing - statements i-iv are true but no
option lists them), 8 (most common vegetative method - budding and grafting are both defensible), 15 (citrus plants per
acre under Bhutanese conditions - the Bhutan figure could not be confirmed; Indian guides give about 110 at 6 x 6 m) and
19 (photoperiod lists - every list contains misclassified crops, e.g. potato, apple, citrus, banana as long-day).
Checked on the web: MCQ 2 - His Majesty's words 'Where we live must be clean, safe, organised and beautiful ... This too is
nation building' were spoken at the first Royal Bhutan Flower Exhibition, Paro, April 2015 (The Bhutanese,
https://thebhutanese.bt/royal-bhutan-flower-exhibition-dedicated-to-his-majesty-the-fourth-kings-60th-birth-anniversary-celebrations/).
MCQ 15 search: ICAR Indian Farming and NHB citrus guides (https://www.nhb.gov.in/pdf/fruits/citrus/cit010.pdf) - no
Bhutan-specific figure found.
Small fixes: MCQ 1 grammar of options; MCQ 9 stem reworded and 'Ellettaria' -> 'Elettaria'; MCQ 21 'Balusta' -> 'Balausta';
MCQ 23 'Daincha (sunhemp)' -> 'Dhaincha (Sesbania)' (dhaincha is Sesbania; sunhemp is Crotalaria - both are green manures).
To check by an expert: MCQ 12 (the sweet smell of ripening fruit is from aroma volatiles that ethylene triggers; ethylene
is the intended answer), MCQ 9 (cabbage: Verticillium kept as a real, if minor, pairing), Case I and II figures (69 %
employment in agriculture and the 2020 organic target are as printed in the paper's quoted sources).
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1"
GROUP_TAG = "horti2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{
"n": 1,
"stem": "Horticulturists encourage commercial fruit growers to prune their fruit trees following the principles of either heading back or thinning-out. Which of the following is not a good reason to prune fruit trees?",
"opts": [
"Pruning provides good distribution of sunshine.",
"Pruning increases the longevity of the tree.",
"Pruning provides an aesthetic look.",
"Pruning makes trees more manageable in shape."
]
},
{
"n": 2,
"stem": "“Where we live must be clean, safe, organized and beautiful for National Integrity, National Pride and for our bright future. This too is Nation Building”. On what occasion was this statement delivered by His Majesty the King?",
"opts": [
"On World Environment Day.",
"During the observation of Global Earth Hour.",
"During the 1st Royal Bhutan Flower Exhibition.",
"During the 109th National Day Celebration."
]
},
{
"n": 3,
"stem": "Hosui and Kosui are two prominent varieties preferred by our farmers and also recommended for promotion by the Department of Agriculture, Ministry of Agriculture & Forests. The above varieties are also currently multiplied and distributed through the National Seed Centre (Paro). Which crop varieties are being described above?",
"opts": [
"Sub-tropical Apple",
"Pear",
"Peach",
"Persimmon"
]
},
{
"n": 4,
"stem": "Which of the following is not a growth media used in biotechnology for plant multiplication?",
"opts": [
"White’s medium",
"Murashige and Skoog (MS) medium",
"Perlite medium",
"Nitsch’s medium"
]
},
{
"n": 5,
"stem": "Pollinizer varieties play very important role in apple production. What percent of the total number of pollinizer plants required in an orchard of 1 acre area?",
"opts": [
"10%",
"20%",
"30%",
"40%"
]
},
{
"n": 6,
"stem": "Which of the following matched pairs are false?",
"opts": [
"Chilli: Capsicin",
"Tomato: lycopene",
"Garlic: Allicin",
"Onion: Anthocyanin"
]
},
{
"n": 7,
"stem": "Waxing in fruit is one of the most important postharvest management practices. Which of the following statements are true? (i) Waxing improves appearance of fruits (ii) Waxing reduces moisture losses in fruits (iii)Waxed produces get good market price (iv) Waxing reduces pests and disease incidences (v) Waxing improves color development in fruits",
"opts": [
"i & v",
"ii & iii",
"i, ii & iv",
"All of the above"
]
},
{
"n": 8,
"stem": "Which of the following is most commonly practiced vegetative propagation method in fruit plants?",
"opts": [
"Top-working",
"Cuttings",
"Budding",
"Grafting"
]
},
{
"n": 9,
"stem": "Which of the following horticultural crops does NOT match the prominent disease (pathogen) given next to it?",
"opts": [
"Apple: Venturia inaequalis",
"Potato: Alternaria solani",
"Cardamom: Elettaria cardamomum",
"Cabbage: Verticillium spp"
]
},
{
"n": 10,
"stem": "The Ministry of Agriculture and Forests has initiated annual festival in Ura (Bumthang) to celebrate the season of this particular horticultural crop, and also to honor this gift from nature which has not only enhanced income generation but also has improved the livelihood of the communities. What festival is being referred to?",
"opts": [
"Cordyceps Festival",
"Wild Mushroom Festival",
"Matsutake Festival",
"Meconopsis Festival"
]
},
{
"n": 11,
"stem": "Hydroponics is an art of growing plants in water and this art is increasingly gaining importance all over the world. It is an art of growing plants…",
"opts": [
"without soil and nutrient.",
"without nutrient and chemicals.",
"without soil alone.",
"without nutrient alone."
]
},
{
"n": 12,
"stem": "People often talk about fruits releasing sweet smell during ripening, especially fruits like apples and bananas. This is due to the release of",
"opts": [
"Gibberellic Acid",
"Acetylene",
"Ethylene",
"Abscisic Acid"
]
},
{
"n": 13,
"stem": "Fruits and vegetables are rich source of vitamins and the deficiency of certain vitamin causes scurvy, pain in joints, swelling of limbs, unhealthy gums, tooth decay, delay in wound healing and rheumatism. Which vitamin is described above?",
"opts": [
"Vitamin A",
"Vitamin B",
"Vitamin C",
"Vitamin D"
]
},
{
"n": 14,
"stem": "How many acres of land is equal to one hectare?",
"opts": [
"1.5 Acres",
"2.5 Acres",
"3.5 Acres",
"4.5 Acres"
]
},
{
"n": 15,
"stem": "What is the recommended seedling rate for planting citrus fruit plants in one acre of land under Bhutanese condition?",
"opts": [
"410 plants",
"310 plants",
"110 plants",
"210 plants"
]
},
{
"n": 16,
"stem": "Which of the following statements is not true?",
"opts": [
"Deficiency of calcium causes Rickets.",
"Vitamin B2 deficiency causes Beri-beri.",
"Protein deficiency causes Kwashiorkor.",
"Phosphorus is essential for cell multiplication of bones and soft tissues."
]
},
{
"n": 17,
"stem": "Different ‘M’ series of rootstocks are popular for propagation of apples in Bhutan. M9 is considered as the most dwarfing root-stocks in apple used for high density apple cultivation. The origin of the ‘M’ Series of apple root-stock is",
"opts": [
"The East Malling Research Station in Japan",
"The East Malling Research Station in Himachal Pradesh",
"The East Malling Research Station in China",
"The East Malling Research Station in England"
]
},
{
"n": 18,
"stem": "The ____________ in seeds is the state of suspended growth of the embryo or a resting condition of the seeds.",
"opts": [
"Dormancy",
"Quiescence",
"Hibernation",
"Aestivation"
]
},
{
"n": 19,
"stem": "The following crops are classified based on the photo-period/day length requirements. Which of these crops are rightly classified depending on the duration of light required for flowering?",
"opts": [
"Long day plants: Onion, Radish, potato, apple, citrus, banana, beetroot",
"Short day plants: Strawberry, Pineapple, Aster, Chrysanthemum, Cherry",
"Day neutral plants: Tomato, cucumber, Chilli, Beans, Carrot",
"None of the above"
]
},
{
"n": 20,
"stem": "There are different plant hormones which either promote or retard plant growth. Which of the following plant hormones retards growth and is often used in inducing dormancy in plants?",
"opts": [
"Auxins",
"Gibberellins",
"Cytokinins",
"Abscisic Acid"
]
},
{
"n": 21,
"stem": "Fruits are classified into different morphological groups. Which of the following classification is wrong?",
"opts": [
"Watermelon: Hesperidium",
"Apple and pear: Pome fruit",
"Pomegranate: Balausta",
"Mango: Drupe fruit"
]
},
{
"n": 22,
"stem": "____________ is a Japanese art form using cultivation techniques to produce small trees in containers that mimic the shape and scale of matured trees.",
"opts": [
"Topiary art",
"Bonsai art",
"Dwarfing art",
"Miniature art"
]
},
{
"n": 23,
"stem": "Select the crop which is used for green manuring.",
"opts": [
"Stevia",
"Perilla",
"Sugarcane",
"Dhaincha (Sesbania)"
]
},
{
"n": 24,
"stem": "Which of the following is a variety of potato?",
"opts": [
"Dasheri",
"Fuyu",
"Desiree",
"IR64"
]
},
{
"n": 25,
"stem": "‘Short internodes may cause rosetting appearance in trees and the younger leaves are usually affected first, showing signs of yellowing between the veins’. Which nutrient deficiency is best described above?",
"opts": [
"Nitrogen",
"Calcium",
"Zinc",
"Potassium"
]
},
{
"n": 26,
"stem": "Which one of the following is a major disease in Horticultural crops in Bhutan causing huge economic losses to the farmers?",
"opts": [
"Huanglongbing (HLB)",
"Stripe rust",
"Loranthus",
"Blast"
]
},
{
"n": 27,
"stem": "All of the following are branches of horticulture EXCEPT:",
"opts": [
"Olericulture",
"Pomology",
"Floriculture",
"Apiculture"
]
},
{
"n": 28,
"stem": "Chlorosis is defined as",
"opts": [
"Chronic primary pigment in leaves.",
"Loss of anthocyanin in leaves.",
"Chronic Nitrogen in leaves.",
"Loss of normal green coloration of leaves."
]
},
{
"n": 29,
"stem": "Which of the following statement is not true?",
"opts": [
"Ginger is propagated through rhizomes",
"Pineapple is propagated through suckers",
"Mango is propagated through cuttings",
"Chilli is propagated through seeds"
]
},
{
"n": 30,
"stem": "The vase life of flowers can be increased using one of the important technologies called:",
"opts": [
"Cryopreservation",
"Freezing",
"Pulsing",
"Salinizing"
]
}
]"""

KEY = {
    1: ("c", "Commercial fruit trees are pruned for light distribution, productivity, longevity and manageable shape - not for looks."),
    2: ("c", "His Majesty spoke these words at the first Royal Bhutan Flower Exhibition (Paro, 2015)."),
    3: ("b", "Hosui and Kosui are Japanese (Asian) pear varieties."),
    4: ("c", "White's, MS and Nitsch's are tissue-culture media; perlite is a soil-less potting substrate."),
    9: ("c", "Elettaria cardamomum is the cardamom plant itself, not a disease."),
    10: ("c", "The Matsutake Festival is held each year in Ura, Bumthang."),
    11: ("c", "Hydroponics grows plants without soil, but nutrients are supplied in the water."),
    12: ("c", "Ethylene is the ripening hormone that triggers the softening and aroma of climacteric fruits such as apple and banana."),
    13: ("c", "Scurvy and bleeding gums are signs of vitamin C deficiency."),
    14: ("b", "One hectare = 2.47 acres, about 2.5 acres."),
    16: ("b", "Beri-beri is caused by vitamin B1 (thiamine) deficiency, not B2."),
    17: ("d", "The Malling (M) rootstocks were developed at East Malling Research Station, Kent, England."),
    18: ("a", "Dormancy is the resting state of a viable seed in which the embryo does not grow."),
    20: ("d", "Abscisic acid inhibits growth and induces dormancy."),
    21: ("a", "Watermelon is a pepo; hesperidium is the citrus fruit type."),
    22: ("b", "Bonsai is the Japanese art of growing miniature trees in containers."),
    23: ("d", "Dhaincha (Sesbania) is a common green-manure legume."),
    24: ("c", "Desiree is a potato variety (Dasheri - mango, Fuyu - persimmon, IR64 - rice)."),
    25: ("c", "Zinc deficiency gives short internodes (rosette, little leaf) and interveinal chlorosis of young leaves."),
    26: ("a", "Huanglongbing (citrus greening) causes major losses in Bhutan's mandarin orchards."),
    27: ("d", "Apiculture is bee-keeping; olericulture, pomology and floriculture are branches of horticulture."),
    28: ("d", "Chlorosis is the loss of normal green colour (chlorophyll) of leaves."),
    29: ("c", "Mango is propagated mainly by grafting (e.g. veneer, stone/epicotyl grafting), not by cuttings."),
    30: ("c", "Pulsing - a short treatment with sugar and germicide solution - extends the vase life of cut flowers."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Commercial apple varieties such as Red Delicious need pollinizer varieties in the orchard mainly because they are",
            ["self-incompatible (self-unfruitful)", "parthenocarpic", "apomictic", "cleistogamous"], "a",
            "Most apple varieties cannot set fruit with their own pollen, so compatible pollinizer varieties flowering at the same time are interplanted."),
    new_mcq(2, T, "The pungency (heat) of chilli fruits is due to",
            ["Capsaicin", "Lycopene", "Allicin", "Anthocyanin"], "a",
            "Capsaicin (a capsaicinoid) makes chilli hot; lycopene is the red pigment of tomato, allicin the flavour compound of garlic."),
    new_mcq(3, T, "The main purpose of waxing fruits such as apples and citrus after harvest is to",
            ["reduce moisture loss and improve shine", "hasten ripening", "increase sugar content", "develop the skin colour"], "a",
            "A wax coating reduces water loss and shrivelling and gives a glossy appearance; it does not ripen, sweeten or colour the fruit."),
    new_mcq(4, T, "In T-budding (shield budding), the scion consists of",
            ["a single bud with a piece of bark", "a shoot with several buds", "a piece of root", "a whole seedling"], "a",
            "In budding a single bud (with a shield of bark) is inserted under the bark of the rootstock."),
    new_mcq(5, T, "How many plants are needed for one acre (about 4,047 m²) planted in a square system at 6 m x 6 m?",
            ["About 112", "About 225", "About 160", "About 450"], "a",
            "Each plant occupies 6 x 6 = 36 m²; 4,047 / 36 = about 112 plants per acre."),
    new_mcq(6, T, "Tuber formation in potato is favoured by",
            ["short days and cool nights", "long days and warm nights", "continuous light", "high night temperature"], "a",
            "Potato tuberisation is promoted by short photoperiods and cool night temperatures; long days and warm nights favour haulm growth."),
    saq(1, T, "What is training in horticulture? Enlist different methods of training fruit trees. Explain the advantages of training fruit trees. (5 marks)",
        [("Definition: shaping the young plant/ framework by guiding and tying, and removing parts, to give a strong, balanced structure", 1),
         ("Methods: central leader, open centre (vase), modified central leader, spindle/ slender spindle, trellis/ espalier, bower/ pergola (kiwi, grape), cordon, kniffin", 2),
         ("Advantages: strong framework that bears crop load, good light and air penetration, early and regular bearing, better fruit quality, easier spraying/ pruning/ harvesting, high-density planting, less wind damage", 2)],
        """Training is the practice of guiding the growth of a young plant into a desired shape and form by selecting, positioning, tying, bending or removing shoots, so that it develops a strong and well-balanced framework of scaffold branches. (Pruning removes plant parts; training shapes the framework.)
Methods of training fruit trees: 1. Central leader - one main trunk with tiers of branches (tall, strong; used for high-density apple, e.g. spindle). 2. Open centre (vase) - the leader is removed and 3-4 scaffold branches form a bowl (peach, plum, mandarin). 3. Modified central leader - a compromise of the two (apple, pear). 4. Spindle/ slender spindle and tall spindle for dwarf apples. 5. Trellis or espalier, bower/ pergola (T-bar) for kiwi and grape, cordon and kniffin systems.
Advantages: a strong framework able to carry heavy crops without breaking; good sunlight and air penetration, so better fruit colour, size and quality and less disease; early and regular bearing; balanced growth and fruiting; easier spraying, pruning, thinning and harvesting; allows high-density planting and mechanisation; less damage from wind and snow."""),
    saq(2, T, "Dormancy in horticultural crops can be broken through different means. Define what dormancy is and explain in brief the different methods of breaking dormancy in horticultural crops. (5 marks)",
        [("Definition: a state in which viable seeds, buds or storage organs do not grow even under favourable conditions (internal causes)", 1),
         ("Methods for seeds: scarification (mechanical, acid, hot water), stratification (cold moist/ warm), soaking/ leaching of inhibitors, growth regulators (GA3, KNO3, thiourea, ethylene), light", 2.5),
         ("Methods for buds/ tubers/ bulbs: chilling, hydrogen cyanamide (Dormex) in apple/ grape/ kiwi, GA3/ thiourea/ ethylene chlorohydrin in potato, defoliation, mineral oil", 1.5)],
        """Dormancy is a state of suspended growth in which a living seed, bud, tuber or bulb does not germinate or sprout even when external conditions (moisture, temperature, oxygen) are favourable, because of internal causes such as a hard seed coat, an immature embryo or growth inhibitors (abscisic acid). It is broken in the following ways:
1. Scarification - breaking or softening a hard seed coat by rubbing with sandpaper, nicking, hot water or soaking in concentrated sulphuric acid (e.g. legumes, rose, beans).
2. Stratification - keeping seeds in moist sand or peat at low temperature (about 0-10 °C) for weeks (cold stratification, e.g. apple, pear, peach, walnut seeds); warm stratification for some species.
3. Soaking and leaching - soaking seeds in running water to wash out inhibitors.
4. Chemicals and growth regulators - gibberellic acid (GA3), potassium nitrate, thiourea, ethylene/ ethrel; in potato tubers GA3, thiourea or carbon disulphide/ ethylene chlorohydrin.
5. Bud dormancy of temperate fruit trees - meeting the chilling requirement; where winters are mild, hydrogen cyanamide (Dormex) or mineral oil sprays (apple, grape, kiwi), and defoliation.
6. Light/ temperature treatment - exposure to red light or alternating temperatures for light-sensitive seeds (e.g. lettuce)."""),
    saq(3, T, "Describe the deficiency symptoms of plant nutrients, focusing on nitrogen, phosphorus, potassium and copper. (5 marks)",
        [("Nitrogen: uniform yellowing (chlorosis) of older/ lower leaves first, stunted spindly growth, small leaves, early maturity, low yield", 1.25),
         ("Phosphorus: dark green or purple/ reddish leaves (older first), stunted growth, poor root development, delayed flowering and maturity", 1.25),
         ("Potassium: scorching/ necrosis of margins and tips of older leaves, weak stems/ lodging, poor fruit quality and size, low disease resistance", 1.25),
         ("Copper: young leaves wilt, twist, pale/ bleached tips, dieback of shoots, exanthema (gum pockets, multiple buds) in citrus; immobile so young tissue first", 1.25)],
        """1. Nitrogen (mobile): general pale green to yellow colour (chlorosis) starting on the older, lower leaves and moving upward; stunted, thin, spindly growth; small leaves; early leaf fall and premature flowering or maturity; poor yield and small fruits.
2. Phosphorus (mobile): older leaves dark green, often with purple or reddish tints (anthocyanin) especially on the underside and veins; stunted growth and poor root development; delayed flowering and maturity, poor fruit set and seed formation.
3. Potassium (mobile): yellowing then browning and scorching (necrosis) along the margins and tips of older leaves; weak stems and lodging; small, poorly coloured fruits with low sugar and poor keeping quality; plants more susceptible to disease, frost and drought.
4. Copper (immobile, so young tissue first): young leaves wilt, curl or twist, with pale or bleached tips; dieback of shoot tips and rosetting; in citrus, 'exanthema' - gum pockets on twigs, multiple buds and fruit with brown gummy spots and splitting; in vegetables such as onion, thin pale bulb scales; poor flowering."""),
    saq(4, T, "Describe in brief at least five different types of propagation through specialised vegetative structures, with an example of each. (5 marks)",
        [("Any five, 1 each, with a correct example: bulb (onion, garlic, tulip), corm (gladiolus, colocasia, saffron), tuber (potato), tuberous root (sweet potato, dahlia), rhizome (ginger, turmeric, cardamom), runner/ stolon (strawberry), sucker (pineapple, banana, chrysanthemum), offset (date palm, pineapple slips), crown (pineapple, asparagus), bulbil (garlic, yam)", 5)],
        """1. Bulb - a short underground stem with fleshy scale leaves storing food; new bulbs or bulblets form from axillary buds: onion, garlic, tulip, lily.
2. Corm - a swollen, solid underground stem base covered by dry scale leaves; it produces new corms and small cormels: gladiolus, colocasia (taro), saffron.
3. Tuber - an enlarged tip of an underground stem (stolon) with 'eyes' (buds); cut pieces with eyes are planted: potato.
4. Tuberous root - a swollen root that produces shoots: sweet potato, dahlia, cassava.
5. Rhizome - a horizontal underground stem with nodes and buds; pieces (setts) are planted: ginger, turmeric, large cardamom, canna.
6. Runner/ stolon - a slender stem growing along the ground that roots at nodes to form daughter plants: strawberry.
7. Sucker - a shoot arising from an underground bud of the stem or root: banana, pineapple, chrysanthemum, raspberry.
8. Offset - a short, thick lateral shoot from the base of the plant: date palm, pineapple slips.
9. Crown - the leafy top of the fruit or the root crown: pineapple, asparagus.
(Any five with examples.)"""),
]
C1 = """Case I: Horticulture and climate change in Bhutan
'The Kingdom of Bhutan is nestled in the Himalayas, sharing borders with India to the south and China to the north. The country is a net carbon sink and has committed to ensuring that 60% of its total land area will remain as forest. Despite efforts to encourage sustainable economic growth at the national level, the impacts of climate change, driven partly by global greenhouse gas emissions, will continue to affect Bhutan. The agriculture sector, which employs about 69% of the total population, is the most vulnerable to climate change' (CGIAR)."""
C2 = """Case II: Organic agriculture in Bhutan
'The Government of Bhutan, a poor rugged mountainous kingdom in the Himalayas, aims to convert the whole agricultural area to Organic Agriculture (OA) by 2020 in an effort to provoke a substantial increase of productivity and farmers' income while preserving the environment. Currently less than 10% of the agricultural area of Bhutan is in OA production. According to our estimates, farmer incomes after conversion will increase only if organic crops out-yield conventional crops or if farmers can realise higher market prices. Organic yields may partly increase beyond current productivity but may not become as high as in systems using agrochemicals. Integrating more strategies of OA into Bhutanese agriculture is expected to have positive ecological effects' (Neuhoff et al.)."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Write in detail the challenges faced in promoting horticulture production in the face of a changing world climate.", 15,
       [("Rising temperature: shift of suitable zones upward, inadequate chilling for apple/ temperate fruits, heat stress, poor fruit set and quality", 3),
        ("Erratic rainfall: drought, delayed monsoon, water shortage for irrigation in dry season; heavy rain, floods, landslides, soil erosion on steep slopes", 3),
        ("Extreme events: hailstorms, windstorms, frost, flash floods damaging orchards, crops and infrastructure (roads, markets)", 2),
        ("Pests and diseases: new and more severe outbreaks (HLB, fall armyworm, fruit fly, late blight), weeds; changes in pollinators", 3),
        ("Socio-economic: smallholder, subsistence farms on steep land, labour shortage/ rural-urban migration, wildlife damage, limited irrigation, technology, finance, insurance, market access, weak climate information/ research", 4)],
       """Climate change makes horticulture in Bhutan's mountains harder in several ways:
1. Rising temperatures - suitable growing zones move to higher altitudes; temperate fruits such as apple may not receive enough winter chilling, giving poor and irregular flowering and fruit set; heat stress lowers fruit size, colour and quality; early bud break exposes flowers to late frost.
2. Erratic rainfall - delayed or weak monsoon and dry winters cause water shortages, since most horticulture is rain-fed and irrigation canals dry up; on the other hand intense rainfall brings floods, landslides and soil erosion on steep slopes, washing away orchards, terraces and nutrients.
3. Extreme weather - hailstorms, windstorms, untimely frost and flash floods damage crops and orchards and also roads and markets, disrupting supply chains.
4. Pests and diseases - warmer and wetter conditions favour pests and diseases and let them spread to new altitudes (citrus greening/ HLB and its psyllid, fruit flies, fall armyworm, late blight, powdery mildew); new invasive pests appear; pollinator activity changes.
5. Socio-economic and institutional challenges - most farms are small, subsistence, on steep and fragmented land; labour shortage from rural-urban migration; human-wildlife conflict; limited irrigation, protected cultivation and mechanisation; limited access to credit and crop insurance; poor access to markets and cold storage; weak weather forecasting and climate information for farmers; limited research on climate-resilient varieties; high costs of adaptation for poor farmers."""),
    it("2. What could be the possible climate change adaptation and mitigation measures in horticulture production?", 15,
       [("Adaptation - crops and varieties: climate-resilient, heat/ drought tolerant, low-chill varieties, diversification, shifting crops/ altitude, changing sowing/ planting times", 4),
        ("Adaptation - water and soil: drip/ sprinkler, rainwater harvesting, mulching, terracing, soil conservation, agroforestry", 4),
        ("Adaptation - protection and support: protected cultivation (polyhouse, net house, hail nets), IPM and pest surveillance, early warning/ climate information, crop insurance, research and extension", 3),
        ("Mitigation: organic matter/ composting, reduced chemical fertiliser, efficient use of energy/ solar pumps, tree crops and agroforestry as carbon sinks, reduced burning, reduced postharvest losses, renewable energy, local markets", 4)],
       """Adaptation (living with the change):
1. Crops and varieties - climate-resilient, heat- and drought-tolerant and low-chill varieties and rootstocks; crop diversification and mixed cropping to spread risk; shifting crops to suitable altitudes (e.g. apple to higher elevations, mandarin, avocado or other subtropical crops at mid-hills); adjusting sowing and planting dates.
2. Water management - drip and sprinkler irrigation, rainwater harvesting ponds and tanks, spring-shed protection, mulching and moisture conservation.
3. Soil and land - terracing, contour hedgerows, cover crops and agroforestry to reduce erosion and landslides; adding organic matter to improve water holding.
4. Protection - polyhouses, net houses, hail nets and windbreaks; IPM, pest and disease surveillance and quarantine.
5. Support services - weather forecasts and early warning for farmers, crop insurance, credit, research on resilient technologies, training and extension.
Mitigation (reducing emissions or storing carbon):
1. Perennial fruit trees, agroforestry and orchards store carbon in biomass and soil.
2. Composting, farmyard manure, green manure and reduced use of synthetic nitrogen fertiliser (lower nitrous oxide and manufacturing emissions); organic farming.
3. No burning of crop residues; conservation tillage.
4. Energy-efficient practices - solar pumps and dryers, efficient irrigation, renewable energy for cold stores.
5. Reducing postharvest losses and food waste, and local production and marketing to cut transport emissions."""),
    it("3. How could climate change affect food security in the country?", 10,
       [("Availability: lower and unstable yields, crop failure, loss of land to floods/ landslides, pest outbreaks; more dependence on imports", 3),
        ("Access: lower farm income, higher food prices, poor households hit hardest; road blocks cut supply", 3),
        ("Utilisation and nutrition: less diverse diet, lower fruit and vegetable quality, food safety problems, water-borne disease", 2),
        ("Stability: year-to-year fluctuations, extreme events, import dependence (border closures, price shocks)", 2)],
       """Climate change affects all four pillars of food security:
1. Availability - erratic rainfall, drought, heat, hail, floods and landslides reduce and destabilise yields of rice, maize, potato, vegetables and fruits; land and irrigation channels are damaged; new pest and disease outbreaks cause crop losses; the country must import more food (Bhutan already imports much of its rice and vegetables).
2. Access - crop losses reduce farm income, while food prices rise when local supply falls and imports cost more; poor, rural and subsistence households are hit hardest; landslides and floods block roads and cut supply to markets.
3. Utilisation (nutrition) - reduced production of fruits and vegetables lowers diet diversity and micronutrient intake; heat and humidity increase spoilage, mycotoxins and food safety risks; water shortages and water-borne diseases affect health and nutrient absorption.
4. Stability - more frequent extreme events make food supply unstable from year to year; dependence on imports exposes the country to price shocks and border closures (as seen during disruptions).
Together these threaten the national goal of food self-sufficiency and nutrition security."""),
    it("4. What could be your policy recommendations to uplift horticulture production in the face of climate change?", 10,
       [("Research and seeds: climate-resilient varieties, quality planting material, nurseries, germplasm conservation", 2),
        ("Irrigation and infrastructure: irrigation, water harvesting, protected cultivation subsidies, farm roads, cold storage, postharvest/ processing", 2),
        ("Risk management: crop insurance, early warning/ agro-met advisories, disaster relief, pest surveillance", 2),
        ("Farmers and markets: extension and training, cooperatives/ group farming, credit, mechanisation, buy-back/ market access, youth in agriculture, land use", 2),
        ("Mainstreaming: climate in plans (NAP/ NDC), climate finance, organic/ sustainable practices, coordination among agencies", 2)],
       """1. Research and planting material - invest in research on climate-resilient, low-chill, heat- and drought-tolerant varieties and rootstocks; strengthen nurseries and certified, disease-free planting material; conserve local germplasm.
2. Water and infrastructure - expand irrigation (drip, sprinkler) and rainwater harvesting; subsidise polyhouses, net houses and hail nets; build farm roads, cold stores, pack houses and processing units to reduce losses.
3. Risk management - introduce crop and orchard insurance; give farmers weather forecasts and agro-advisories by SMS/ radio; strengthen pest and disease surveillance, quarantine and IPM; provide disaster relief and rehabilitation.
4. Farmers and markets - strong extension and training on climate-smart practices; support cooperatives and group farming; easy credit and inputs; farm mechanisation suited to slopes; assured markets (buy-back, contract farming, export promotion); attract youth into commercial horticulture.
5. Mainstream climate change - include horticulture adaptation in national adaptation plans and five-year plans; access climate finance (e.g. GCF, Adaptation Fund); promote organic and sustainable land management; coordinate agriculture, environment, water and disaster agencies; monitor and evaluate results."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Write in detail the differences between organic agriculture and conventional agriculture systems.", 10,
       [("Inputs: organic - no synthetic fertilisers, pesticides, GMOs, growth hormones; conventional - uses agrochemicals and GMOs", 2),
        ("Soil fertility: organic - compost, FYM, green manure, crop rotation, legumes; conventional - mainly chemical fertilisers", 2),
        ("Pest and weed management: organic - cultural, biological, botanicals, resistant varieties; conventional - synthetic pesticides/ herbicides", 2),
        ("Yield, cost and price: organic - often lower yields, higher labour, premium price, certification; conventional - higher yields, external input costs", 2),
        ("Environment and approach: organic - holistic, biodiversity, soil health, less pollution, animal welfare; conventional - monoculture, risk of pollution, residues, soil degradation", 2)],
       """1. Inputs - organic agriculture prohibits synthetic fertilisers, synthetic pesticides, herbicides, growth regulators and genetically modified organisms; conventional agriculture relies on these agrochemicals and allows GMOs.
2. Soil fertility - organic farming feeds the soil through compost, farmyard manure, green manures, crop residues, legumes and crop rotation; conventional farming feeds the crop mainly with soluble chemical fertilisers.
3. Pest, disease and weed control - organic uses prevention: crop rotation, resistant varieties, biological control, botanical pesticides, traps, mechanical weeding and mulching; conventional uses synthetic pesticides and herbicides.
4. Yield, cost and market - organic yields are often lower, especially during conversion, and more labour is needed, but produce earns premium prices and needs certification; conventional gives higher yields per area but depends on purchased inputs.
5. Environment and philosophy - organic follows the principles of health, ecology, fairness and care, aims at a closed, holistic system, high biodiversity, soil health, no residues and less pollution; conventional often uses monocultures and may cause pesticide residues, water pollution, soil degradation and biodiversity loss.
6. Livestock - organic requires organic feed, outdoor access and restricts antibiotics and hormones; conventional allows them."""),
    it("2. Write down in detail the social, environmental and economic impact of organic agriculture in Bhutan.", 15,
       [("Social: health of farmers and consumers (no pesticide exposure/ residues), safe food, revival of traditional knowledge and local varieties, GNH, community cooperation, labour demand", 5),
        ("Environmental: soil health and organic matter, biodiversity and pollinators, clean water, less pollution, climate benefits, conservation of fragile mountain ecosystem and forests", 5),
        ("Economic: premium prices/ niche exports and 'Brand Bhutan', lower input costs and less import of agrochemicals, tourism links; but lower yields during conversion, certification costs, labour, risk to income and food self-sufficiency", 5)],
       """Social impacts: safer food and better health for consumers and farmers, who are no longer exposed to pesticides; revival of traditional farming knowledge and local crop varieties; it fits the Gross National Happiness philosophy and Buddhist values of not harming life; encourages community and group work (compost making, certification groups); but may need more labour, which is scarce as young people leave farms, and lower yields can threaten household food supply.
Environmental impacts: improved soil health, organic matter and water holding; protection of biodiversity, beneficial insects and pollinators; no pesticide or fertiliser pollution of rivers and springs; lower greenhouse gas emissions from fertiliser and more carbon stored in soil; protection of the fragile mountain ecosystem and Bhutan's image as a carbon-neutral, green country. Risks: more pressure on forests for leaf litter and manure, and pest outbreaks if control is weak.
Economic impacts: opportunity for premium prices and niche export markets (e.g. organic lemongrass oil, cardamom, ginger, mandarin, red rice) under 'Brand Bhutan'; lower spending on imported agrochemicals; links with high-value tourism (farm stays, organic produce for hotels). But yields may fall, especially during conversion, so incomes rise only if prices are higher or yields improve (as the case says); certification, inspection and labour costs are high; small, scattered farms make marketing hard; and the country's import bill for food may rise if production drops."""),
    it("3. Why do you think organic agriculture is important?", 10,
       [("Health: safe, residue-free, nutritious food for consumers and farmers", 2),
        ("Environment: soil fertility, biodiversity, clean water, climate change mitigation/ resilience", 3),
        ("Economy: premium markets, less dependence on costly external inputs, income, sustainable livelihoods", 3),
        ("Bhutan fit: GNH, constitution/ conservation, mostly traditional low-input farming already, brand value", 2)],
       """Organic agriculture is important because:
1. Health - it gives safe food free from pesticide residues and protects farmers from pesticide poisoning; organic food is valued by consumers.
2. Soil and environment - it builds soil fertility and organic matter, prevents erosion and degradation, protects biodiversity, pollinators and natural enemies, and keeps water free from chemical pollution.
3. Climate - it lowers emissions from synthetic fertilisers, stores carbon in soils, and diversified organic systems are more resilient to drought and erratic weather.
4. Economy - farmers depend less on expensive imported inputs; organic produce fetches premium prices in niche markets; it supports sustainable rural livelihoods.
5. Fit with Bhutan - it matches Gross National Happiness, the constitutional duty to conserve the environment and Buddhist values; much of Bhutan's farming is already traditional and low-input, so conversion is easier; it strengthens 'Brand Bhutan' for exports and tourism.
6. Long-term sustainability - it keeps land productive for future generations."""),
    it("4. Do you think Bhutan can become 100% organic? What opportunities and challenges do you foresee?", 15,
       [("A reasoned position (e.g. possible gradually/ for selected crops and areas, not all at once; food security must come first)", 3),
        ("Opportunities: low current chemical use/ traditional farming, GNH policy and political will, Brand Bhutan and niche export markets, tourism, clean environment, local organic certification/ standards, donor support", 6),
        ("Challenges: lower yields and food self-sufficiency, pests and diseases (HLB, potato late blight, fall armyworm), shortage of organic inputs (manure, compost, biopesticides), labour shortage, certification and market costs, small fragmented farms, wildlife damage, lack of research/ extension, import of non-organic food", 6)],
       """Position: Bhutan can move a long way towards organic farming, and some crops and areas can become fully organic, but becoming 100% organic in a short time is difficult without harming yields, farm incomes and food self-sufficiency. A gradual, crop-by-crop and area-by-area approach ('organic by default' in suitable areas) is more realistic, keeping food security first. (The 2020 target in the case was not met.)
Opportunities: 1. Much of Bhutan's farming is already traditional and low-input, with low agrochemical use, so conversion is easier. 2. Strong policy support - GNH, the national organic programme, a constitutional commitment to the environment. 3. 'Brand Bhutan' - a clean, green image to sell organic niche products (red rice, mandarin, cardamom, ginger, lemongrass oil, buckwheat, mushrooms) at premium prices in regional and international markets. 4. Links with high-value tourism and local institutional markets (schools, hotels). 5. Rich biodiversity and forests providing organic matter; possible donor and climate finance support; local organic standards and group certification.
Challenges: 1. Lower yields during conversion threaten food self-sufficiency in a country that already imports much of its food. 2. Serious pests and diseases (citrus HLB, potato late blight, fall armyworm, fruit flies) are hard to control without chemicals. 3. Shortage of organic inputs - manure, compost, biofertilisers and biopesticides - and limited production capacity. 4. Labour shortage due to rural-urban migration; organic farming is labour-intensive. 5. Small, scattered, steep farms; high cost of certification, testing and marketing; weak market links and price premiums not always realised. 6. Human-wildlife conflict and climate change. 7. Limited research, extension staff and farmer knowledge. 8. Imported conventional food and inputs crossing the open border make enforcement hard.
So Bhutan should pursue organic farming step by step with research, organic input production, training, certification and market development, while protecting food security."""),
])
PATTERN = STANDARD
