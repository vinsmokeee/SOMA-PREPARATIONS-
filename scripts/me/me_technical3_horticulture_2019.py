"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2019 - real paper (PDF sent by the founder; exam date 13 October 2019).
Standard pattern, same as the 2025 Horticulture paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short
answers x 5, two case options x 50. No re-layout needed: Case I (10/10/10/20) and Case II (20/5/19/6) both total 50 as
printed; Case I Q4's ten printed parts a)-j) are written as (i)-(x) inside the case question.
Repeats (already in the bank; recorded as 2019 appearances, NOT loaded and NOT padded): MCQ 7 (topiary = 2025 MCQ 29),
MCQ 23 (queen of spices = 2020 king/queen of spices MCQ) and short answer 4 (unfruitfulness in fruit trees = 2022
short answer 1). So this paper loads 28 MCQs and 3 short answers.
Replaced by new MCQs (marked new): 10 (gynoecium maturing first is protogyny - not among the options), 13 (day-neutral
crop: pea and cucumber both have day-neutral cultivars - ambiguous), 16 (chilli seed rate in Bhutan - options overlap and
the Bhutan figure could not be confirmed) and 28 (the '15 vulnerable medicinal plant species' list could not be
confirmed; the closest study, Lingshi 2016 (BMC Ecology, https://bmcecol.biomedcentral.com/articles/10.1186/s12898-016-0100-1),
assessed 16 species and does not list Nardostachys as a priority species).
Checked on the web: MCQ 18 - the 5th Royal Bhutan Flower Exhibition was held at Tendrel Thang, Samdrup Jongkhar, in
February 2019 (The Bhutanese, https://thebhutanese.bt/his-majesty-attends-5th-royal-bhutan-flower-exhibition-in-samdrup-jongkhar/).
Small fixes: MCQ 1 'root Inception' -> 'root interception'; MCQ 8 'Boggle' -> 'Bogle'; MCQ 14 'AAlsmeer' -> 'Aalsmeer';
MCQ 29 stem made specific ('crop and term pairs': the bare stem is already live for another question); MCQ 20 'citrus greening virus' -> 'citrus greening (huanglongbing)' (it is a bacterium) and 'Nermatods' -> 'Nematodes'.
To check by an expert: MCQ 26 (Golden Delicious as the usual pollinizer in Bhutan's Delicious apple orchards), MCQ 22
(Setchell suggested the word 'hydroponics' to Gericke), Case II kiwi figures (elevation, male:female ratio).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2019, batch 1"
GROUP_TAG = "horti2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Horticulture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{
"n": 1,
"stem": "Three mechanisms in Operation in the Soil-Water-Plant System are i. The contact exchange and root Inception ii. Mass flow or convection iii. Osmosis iv. Diffusion",
"opts": [
"I, III and IV",
"IV, III and II",
"III, II and I",
"I, II and IV"
]
},
{
"n": 2,
"stem": "The major disease of cut flower after the harvest is",
"opts": [
"Wilting",
"Fungal",
"Botrytis",
"Molasse"
]
},
{
"n": 3,
"stem": "Ethylene exposure causes aging of the cut flowers. To avoid ethylene exposure, the cut flowers need to be treated with",
"opts": [
"Zinc thiosulphate",
"Copper thiosulphate",
"Sugar thiosulphate",
"Silver thiosulphate"
]
},
{
"n": 4,
"stem": "TSS content is one of the most important maturity indices in horticultural crops. Which equipment is used for measuring TSS content?",
"opts": [
"Refractometer",
"Penetrometer",
"TSS meter",
"PH Meter"
]
},
{
"n": 5,
"stem": "The berry producing horticultural plants are known as",
"opts": [
"Berryferous plants",
"Mulberryferous plants",
"Bacciferous plants",
"Bulberrous plants"
]
},
{
"n": 6,
"stem": "Self-pollination in plants can be avoided through the removal of anthers of a flower. Which term best describes the above method?",
"opts": [
"Vasectomy",
"Emasculation",
"Demasculation",
"Floral basculation"
]
},
{
"n": 7,
"stem": "The ancient art of training and clipping hedges and trees into fancy shapes are known as",
"opts": [
"Traditional arts",
"Bonsai",
"Topiary",
"Shaping art"
]
},
{
"n": 8,
"stem": "According to past records and history, George Boggle, a representative of the East India Company, planted __________ crop in every place he stopped on his journey to Bhutan and Tibet in 1774-75. Which crop are we talking about?",
"opts": [
"Chilli",
"Maize",
"Potato",
"Apple"
]
},
{
"n": 9,
"stem": "Which of the following horticultural crop is NOT a CAM Plant?",
"opts": [
"Pineapple",
"Banana",
"Orchids",
"Jade plant"
]
},
{
"n": 10,
"stem": "In bisexual flowers, Gynoecium and Androecium matures at different times. When Gynoecium matures earlier than Androecium, it is called",
"opts": [
"Protogamy",
"Heterogamy",
"Autogamy",
"Protandry"
]
},
{
"n": 11,
"stem": "Which of the following is highly specialized vegetable gardening?",
"opts": [
"Vegetable Truck Gardening",
"Vegetable Floating Garden",
"Vegetable Forcing",
"Vegetable Market Gardening"
]
},
{
"n": 12,
"stem": "Which of the following chemical is used in de-greening of fruits and is not advised to use in cold stores?",
"opts": [
"Ethylene",
"Ammonia",
"Carbide",
"Sulphur"
]
},
{
"n": 13,
"stem": "Based on photoperiodism, plants are classified as Short-day Plants, Long-day Plants and Day- neutral Plants. Which of the following horticultural crop is day neutral crop?",
"opts": [
"Pisum sativum",
"Lactuca sativa",
"Cucumis sativus",
"None of the above."
]
},
{
"n": 14,
"stem": "Flower business is increasingly gaining popularity in Bhutan because of yearly Royal Bhutan Flower Exhibition and we see lots of scopes for up-scaling flower production in the country for air-freight markets. Where do you think you will find the largest flower market in the world?",
"opts": [
"Amsterdam, Netherlands",
"AAlsmeer, Netherlands",
"Washington DC, USA",
"Florida, USA"
]
},
{
"n": 15,
"stem": "Prevalence of major disease in horticultural crop has huge economic losses. A mango farmer needs to judiciously carryout disease management practices to control the following diseases EXCEPT",
"opts": [
"Colletotrichum gloeosporioides",
"Lasiodiplodia theobromae",
"Oidium mangiferae",
"Drosophila melanogaster"
]
},
{
"n": 16,
"stem": "What is the seed rate for chilli in Bhutanese condition?",
"opts": [
"0-0.5 Kg/Acre",
"1-2 Kg/Acre",
"0.5 to 1.5 Kg/Acre",
"None of the above."
]
},
{
"n": 17,
"stem": "Who wrote the book on WEEDS OF BHUTAN?",
"opts": [
"Dr. C.T Dorji",
"Father Mackey",
"Chris Parker",
"Pema Dorji"
]
},
{
"n": 18,
"stem": "In which Dzongkhag was the 5th Royal Bhutan Flower Exhibition held?",
"opts": [
"Paro",
"Punakha",
"Samdrupjongkhar",
"Thimphu"
]
},
{
"n": 19,
"stem": "Which of the following is edible wild mushroom?",
"opts": [
"Amanita rubrovolvata",
"Russula emetica",
"Cantharellus cibarius",
"Russula fragrantissima"
]
},
{
"n": 20,
"stem": "________________ is responsible for transmitting citrus greening virus.",
"opts": [
"Nermatods",
"Psyllid",
"Citrus whitefly",
"Bees"
]
},
{
"n": 21,
"stem": "Which of the following chemicals should NOT be used in Organic Agriculture?",
"opts": [
"Neem oil",
"Sulphur sprays",
"Dolomite sprays",
"Lead sprays"
]
},
{
"n": 22,
"stem": "The term hydroponics was derived by __________.",
"opts": [
"Boyle",
"Lincoln",
"Setchell",
"Mackey"
]
},
{
"n": 23,
"stem": "Which of the following crop is known as queen of the spices?",
"opts": [
"Ginger",
"Black pepper",
"Turmeric",
"Cardamom"
]
},
{
"n": 24,
"stem": "Blossom end rot is caused due to the deficiency of which nutrient?",
"opts": [
"Cu",
"Ca",
"Na",
"Zn"
]
},
{
"n": 25,
"stem": "The pungency in onion is due to the presence of compound with chemical formula:",
"opts": [
"C3H5S2C3H7",
"C3H5S2C3H8",
"C3H5S2C3H9",
"C3H5S2C3H10"
]
},
{
"n": 26,
"stem": "Which of the following variety is used as a pollinizer variety in commercial production of Malus domestica in Bhutan?",
"opts": [
"Golden delicious",
"Red delicious",
"Royal delicious",
"None of the above."
]
},
{
"n": 27,
"stem": "The progeny of crosses between different varieties of plant species usually exhibit greater biomass and fertility than either parent. This phenomenon is called ___________.",
"opts": [
"Mutation",
"Superiority",
"Heterosis",
"Hybridization"
]
},
{
"n": 28,
"stem": "Researchers have identified 15 vulnerable medical plant species of high-altitude fragile ecosystems of the Himalayas. Which of the following medical plants are identified as vulnerable?",
"opts": [
"Meconopsis simplicifolia",
"Fritillaria delavayi F.",
"Nardostachys grandiflora",
"All of the above."
]
},
{
"n": 29,
"stem": "Which of the following is correctly matched?",
"opts": [
"Mango - Pome fruit",
"Tomato - Lecopersicum tuberosum",
"Banana - Monoecious",
"Chilli - Coppices"
]
},
{
"n": 30,
"stem": "The Chromosome number in Tagetes erecta is __________.",
"opts": [
"2n=24",
"4n=48",
"2n=36",
"4n=24"
]
}
]"""
FIX = {
    1: {"stem": "Three mechanisms in operation in the soil-water-plant system (supply of nutrients to roots) are: i. Contact exchange and root interception ii. Mass flow or convection iii. Osmosis iv. Diffusion"},
    8: {"stem": "According to past records and history, George Bogle, a representative of the East India Company, planted __________ crop in every place he stopped on his journey to Bhutan and Tibet in 1774-75. Which crop are we talking about?"},
    14: {"opts": ["Amsterdam, Netherlands", "Aalsmeer, Netherlands", "Washington DC, USA", "Florida, USA"]},
    29: {"stem": "Which of the following crop and term pairs is correctly matched?"},
    20: {"stem": "________________ is responsible for transmitting citrus greening (huanglongbing).", "opts": ["Nematodes", "Psyllid", "Citrus whitefly", "Bees"]},
}
KEY = {
    1: ("d", "Nutrients reach roots by root interception (contact exchange), mass flow and diffusion; osmosis is not one of the three."),
    2: ("c", "Botrytis (grey mould, Botrytis cinerea) is the major post-harvest disease of cut flowers such as roses."),
    3: ("d", "Silver thiosulphate (STS) blocks ethylene action and extends vase life."),
    4: ("a", "A (hand or digital) refractometer measures total soluble solids (°Brix)."),
    5: ("c", "Berry-bearing plants are called bacciferous (Latin bacca = berry)."),
    6: ("b", "Emasculation is the removal of anthers before they shed pollen."),
    8: ("c", "George Bogle (1774-75) planted potatoes along his route on Warren Hastings' instructions."),
    9: ("b", "Banana is a C3 plant; pineapple, many epiphytic orchids and jade plant are CAM plants."),
    11: ("c", "Vegetable forcing - growing vegetables out of season under protection - is the most specialised and intensive type."),
    12: ("a", "Ethylene is used to de-green (e.g. citrus) but must be kept out of cold stores as it speeds ripening, senescence and disorders."),
    14: ("b", "The Aalsmeer flower auction (Royal FloraHolland) is the world's largest flower market."),
    15: ("d", "Drosophila melanogaster is a vinegar fly, not a mango disease; the others cause anthracnose, stem-end rot and powdery mildew."),
    17: ("c", "Weeds of Bhutan (1992) was written by Chris Parker."),
    18: ("c", "The 5th Royal Bhutan Flower Exhibition was held at Tendrel Thang, Samdrup Jongkhar, in February 2019."),
    19: ("c", "Cantharellus cibarius (chanterelle) is a choice edible mushroom; Amanita rubrovolvata and Russula emetica are poisonous."),
    20: ("b", "The Asian citrus psyllid (Diaphorina citri) transmits the HLB bacterium (Candidatus Liberibacter asiaticus)."),
    21: ("d", "Lead (heavy-metal) sprays are prohibited in organic farming; neem, sulphur and dolomite are allowed."),
    22: ("c", "W.A. Setchell suggested the word 'hydroponics' to W.F. Gericke, who popularised soil-less culture in the 1930s."),
    24: ("b", "Blossom end rot (tomato, capsicum) is a calcium-deficiency disorder."),
    25: ("a", "Onion pungency comes from allyl propyl disulphide, C3H5-S-S-C3H7."),
    26: ("a", "Golden Delicious is the usual pollinizer variety for Red/ Royal Delicious apple orchards."),
    27: ("c", "Heterosis (hybrid vigour)."),
    29: ("c", "Banana bears female, hermaphrodite and male flowers on the same inflorescence (monoecious); mango is a drupe and tomato is Solanum lycopersicum (Lycopersicon esculentum)."),
    30: ("a", "African marigold (Tagetes erecta) has 2n = 24; French marigold (T. patula) is 2n = 48."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "When the anthers of a bisexual flower shed pollen before the stigma of the same flower becomes receptive, the condition is called",
            ["Protogyny", "Protandry", "Cleistogamy", "Herkogamy"], "b",
            "Protandry = male parts mature first (e.g. carrot, onion); protogyny = female parts first (e.g. custard apple, avocado type A in the morning). Both are forms of dichogamy that favour cross-pollination."),
    new_mcq(2, T, "Chrysanthemum is a classic short-day plant. Its flowering is promoted by",
            ["long days (short nights)", "short days (long uninterrupted nights)", "any day length - it is day neutral", "continuous light"], "b",
            "Chrysanthemum flowers when nights are long; growers delay flowering with night-break lighting and force it with black-out cloth."),
    new_mcq(3, T, "Chilli seedlings raised in a nursery are usually ready for transplanting about",
            ["1-2 weeks after sowing", "4-6 weeks after sowing, at the 4-6 true-leaf stage", "12-14 weeks after sowing", "6 months after sowing"], "b",
            "Chilli seedlings are transplanted when about 10-15 cm tall with 4-6 true leaves, roughly 30-45 days after sowing (longer in cold weather)."),
    new_mcq(4, T, "Which practice best supports the sustainable use of wild high-altitude medicinal plants?",
            ["Uprooting whole plants before they set seed", "Rotational harvesting after seed set, leaving part of the population, together with cultivation/ domestication",
             "Burning alpine pastures to encourage new growth", "Collecting mainly the rarest species because they fetch higher prices"], "b",
            "Harvesting after seed set, leaving plants to regenerate, rotating collection areas and cultivating the species reduce pressure on wild populations."),
    saq(1, T, "What is Relay Cropping? Define two different types of relay cropping in horticulture. Write two advantages of relay cropping. (5 marks)",
        [("Definition: planting a second crop into a standing first crop before it is harvested, so their life cycles overlap only partly", 1),
         ("Two types with definition/ example: e.g. relay of a second crop sown in the standing crop's inter-rows (potato followed by maize/ beans; cauliflower relayed with tomato) and relay into the late-standing crop (sowing seeds/ transplanting into a crop near maturity, e.g. lentil or mustard in standing rice; cucurbits relayed on maize stalks); or double vs triple relay (two/ three crops in sequence)", 2),
         ("Two advantages: better use of land, time and season/ more crops per year; residual moisture and fertiliser used; higher income; less erosion and weeds; labour spread", 2)],
        "Relay cropping is growing a second crop by sowing or transplanting it into a standing first crop shortly before the first crop is harvested, so that the two crops overlap for part of their life cycles. "
        "Types: (1) relay in the inter-rows of a standing crop - the second crop is planted between the rows of the first crop while it is still growing, e.g. maize or beans planted into potato before harvest, or tomato planted between cauliflower rows; "
        "(2) relay into a crop near maturity - the next crop is sown or transplanted into the maturing first crop and takes over after harvest, e.g. lentil, pea or mustard broadcast into standing rice, or cucumber/ beans sown at the base of maize to climb on its stalks. "
        "(Relay can also be classed as double relay - two crops - or triple relay - three crops in sequence in one year.) "
        "Advantages: more crops per year from the same land (higher cropping intensity), so better use of the growing season, residual soil moisture and nutrients; higher total yield and income; ground stays covered, reducing erosion and weeds; labour demand is spread out."),
    saq(2, T, "Classify fruits based on climatic requirement and also based on ripening behavior. Give one example each for classification based on ripening behavior. (5 marks)",
        [("Climatic: tropical (mango, banana, papaya, pineapple), subtropical (citrus, litchi, guava), temperate (apple, pear, peach, plum, walnut, kiwi), with brief description", 2.5),
         ("Ripening behaviour: climacteric - rise in respiration and ethylene, ripen after harvest (e.g. banana, mango, apple, tomato, papaya)", 1.25),
         ("Non-climacteric - no respiratory/ ethylene burst, must ripen on the plant (e.g. citrus/ mandarin, grape, strawberry, pineapple, litchi)", 1.25)],
        "By climatic requirement: (1) tropical fruits - need warm temperatures all year and are killed by frost, e.g. mango, banana, papaya, pineapple, jackfruit; "
        "(2) subtropical fruits - tolerate mild winters and light frost, need warm summers, e.g. mandarin and other citrus, litchi, guava, avocado; "
        "(3) temperate fruits - need cold winters to meet chilling requirements and break dormancy, e.g. apple, pear, peach, plum, apricot, walnut, kiwi. "
        "By ripening behaviour: (1) climacteric fruits - show a sharp rise in respiration and ethylene production at ripening and can be harvested mature-green and ripened afterwards, e.g. banana (also mango, apple, tomato, papaya); "
        "(2) non-climacteric fruits - show no such rise and do not improve after harvest, so they must be picked when ripe, e.g. mandarin/ citrus (also grape, strawberry, pineapple, litchi)."),
    saq(3, T, "What is cryo-preservation? What is the most common temperature maintained in cryo-preservation process? Which gas liquid is used? Give two advantages of cryo-preservation. (5 marks)",
        [("Definition: storage of living cells, tissues, seeds, embryos, shoot tips or pollen at ultra-low temperature so that metabolism stops and they stay viable for long periods", 1.5),
         ("Temperature: about -196 °C (liquid phase; -150 to -196 °C in vapour phase)", 1), ("Liquid nitrogen", 1),
         ("Two advantages: long-term conservation of germplasm with genetic stability, small space/ low maintenance, safe from pests, diseases and disasters; conserves vegetatively propagated and recalcitrant-seed crops; pollen storage for breeding", 1.5)],
        "Cryopreservation is the storage of living biological material - seeds, embryos, shoot tips/ meristems, cell cultures or pollen - at ultra-low temperature, usually after treatment with cryoprotectants, so that all metabolic activity stops and the material can be revived later with its viability and genetic make-up unchanged. "
        "The usual temperature is about -196 °C, the boiling point of liquid nitrogen, which is the liquid used (samples are kept in liquid nitrogen or its vapour phase at about -150 to -196 °C). "
        "Advantages: (1) germplasm can be conserved for a very long time (in theory indefinitely) with genetic stability and no need for repeated subculture or field planting; (2) it needs little space and maintenance and protects material from pests, diseases and natural disasters; it is especially useful for vegetatively propagated crops and species with recalcitrant seeds (e.g. citrus, mango), and for storing pollen for breeding."),
]
C1 = """CASE I
"Bhutan's economy is largely dependent on hydropower and tourism industry. The need for economic diversification is increasingly seen as being important to generate revenue and create employment opportunities. Diversifying economy in any country is touted as a standard prescription to cure problems of development ailments such as sustainability issues and joblessness in the country. The Enterprise Development in horticulture is seen as one of the potential sectors which can be taken up for economic diversification." In connection to the above case, answer the following questions."""
C2 = """CASE II
A Citrus farmer, Mr. Singye from Tsirang is planning to diversify his cropping system and he is genuinely interested to venture into organic kiwi cultivation. He has approached you for your advice on developing a concept note for his project. He is also interested to follow the principles of Good Agricultural Practices in his farm and requires technical advice from a horticulturist."""
Q += case("horti2019", 1, T, C1, items=[
    ("1. Identify three temperate fruit crops which can be taken up as a part of horticultural enterprise development program in Bhutan. Write five reasons/basis for choosing those horticultural crops for enterprise development/commercialization. Name two value added products each for your selected horticultural commodities.", 10,
     [("Three suitable temperate fruits, e.g. apple, pear, peach/ plum/ apricot, walnut, kiwi, persimmon", 2),
      ("Five reasons: suitable agro-climate/ elevation, existing farmer experience and orchards, market demand (domestic, India, Bangladesh)/ import substitution, high value per unit area, government priority/ support, organic image, storability/ processing potential", 5),
      ("Two value-added products each (e.g. apple: juice, jam, cider/ wine, dried chips, vinegar; pear: canned pear, juice, jam; walnut: kernels, oil; peach/ plum: jam, dried fruit; kiwi: wine, jam, dried slices)", 3)],
     "Three temperate fruits: apple, pear and walnut (peach, plum, apricot, persimmon or kiwi are also suitable). "
     "Reasons for choosing them: (1) suitable agro-climate - the cool temperate valleys (about 1,800-2,800 m, e.g. Thimphu, Paro, Haa, Bumthang) meet their chilling needs; (2) farmers already grow apples and pears, so skills, orchards and planting material exist; (3) strong market demand at home and in India and Bangladesh, and large quantities are imported in the off-season (import substitution); (4) high value per unit area and fair storability (apple, walnut) for small hill farms; (5) government priority and support (commercial horticulture, cold stores, processing) and the potential to market 'organic/ clean Bhutan' produce; (6) good processing potential. "
     "Value-added products: apple - juice, jam, cider/ apple wine, dried apple chips, vinegar; pear - canned pear in syrup, juice, jam; walnut - packed kernels, walnut oil, bakery use."),
    ("2. Write how your proposed enterprise will create employment opportunities and contribute towards import substitution in the country.", 10,
     [("Employment: direct jobs in nurseries, orchards, harvesting, grading, packing, cold storage, processing units, transport, marketing; self-employment of youth/ farmer groups and cooperatives; indirect jobs (inputs, packaging, retail, agro-tourism)", 5),
      ("Import substitution: domestic fresh fruit year-round via storage/ off-season supply and local processed products replace imported fruit, juice, jam, nuts; saves rupee/ foreign exchange; supports self-sufficiency; surplus for export", 5)],
     "Employment: an orchard-based enterprise creates direct jobs in nurseries and planting material production, orchard work (planting, pruning, spraying, harvesting), grading, packing and cold storage, and processing units (juice, jam, drying, cider), plus transport and marketing. Youth and farmer groups or cooperatives can run their own orchards, nurseries and processing units (self-employment), and indirect jobs arise in input supply, packaging, retail, cafés and agro-tourism. Seasonal work reduces rural-urban migration. "
     "Import substitution: Bhutan imports much of its fresh fruit, juices, jams and nuts, especially in the off-season. Higher local production, cold storage to extend supply, and local processing allow Bhutanese products to replace these imports in shops, hotels and schools; this saves foreign exchange (rupees), increases food self-sufficiency and keeps value inside the country, while surplus can be exported to India and Bangladesh."),
    ("3. Describe five climate challenges in enterprise development in horticulture or horticulture commercialization in the country. Describe in brief, five means/ways to either adapt or mitigate climate change issues.", 10,
     [("Five challenges: rising temperature/ insufficient winter chilling, erratic and intense rainfall/ drought, hail and windstorms, new and spreading pests and diseases, flash floods/ landslides damaging orchards and roads, shifting suitable elevation zones, water shortage/ drying springs", 5),
      ("Five adaptation/ mitigation measures: low-chill and tolerant varieties/ rootstocks, irrigation and water harvesting (drip, mulching), hail nets/ protected cultivation, IPM and surveillance, agroforestry/ organic matter/ carbon sequestration, climate-smart planning and zoning, early warning/ crop insurance, renewable energy in cold chain", 5)],
     "Challenges: (1) warmer winters reduce chilling, causing poor flowering and fruit set in apple and other temperate fruits, and suitable zones shift upwards; (2) erratic rainfall - delayed monsoon, dry spells and drought, or intense rain at flowering and harvest; (3) hailstorms and strong winds damaging flowers and fruit; (4) new or more serious pests and diseases (e.g. fruit flies, scab, woolly aphid) as temperatures rise; (5) floods, landslides and drying springs that damage orchards, irrigation and farm roads. "
     "Adaptation/ mitigation: (1) plant low-chill or tolerant varieties and rootstocks and re-zone crops by elevation; (2) water harvesting, drip irrigation and mulching to cope with drought; (3) hail nets, windbreaks and protected cultivation; (4) integrated pest management with pest surveillance and forecasting; (5) carbon-friendly practices - agroforestry, composting and organic matter, reduced chemical fertiliser, solar-powered cold storage and drying; plus weather-based early warning and crop insurance."),
    ("4. Write down production technology for one of your selected horticultural crops in respect to: (i) climate, (ii) elevation, (iii) planting distance, (iv) planting system, (v) varieties, (vi) soil pH requirements, (vii) nutrient management, (viii) major diseases, (ix) maturity indices, (x) post-harvest management.", 20,
     [("(i)-(ii) Climate and elevation: e.g. apple - temperate, 1,000-1,500+ chilling hours below 7 °C, frost-free spring, about 100-125 cm well-distributed rain; about 1,800-2,700 m in Bhutan", 4),
      ("(iii)-(iv) Spacing and system: seedling/ vigorous rootstock about 6 x 6 m (square/ hexagonal, contour/ terrace on slopes); high-density on M9/ MM106 about 3-4 x 1-2 m with trellis/ central leader", 3),
      ("(v) Varieties: Red/ Royal Delicious, Golden Delicious (pollinizer), Fuji, Gala, Granny Smith, Jonagold etc., with 2-3 pollinizer varieties", 2),
      ("(vi)-(vii) Soil pH about 5.5-6.5, deep well-drained loam; FYM and N P K by tree age, split doses, soil test, micronutrients (Ca, B, Zn)", 4),
      ("(viii) Diseases: scab, powdery mildew, collar/ root rot, Marssonina/ premature leaf fall, canker; management", 3),
      ("(ix)-(x) Maturity: days from full bloom, firmness, TSS, starch-iodine, colour, ease of separation; post-harvest: careful picking, pre-cooling, grading, packing in cartons, cold storage at about 0-2 °C and 90-95% RH, CA storage", 4)],
     "Crop: apple (Malus domestica). "
     "(i) Climate: temperate; needs about 1,000-1,500 chilling hours below 7 °C in winter, a frost-free spring at flowering, a moderate sunny summer and about 100-125 cm of well-distributed rain; hail and strong wind are harmful. "
     "(ii) Elevation: in Bhutan about 1,800-2,700 m (main areas Thimphu, Paro, Haa and Bumthang). "
     "(iii) Planting distance: about 6 x 6 m on seedling/ vigorous rootstocks; 3-4 x 1-2 m in high-density orchards on dwarfing rootstocks (M9, MM106). "
     "(iv) Planting system: square or hexagonal on flat land, contour/ terrace planting on slopes; high-density orchards on a trellis with central-leader or spindle training. "
     "(v) Varieties: Red Delicious, Royal Delicious, Golden Delicious (also a pollinizer), Fuji, Gala, Granny Smith, Jonagold; plant 2-3 compatible pollinizers (about one in every 3-4 rows/ 20-30% of trees) and keep bee hives at flowering. "
     "(vi) Soil: deep, well-drained loam rich in organic matter, pH about 5.5-6.5; lime acid soils. "
     "(vii) Nutrients: FYM/ compost about 10-50 kg per tree depending on age, plus N, P and K increasing with tree age (e.g. about 70:35:70 g per year of age up to a maximum), applied in late winter/ early spring with N split; follow soil and leaf tests; correct calcium (bitter pit), boron and zinc deficiencies. "
     "(viii) Major diseases: apple scab (Venturia inaequalis), powdery mildew, collar rot (Phytophthora), premature leaf fall (Marssonina), cankers; managed by resistant varieties, orchard sanitation (removing fallen leaves, pruning infected wood), good drainage and timely fungicide sprays (e.g. copper at bud break, recommended fungicides as advised). "
     "(ix) Maturity indices: days from full bloom (about 130-150 days for Delicious), fruit firmness (penetrometer), TSS (refractometer), starch-iodine test, ground and surface colour, and ease of separation from the spur. "
     "(x) Post-harvest: harvest carefully by hand into padded crates in the cool of the day; pre-cool; sort and grade by size and colour; pack in ventilated cartons with trays; store at about 0-2 °C and 90-95% RH (controlled-atmosphere storage for long storage); keep away from ethylene-sensitive produce; transport carefully to market."),
])
Q += case("horti2019", 2, T, C2, items=[
    ("1. Develop a brief concept note for his organic kiwi farming project. Your project concept note structure should consist of a good outline to attract any funding agencies.", 20,
     [("Title, background/ problem statement and justification (citrus decline/ HLB, diversification, demand for kiwi, organic premium, suitability of Tsirang mid-hills)", 4),
      ("Goal and specific objectives (SMART), target beneficiaries, location", 3),
      ("Activities/ methodology: site selection and soil test, planting material (female and male cultivars), T-bar/ pergola, organic inputs, irrigation, GAP and organic certification, training, marketing", 4),
      ("Expected outputs/ outcomes, sustainability and risks (with mitigation)", 3),
      ("Budget summary and work plan/ timeline, monitoring and evaluation, partners/ contribution", 4),
      ("Clear structure and persuasiveness for funders", 2)],
     "Title: Organic kiwi fruit orchard for crop diversification - Tsirang. "
     "Background and justification: the farmer's income depends on mandarin, which faces decline (HLB/ greening, ageing orchards, market price swings). Kiwi fruit fetches a good price, is in demand in Bhutan's hotels and towns and is largely imported; Bhutan's clean, organic image adds a premium. Tsirang's mid-hill climate with cool winters can suit kiwi at the right elevation (to be confirmed by a site check). "
     "Goal: improve and stabilise household income through diversification into organic kiwi. Objectives: establish about 1 acre of certified organic kiwi with suitable female and male cultivars within year one; reach commercial bearing by year 4-5; obtain organic/ GAP certification; link the produce to markets. Beneficiaries: the farmer's household, hired local labour, and neighbouring farmers through demonstration. "
     "Activities: site selection and soil testing; land preparation and terracing; procurement of grafted plants (e.g. Hayward, Allison, Bruno with male Tomuri/ Allison male at about 1 male to 8 female); construction of T-bar/ pergola trellis; drip irrigation and water harvesting; organic nutrient management (compost, FYM, green manure, biofertilisers); organic pest and disease management; training on pruning, pollination and GAP; record keeping; post-harvest handling and marketing tie-ups. "
     "Expected outputs/ outcomes: an established orchard, certified organic production, yields rising from year 4, higher and more diverse income, a demonstration site for others. "
     "Work plan: year 1 establishment and trellis; years 2-3 training and inter-crops (vegetables, legumes) for early income; year 4+ harvest and marketing. "
     "Budget summary: planting material, trellis materials, irrigation, organic inputs, labour, training and certification, with the farmer's contribution (land, labour) and the amount requested. "
     "Monitoring and evaluation: growth and yield records, income, certification audits. Risks and mitigation: unsuitable climate (site check, variety choice), hail and wind (windbreaks, nets), root rot (drainage, Bordeaux), market (contracts, storage). Sustainability: income from kiwi covers maintenance after the project. Partners: Dzongkhag agriculture office, ARDC, organic programme, funding agency."),
    ("2. What is crop diversification? Write four advantages of crop diversification.", 5,
     [("Definition: shifting from one/ few crops to a wider range of crops or enterprises (horizontal/ vertical), or adding new crops to the system", 1),
      ("Four advantages: reduces risk of crop failure/ price fall, more stable and higher income, better use of land, labour and resources, improved soil health/ pest break, better nutrition, employment, market opportunities", 4)],
     "Crop diversification is the change from growing one or a few crops (monoculture) to a wider mix of crops or enterprises on the farm - adding new crops (horizontal diversification) or adding value through processing and other enterprises (vertical diversification). "
     "Advantages: (1) spreads risk - failure or price fall of one crop does not ruin the farm; (2) higher and more stable year-round income; (3) better use of land, water, labour and seasons; (4) improves soil fertility and breaks pest and disease cycles; also better household nutrition, local employment and new market opportunities."),
    ("3. Describe training system in kiwi fruit orchard in organic kiwi cultivation. Describe in details the principles of organic agriculture and three principles of Good Agricultural Practices.", 19,
     [("Training: kiwi is a vigorous dioecious vine - T-bar (most common) or pergola/ overhead trellis, about 1.8 m high; single trunk to the wire, two permanent cordons (leaders), fruiting canes trained along the wires; winter and summer pruning, male vines placed among females", 7),
      ("Organic principles (IFOAM): health, ecology, fairness, care - each explained", 8),
      ("Three GAP principles: food safety (safe inputs, hygiene, residue control), environmental protection/ sustainable resource use, worker health, safety and welfare; produce quality and traceability/ record keeping", 4)],
     "Training: kiwi is a vigorous, deciduous climbing vine with male and female plants on separate vines, so it needs a strong support. The T-bar system is the most common: posts about 1.8 m high every 5-6 m with a cross-arm about 1.5 m wide carrying 3-5 wires; the pergola (overhead trellis) covers the whole area with wires at about 1.8 m. Each vine is trained to a single straight trunk up to the wire, then two permanent leaders (cordons) are trained along the central wire in opposite directions; fruiting canes grow out from the cordons over the side wires and are renewed by winter pruning (keeping canes with about 8-12 buds) and summer pruning (removing excess shoots and tipping). Male vines are spaced among the females (about 1:8) for pollination. "
     "Principles of organic agriculture (IFOAM): (1) Health - organic farming should sustain and enhance the health of soil, plants, animals, people and the planet as one; (2) Ecology - it should work with living ecological systems and cycles (recycling, biodiversity, no synthetic chemicals); (3) Fairness - relationships should be fair to all - farmers, workers, traders, consumers - and to animals and the environment; (4) Care - it should be managed in a precautionary and responsible way to protect present and future generations (avoiding risky technologies such as GMOs). "
     "Three GAP principles: (1) food safety - safe inputs, clean water, hygiene in harvest and handling, pesticide use within limits, so produce is safe to eat; (2) environmental sustainability - protecting soil, water and biodiversity and using resources efficiently; (3) worker health, safety and welfare - training, protective equipment and fair conditions; GAP also stresses produce quality and traceability through record keeping."),
    ("4. Root rot is one of the major diseases in kiwi fruit. This disease can be controlled using Bordeaux mixture. Describe how 1% Bordeaux mixture is prepared.", 6,
     [("Ingredients for 100 L: 1 kg copper sulphate + 1 kg quick lime (unslaked) + 100 L water (1:1:100)", 2),
      ("Dissolve copper sulphate in 50 L and lime in 50 L separately (plastic/ wooden/ earthen vessels, not iron)", 2),
      ("Pour copper sulphate solution slowly into lime solution with stirring; test with a clean iron knife/ blade (no reddish copper deposit) or litmus/ pH - add lime if acidic; use fresh the same day", 2)],
     "For 100 litres of 1% Bordeaux mixture (1:1:100): take 1 kg copper sulphate (blue crystals), 1 kg quick lime (unslaked lime) and 100 litres of water. "
     "Dissolve the copper sulphate in 50 L of water in a plastic, wooden or earthen container (not iron or galvanised). Slake the lime and make it up to 50 L of lime milk in another container, then strain it. "
     "Slowly pour the copper sulphate solution into the lime solution (not the other way round), stirring all the time. "
     "Test the mixture: dip a clean, polished iron knife or blade in it for a minute - a reddish-brown copper deposit means the mixture is acidic and more lime must be added (or test with blue litmus/ pH paper; it should be neutral to slightly alkaline). "
     "Use it fresh on the same day (as a soil drench around the collar/ root zone and spray), and apply with good drainage for root rot control. In organic farming, copper use must stay within the certifier's limits."),
])
PATTERN = STANDARD
