"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2020 - real paper (exam held 27 February 2021;
PDF sent by the founder, 1 Dec 2026).
Standard pattern, same as the 2025 Horticulture paper (the latest), so it is ADDED to the pattern. The 2020 layout already
matches it (30 MCQ x 1, 4 SAQ x 5, two 50-mark cases); only the repeats dropped below change it.
Fixes: MCQ 29 'TURE' -> 'TRUE'; MCQ 30 option d 'plant metabolic symptom' -> 'plant metabolism'.
Replaced by new MCQs (marked new): 4 ('Seediness and Kokkan' could not be confirmed as a named disease, and the options
are crop names, not diseases), 6 (whether ethylene counts as an allelochemical differs between textbooks - 'I, II & III'
and 'All of the above' both defensible), 8 (wind breaks also conserve soil moisture in dry land horticulture - no single
defensible answer), 9 ('Measles on melons' and 'Molasse in tomato' could not be confirmed as named disorders), 10 (two
statements are false: vegetables always respire, and broccoli has a very HIGH respiration rate), 17 (venue of the 6th
Royal Bhutan Flower Exhibition could not be confirmed), 18 (two pairs are wrong: Colletotrichum lindemuthianum is bean
anthracnose and Eriosoma lanigerum is the woolly apple aphid), 25 (the 'recent study' finding could not be confirmed),
26 (options mix the p-value with the chi-square value - no correct option).
Repeats (recorded as 2020 appearances, not loaded, not padded): MCQ 15 (ISHS headquarters) = live 2025 MCQ; short
answer 1 (sexual vs asexual propagation and their advantages) = live 2025 short answer (plant propagation, two forms,
advantage and disadvantage of each); Case I question 1 (revive fallow lands) = live 2023 Case II question 2; Case II
question 1 (youth employment opportunities in horticulture) = live 2023 Case II question 4. So Part I has 29 MCQs and
Part II has 3 short answers.
Re-marked to keep each case at 50: Case I questions 2 (youth in water management) and 3 (water security and food
security) 10 -> 15 each, questions renumbered 1-3; Case II questions 3 (vegetable prices) and 4 (winter farming at high
altitude) 10 -> 15 each, questions renumbered 1-4.
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2020, batch 1"
GROUP_TAG = "horti2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Horticulture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{
"n": 1,
"stem": "Atterberg Limits measure all of the following contents EXCEPT",
"opts": [
"Liquid limit",
"Plasticity limit",
"Sedimentary limit",
"Shrinkage limit"
]
},
{
"n": 2,
"stem": "Diagnosis and Recommendation Integrated System (DRIS) is a new approach to interpreting leaf or plant analysis. It was first developed by",
"opts": [
"Gregor Mendel",
"Beaufils",
"Aldrich",
"John Ray"
]
},
{
"n": 3,
"stem": "Which of the following is NOT a technique of propagation through specialized plant organs?",
"opts": [
"Seeds",
"Runners",
"Suckers",
"Corm"
]
},
{
"n": 4,
"stem": "Seediness and Kokkan is a disease in one of the horticultural crops that causes huge economic losses to the growers. Which fruit disease is described above?",
"opts": [
"Malus domestica",
"Citrus reticulata",
"Musa Paradisiaca",
"Fragaria ananassa"
]
},
{
"n": 5,
"stem": "Modern fruit cultivation began during the reign of His Majesty The Third King Jigme Dorji Wangchuck, who is regarded as the Father of Modern Bhutan. It was his vision, which was clearly stated in a book on Planting an Orchard (1968), “Our country, the Kingdom of Bhutan, land of Buddhism, is a wonderful place. The variations in altitude and climatic conditions in different regions of Bhutan provide great scope for growing different fruits.” Which fruit was considered as most important cash crop those days?",
"opts": [
"Kiwi",
"Avocado",
"Pomegranate",
"Apple"
]
},
{
"n": 6,
"stem": "Allelopathy is a biological phenomenon by which an organism produces one or more bio- chemicals that influence the germination, growth, survival, and reproduction of other organisms. From the following list, identify the allelopathic compounds: (I-Alkaloids, II-Amino Acids, III-Cyanohydrins, IV-Ethylene)",
"opts": [
"I & II",
"II & III",
"I, II & III",
"All of the above"
]
},
{
"n": 7,
"stem": "The mating between the relatives in a small population is common and this may lower the population’s ability to persist and reproduce. The term is referred to",
"opts": [
"Hybridization depression",
"Inbreeding depression",
"Emasculation depression",
"Reproduction depression"
]
},
{
"n": 8,
"stem": "Soil-water conservation play very important role in over-coming the farming challenges in dry- land horticultural system. Which of the following is NOT soil-water conservation practice in dry land horticulture?",
"opts": [
"Mulching",
"Cover cropping",
"Stripe cropping",
"Planting wind breaks"
]
},
{
"n": 9,
"stem": "Vegetables suffer different physiological and nutritional disorders. Which of the following is NOT a physiological disorder in vegetables?",
"opts": [
"Measles on melons and cucumber",
"Riciness of cauliflower",
"Molasse in tomato",
"Gomasho of cabbages"
]
},
{
"n": 10,
"stem": "The shelf life of vegetable depends on the rate of respiration. Considering the shelf life of various vegetables, which of the following statement is NOT TRUE?",
"opts": [
"Asparagus has short shelf life due to very high rate of respiration.",
"Onion has very low rate of respiration and shelf life is long.",
"Some vegetables do not respire at all.",
"Broccoli has very low rate of respiration."
]
},
{
"n": 11,
"stem": "Among numerous spices grown around the world, one spice is known as king of spice and another as queen. Which of the following spice crops are given the name - the king and the queen of spices respectively?",
"opts": [
"Black Pepper and white pepper",
"Black pepper and cardamom",
"Cinnamon and ginger",
"Chilli and cauliflower"
]
},
{
"n": 12,
"stem": "Nowadays, most of the farmers prefer to grow crops in a controlled environment. This means the temperature, light, humidity and other factors can be regulated as per the requirement of the crops. Which one of the following agricultural technologies is best described above?",
"opts": [
"Hydroponics system",
"Precision agriculture",
"In-situ cultivation",
"Protected cultivation"
]
},
{
"n": 13,
"stem": "A farmer followed an established maturity indexes while harvesting the following horticultural crops from his farm. However, he has forgotten maturity index of one of the following commodities. Which commodity is that?",
"opts": [
"Melons : Abscission",
"Pea : Heat units",
"Avocado : Shape",
"Tomato : Color"
]
},
{
"n": 14,
"stem": "Following are the major horticultural cash crops grown in Bhutan for export EXCEPT",
"opts": [
"Kiwi",
"Apple",
"Citrus",
"Potatoes"
]
},
{
"n": 15,
"stem": "Where is International Society for Horticultural Sciences based in?",
"opts": [
"Italy",
"Netherlands",
"Rome",
"Belgium"
]
},
{
"n": 16,
"stem": "The major export markets for apple and citrus are",
"opts": [
"Nepal and India",
"India and Bangladesh",
"Bangladesh and Thailand",
"India and Thailand"
]
},
{
"n": 17,
"stem": "Under the Command of His Majesty the King, the Ministry of Agriculture and Forests in collaboration with different stakeholders spearheads the Annual Royal Bhutan Flower Exhibition (RBFE). Where is 6th RBFE held?",
"opts": [
"Paro",
"Thimphu",
"Haa",
"S/Jongkhar"
]
},
{
"n": 18,
"stem": "Which of the following is NOT correctly matched?",
"opts": [
"Rose : Colletotrichum lindemuthianum",
"Potato : Eriosoma lanigerum",
"Pear : Erwinia amylovora.",
"Onion : Botrytis cinerea"
]
},
{
"n": 19,
"stem": "Gametangial copulation is a characteristic fertilization in",
"opts": [
"Virus",
"Bacteria",
"Fungi",
"Germs"
]
},
{
"n": 20,
"stem": "The soil textural triangle corresponds to different soil categories and it is divided into",
"opts": [
"9 sections",
"15 sections",
"27 sections",
"12 sections"
]
},
{
"n": 21,
"stem": "Which of following phases are in correct sequence in Disaster Management?",
"opts": [
"Mitigation---Preparedness---Response---Recovery",
"Mitigation---Adaptation---Preparedness---Response",
"Preparedness---Mitigation---Response---Adaptation",
"Preparedness----Adaptation---Response---Recovery"
]
},
{
"n": 22,
"stem": "Kubota tractors are widely used by the Bhutanese farmers in farm mechanization. Kubota tractors works on",
"opts": [
"SI engine",
"AI engine",
"CI engine",
"BI engine"
]
},
{
"n": 23,
"stem": "Water budgeting is defined as",
"opts": [
"an accounting of the rates of water movement in plants for photosynthesis.",
"an accounting of the rate of water movement and change in water storage in all or parts of atmosphere, land and sub-surfaces.",
"an accounting of the rate of movement and storage of water in soil plant system.",
"an accounting of water quality, quantity and investment need for irrigation water."
]
},
{
"n": 24,
"stem": "All of the following are organic soil amendments EXCEPT",
"opts": [
"Compost",
"Sphagnum peat",
"Wood ash",
"Vermiculite"
]
},
{
"n": 25,
"stem": "Climate change is affecting the agriculture and food production across the world and Bhutan is not an exception. A recent study has clearly spelt out the threat of climate change in Bhutan. What was the finding of the study?",
"opts": [
"Southern belts receive more rainfall comparing to other regions.",
"Bhutan’s agro-ecological zones have changed comparing to other countries.",
"Bhutan’s glacial lakes are melting faster than those in western Himalayas.",
"Volume of Bhutan’s rivers in winter are decreasing every year."
]
},
{
"n": 26,
"stem": "The Chi-Square or Goodness of Fit test determines whether there is an association between categorical variables. Researchers accept the hypothesis if the calculated value of Chi-Square is",
"opts": [
"less than 0.05",
"more than 0.05",
"more than 5.0",
"less than 5.0"
]
},
{
"n": 27,
"stem": "Which of the following phases is NOT part of TCA (Tricarboxylic Acid Cycle)?",
"opts": [
"Citrate is converted to isocitrate.",
"Hydrogen is converted to H+ Ions.",
"Isocitrate is oxidized to alpha-ketoglutarate.",
"Malate is converted into oxaloacetate."
]
},
{
"n": 28,
"stem": "The theory which believes that the innermost cortical cells of the root absorb water from the outer side and pump the same into xylem channels was put forward by",
"opts": [
"Robert Brown",
"Gregor Mendel",
"Charles Darwin",
"J.C Bose"
]
},
{
"n": 29,
"stem": "Which of the following is TURE according to 19th century Engel’s law?",
"opts": [
"As household income increases, the percentage of that income spent on food increases on a relative basis.",
"As household income increases, the percentage of that income spent on food remains constant on a relative basis.",
"As household income increases, the percentage of that income spent on food declines on a relative basis.",
"As household income increases, the percentage of that income spent on food changes on a relative basis."
]
},
{
"n": 30,
"stem": "Which one of the following is NOT a criteria while categorizing the nutrient essentiality to plants?",
"opts": [
"Complete or partial lack of the element in question must make normal plant growth impossible.",
"The element in question should be always in dehydrated form.",
"Deficiency symptoms must be reversible by addition of the element in question.",
"The element must play specific role in plant metabolic symptom."
]
}
]
"""
FIX = {29: {"stem": "Which of the following is TRUE according to 19th century Engel's law?"},
       30: {"opts": ["Complete or partial lack of the element in question must make normal plant growth impossible.",
                     "The element in question should be always in dehydrated form.",
                     "Deficiency symptoms must be reversible by addition of the element in question.",
                     "The element must play specific role in plant metabolism."]}}
KEY = {
    1: ("c", "Atterberg limits are the liquid limit, plastic limit and shrinkage limit of a soil; there is no 'sedimentary limit'."),
    2: ("b", "DRIS was developed by J.M. Beaufils (1973) to interpret leaf analysis from nutrient ratios."),
    3: ("a", "Runners, suckers and corms are specialised vegetative organs; seeds are sexual propagation."),
    5: ("d", "Apple was the main fruit promoted as a cash crop when modern fruit growing began under the Third King in the 1960s; kiwi and avocado came much later."),
    7: ("b", "Inbreeding depression: reduced vigour and fertility from mating between related individuals."),
    11: ("b", "Black pepper is the 'king of spices' and small cardamom the 'queen of spices'."),
    12: ("d", "Protected cultivation (greenhouse, polyhouse) regulates temperature, light, humidity and other factors for the crop."),
    13: ("c", "Avocado maturity is judged by oil/ dry-matter content, not shape; melon slip (abscission), heat units for pea and colour for tomato are standard indices."),
    14: ("a", "Apple, citrus (mandarin) and potato are Bhutan's main horticultural exports; kiwi is not a major export crop."),
    16: ("b", "Bhutan's apples and mandarins are exported mainly to India and Bangladesh."),
    19: ("c", "Gametangial copulation (fusion of whole gametangia) is a mode of sexual reproduction in fungi, e.g. Zygomycetes."),
    20: ("d", "The USDA soil textural triangle has 12 textural classes."),
    21: ("a", "The disaster management cycle: mitigation, preparedness, response, recovery."),
    22: ("c", "Kubota tractors have diesel engines, which are compression-ignition (CI) engines."),
    23: ("b", "A water budget accounts for the rates of water movement and the change in water storage in the atmosphere, land surface and subsurface."),
    24: ("d", "Vermiculite is an inorganic (mineral) amendment; compost, sphagnum peat and wood ash are listed as organic amendments."),
    27: ("b", "'Hydrogen converted to H+ ions' is not a step of the TCA cycle; the other three are TCA reactions."),
    28: ("d", "J.C. Bose proposed the pulsation theory: inner cortical cells pump water into the xylem."),
    29: ("c", "Engel's law: as income rises, the share of income spent on food falls (even if the amount spent rises)."),
    30: ("b", "Arnon's criteria of essentiality do not include any 'dehydrated form' of the element."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Citrus canker, which causes raised corky lesions on leaves, twigs and fruit, is caused by a", ["bacterium (Xanthomonas citri)", "fungus (Venturia inaequalis)", "virus (citrus tristeza virus)", "nematode (Meloidogyne incognita)"], "a",
            "Citrus canker is a bacterial disease caused by Xanthomonas citri; Venturia causes apple scab and tristeza is a different virus disease."),
    new_mcq(2, T, "Black walnut releases juglone, which stops tomatoes and other plants growing near it. This is an example of", ["allelopathy", "apomixis", "parthenocarpy", "phototropism"], "a",
            "Allelopathy is the effect of chemicals released by one plant on the germination and growth of others."),
    new_mcq(3, T, "Which of the following is NOT a soil and water conservation practice?", ["Flood irrigation of sloping land", "Contour bunding", "Mulching", "Terracing"], "a",
            "Flooding sloping land causes runoff and erosion; bunds, mulch and terraces conserve soil and water."),
    new_mcq(4, T, "Bitter pit of apple, with sunken brown spots in the flesh, is a disorder associated with deficiency of", ["calcium", "nitrogen", "iron", "sulphur"], "a",
            "Bitter pit is a calcium-related physiological disorder of apple fruit."),
    new_mcq(5, T, "Which of the following vegetables has the highest rate of respiration and so the shortest shelf life?", ["Asparagus", "Onion", "Potato", "Pumpkin"], "a",
            "Asparagus has a very high respiration rate; onion, potato and pumpkin respire slowly and store well."),
    new_mcq(6, T, "Floriculture is the branch of horticulture that deals with", ["flowers and ornamental plants", "fruit crops", "vegetable crops", "plantation crops"], "a",
            "Floriculture covers flowers and ornamentals; pomology is fruits and olericulture is vegetables."),
    new_mcq(7, T, "Which of the following crop-pathogen pairs is correctly matched?", ["Fire blight of pear: Erwinia amylovora", "Apple scab: Phytophthora infestans", "Late blight of potato: Venturia inaequalis", "Grey mould of strawberry: Xanthomonas citri"], "a",
            "Fire blight is caused by Erwinia amylovora; apple scab is Venturia inaequalis, late blight is Phytophthora infestans and grey mould is Botrytis cinerea."),
    new_mcq(8, T, "Which greenhouse gas is released mainly from flooded rice fields and the digestion of ruminant livestock?", ["Methane", "Nitrous oxide", "Ozone", "Sulphur dioxide"], "a",
            "Methane comes from anaerobic decomposition in flooded fields and enteric fermentation in ruminants."),
    new_mcq(9, T, "In a chi-square test, the null hypothesis is rejected at the 5% level of significance when the calculated chi-square value is", ["greater than the table (critical) value", "less than the table (critical) value", "equal to zero", "less than 0.05"], "a",
            "If the calculated chi-square exceeds the critical value at the chosen level, the difference is significant and the null hypothesis is rejected."),
    saq(2, T, "Write the specific role of the following plant nutrients:\na) Nitrogen (1 mark)\nb) Phosphorus (1 mark)\nc) Potassium (1 mark)\nd) Boron (1 mark)\ne) Copper (1 mark)",
        [("a) Nitrogen: part of amino acids, proteins, nucleic acids and chlorophyll; promotes vegetative (leaf and shoot) growth", 1),
         ("b) Phosphorus: part of ATP, nucleic acids and phospholipids; energy transfer; root development, flowering, fruit and seed formation", 1),
         ("c) Potassium: enzyme activation, opening and closing of stomata (water balance), carbohydrate translocation; improves fruit quality and disease/ drought resistance", 1),
         ("d) Boron: cell wall formation and cell division, pollen germination and pollen tube growth, fruit set, sugar translocation", 1),
         ("e) Copper: part of enzymes (e.g. polyphenol oxidase, plastocyanin) in photosynthesis and respiration; lignin formation", 1)],
        "a) Nitrogen: a constituent of amino acids, proteins, enzymes, nucleic acids and chlorophyll; it promotes vigorous vegetative growth and dark green leaves.\n"
        "b) Phosphorus: a constituent of ATP (energy transfer), nucleic acids and phospholipids; it promotes root development, early maturity, flowering, fruit and seed formation.\n"
        "c) Potassium: activates many enzymes, controls the opening and closing of stomata and so the water balance, helps translocation of sugars and starch, and improves fruit size, colour and quality and resistance to drought, frost and disease.\n"
        "d) Boron: needed for cell wall formation and cell division in growing points, pollen germination and pollen tube growth (fruit set), and sugar translocation; deficiency causes e.g. hollow stem and browning in cauliflower and cracked fruit.\n"
        "e) Copper: a component of enzymes such as polyphenol oxidase and plastocyanin, so it works in photosynthesis and respiration; it also helps lignin formation and protein metabolism."),
    saq(3, T, "Farmers use mulching for a number of benefits without considering the associated demerits. List down five demerits of mulching. (5 marks)",
        [("Any five, 1 mark each: cost of material and labour; organic mulch can harbour pests, rodents, slugs and diseases; plastic mulch pollution/ disposal problem; may delay soil warming in spring (organic) or overheat soil/ scorch (plastic); nitrogen immobilisation by fresh straw/ sawdust; fire hazard; weed seeds in mulch material; excess moisture/ waterlogging and rot; difficult to apply irrigation/ fertiliser; mulch may be blown away", 5)],
        "(1) Cost: buying mulch material (especially plastic film) and laying it adds to labour and cost. (2) Pests and diseases: organic mulch gives shelter to rodents, slugs, termites, cutworms and disease organisms; it may be a source of weed seeds. (3) Nitrogen immobilisation: fresh straw, sawdust or wood chips with a high C:N ratio lock up soil nitrogen while they decompose, causing yellowing of crops. (4) Temperature effects: thick organic mulch keeps the soil cold and delays growth in spring; black plastic can overheat the soil and scorch young plants. (5) Excess moisture: in wet weather mulch keeps the soil too wet, causing waterlogging, root and collar rot. (6) Plastic mulch causes pollution and disposal problems and makes top-dressing fertiliser and irrigation more difficult; dry mulch is also a fire hazard and can be blown away by wind."),
    saq(4, T, "Briefly describe five cultural methods of controlling weeds. (5 marks)",
        [("Any five, 1 mark each with a short description: crop rotation; proper seedbed preparation/ tillage (stale seedbed, summer ploughing); high seed rate/ close spacing and competitive varieties; timely sowing and gap filling; mulching; intercropping/ cover crops/ smother crops; proper fertiliser placement and water management (e.g. flooding in rice); clean seed and clean implements, manure free of weed seed; hand weeding/ hoeing", 5)],
        "(1) Crop rotation: changing crops breaks the association of weeds with one crop and their life cycle. (2) Good land preparation: summer ploughing exposes roots of perennial weeds; the stale seedbed technique lets weeds germinate and then destroys them before sowing. (3) Competitive crop stand: timely sowing, the right seed rate, close spacing and vigorous varieties let the crop cover the ground quickly and shade out weeds. (4) Mulching: straw or plastic mulch blocks light and stops weed seeds germinating. (5) Intercropping, cover crops and smother crops (e.g. cowpea, buckwheat) cover the soil and suppress weeds. Others: placing fertiliser near the crop rather than broadcasting it, proper irrigation and drainage (e.g. flooding in rice), using clean, weed-free seed, well-rotted manure and clean implements, and timely hand weeding and hoeing."),
]
C1 = """CASE I
"When we place such a mandate on our youth, we have to be, first of all, clear about precisely what we expect. Secondly, the task that we give them should be timeless and of such national importance that it will inspire and motivate them. And finally, what we ask of them must be pragmatic and achievable given the limitations of the current situation.
"For example, Bhutan has abundant water resources compared with most of the countries in the world. Yet, there is no water in many places where it is needed, leaving large tracts of productive land fallow. Water is also a cause of conflict between communities and a predicament for rural and urban settlements alike. Our food import in the past year was over Nu. 7 billion while about 78,000 acres of arable land remained fallow.
"An estimated half of the Bhutanese population is engaged in the agriculture sector. If with a well-designed programme, our youth were engaged in building a robust water management infrastructure, it would be of long term benefit to the country. While global conflicts and wars will be fought over access to water, if we can solve this problem once and for all in Bhutan, it will be a truly noble accomplishment. This would also ensure food security, an essential aspect of our overall national goal of self-reliance. What the youth of Bhutan achieves over a year or two during the COVID-19 pandemic, will remain as a mark of triumph - an invaluable asset and a lasting legacy for future generations." (His Majesty The King)"""
C2 = """CASE II
Covid-19 triggers increased agricultural activities - As businesses in the service sector plummeted in Covid-19's wake, Bhutanese are turning to agriculture again. The country is more focused than ever on the security of the food supply chain that many laid-off workers now want to keep farming even if the current situation improves. (excerpt from Kuensel)"""
Q += case("horti2020", 1, T, C1, items=[
    ("1. Write a brief strategy for employing youths in water management in agriculture sector.", 15,
     [("Identify needs and projects: survey of fallow land and water sources; prioritise irrigation, water harvesting, drip/ sprinkler schemes, spring-shed protection", 3),
      ("Organise youth: groups/ cooperatives or a national service programme (e.g. with De-Suung), with clear tasks, stipend/ wages and timelines", 3),
      ("Skills: technical training (survey, pipe laying, masonry, drip/ sprinkler and pump installation, maintenance) with engineers and extension staff", 3),
      ("Resources and support: funding, materials, machinery, credit, land leasing so youths can farm the irrigated land", 3),
      ("Sustainability: water user associations, operation and maintenance by youth enterprises/ service providers, monitoring and evaluation", 3)],
     "Strategy: (1) Assess and plan - map fallow land, water sources and failed irrigation schemes with the dzongkhags and gewogs, and prioritise projects such as renovating irrigation channels, pipe irrigation, water harvesting ponds and tanks, drip and sprinkler schemes, and protection of springs and watersheds. (2) Organise the youth - recruit unemployed and laid-off youth into groups, cooperatives or a national service programme with clear tasks, timelines, stipends or wages and supervision by engineers. (3) Build skills - short technical courses in surveying, channel and pipe construction, masonry, installation of drip, sprinkler and solar pumps, and operation and maintenance; on-the-job training. (4) Provide resources - funds, materials, machinery and tools; low-interest credit and leased fallow land so that youths can also farm the newly irrigated land commercially. (5) Make it sustainable - form water user associations, let trained youth start water-service businesses (installation, repair), and monitor and evaluate the programme so it gives long-term jobs and lasting infrastructure."),
    ("2. Briefly explain how water security contributes to national food security.", 15,
     [("Water security = reliable access to enough water of acceptable quality for people, farming and ecosystems", 2),
      ("Availability: irrigation raises yield and cropping intensity (two or more crops a year), brings fallow/ dry land back into use, protects against drought", 5),
      ("Stability and access: less dependence on erratic monsoon, steady production and prices, farm income and less import dependence (self-reliance)", 4),
      ("Utilisation and other links: clean water for food safety, nutrition and health, livestock, fish, processing; diversification to high-value horticulture", 4)],
     "Water security means reliable access to enough water of acceptable quality for people, agriculture and ecosystems, with protection from water-related disasters. Food security has four pillars - availability, access, utilisation and stability - and water supports each. Availability: assured irrigation raises yields, allows two or more crops a year, and brings fallow and dry land back into production; much land in Bhutan lies fallow mainly for lack of water. Stability: irrigation reduces dependence on erratic monsoon rain and protects crops from drought, so production and prices are steadier from year to year. Access: higher and steadier production raises farm incomes and reduces the need for food imports (Nu 7 billion in the speech), supporting self-reliance. Utilisation: safe water is needed for drinking, cooking, hygiene and food processing, so food is used well for good nutrition and health; water also supports livestock, fish and high-value horticulture, diversifying diets and incomes."),
    ("3. Develop a brief project concept on water management for enhancing agriculture production.", 20,
     [("Title, background and problem statement (fallow land, water shortage, food imports) and rationale", 4),
      ("Goal and specific objectives (e.g. irrigate X acres, revive fallow land, increase production and income)", 3),
      ("Project area, beneficiaries and main activities (source protection, channel/ pipe irrigation, water harvesting, drip/ sprinkler, training, water user groups)", 5),
      ("Implementation plan: timeline, institutional arrangement/ partners, budget and funding source", 4),
      ("Expected outputs/ outcomes, monitoring and evaluation, sustainability and risks", 4)],
     "Title: Assured Irrigation for Reviving Fallow Land in a Gewog. Background and problem: farmers leave land fallow because irrigation channels are damaged and water sources are drying, while the country spends billions on food imports. Goal: improve food security and farm incomes through better water management. Objectives: (1) provide assured irrigation to about 100 acres of fallow and dry land; (2) raise vegetable and fruit production by 30% within three years; (3) train 50 youths and farmers in water management. Location and beneficiaries: selected chiwogs of one gewog; about 150 households and youth groups. Activities: survey and design; protection and recharge of springs and watersheds; renovation of channels and laying of HDPE pipes; water-harvesting ponds and storage tanks; drip and sprinkler systems for vegetables and orchards; formation and training of a water user association; training on crop planning and water-saving practices. Implementation: two to three years; led by the dzongkhag agriculture and engineering sectors with the gewog, youth groups and the water user association; budget for materials, labour, training and monitoring from government and donors, with community contribution in labour. Outputs and outcomes: channels and pipes built, area irrigated, fallow land revived, production and income increased, youth employed. Monitoring and evaluation: baseline survey, quarterly progress reports, end-of-project evaluation. Sustainability and risks: user fees for maintenance, the association's operation and maintenance plan; risks such as landslides, water disputes and wildlife damage managed by design, agreements and fencing."),
])
Q += case("horti2020", 2, T, C2, items=[
    ("1. Market is always an issue for local agriculture produces even in the wake of Covid-19. How will you solve such issues in future?", 10,
     [("Market information and planning: production planned to demand, crop calendars, price information systems", 2),
      ("Market infrastructure: collection centres, cold storage, packhouses, roads and transport, farm shops/ weekend markets", 3),
      ("Institutional links: cooperatives/ farmer groups, contract farming, buy-back schemes, institutional buyers (schools, hospitals, armed forces), import substitution", 3),
      ("Value addition, quality and grading, branding, e-commerce/ online marketing, export promotion", 2)],
     "Marketing problems can be solved by: (1) market-led production - planning what, when and how much to grow according to demand, with crop calendars and a market price information system shared by mobile phone; (2) market infrastructure - aggregation and collection centres, cold storage and packhouses, better farm roads and transport, and farmers' markets and outlets in towns; (3) organising farmers into groups and cooperatives to aggregate produce and bargain better, with contract farming and buy-back arrangements, and linking them to institutional buyers such as schools, hospitals and the armed forces to replace imports; (4) value addition and quality - grading, proper packaging, processing of surplus into juice, pickles and dried products, and branding (e.g. organic, 'Made in Bhutan'); (5) e-commerce and online marketing, and promoting exports of high-value crops."),
    ("2. The soaring price of vegetables is widely discussed in social media. What is your stand on this? Is it possible to control price hikes for vegetables in the market? What would be your recommendations?", 15,
     [("Stand with reasons: causes - seasonal/ off-season shortage, import dependence and border restrictions, transport cost, middlemen, small volumes, wildlife and weather losses", 4),
      ("Possible to control/ reduce, but not fully (market forces, seasonality)", 2),
      ("Recommendations on supply: year-round and off-season production (protected cultivation, irrigation), commercial farming and youth groups, storage and post-harvest handling", 5),
      ("Recommendations on market: price monitoring and fair-price measures, direct farmer-to-consumer outlets, cutting middlemen, transport support, market information", 4)],
     "Stand: high vegetable prices hurt consumers, but they reflect real causes - Bhutan depends on imports in the off-season, imports were disrupted during Covid-19, production is small and scattered, transport costs are high, there are many middlemen, and wildlife, weather and post-harvest losses reduce supply; fair prices also motivate farmers. It is possible to reduce and stabilise prices, but not to control them completely, because prices follow supply and demand and seasons. Recommendations: (1) raise domestic supply all year - protected cultivation (polyhouses, tunnels) for off-season vegetables, assured irrigation, commercial farming by youth and farmer groups, and planned production across regions with different seasons (south in winter, north in summer); (2) cut losses - better post-harvest handling, cold storage and processing of surplus; (3) improve markets - direct sales from farmers to consumers, farmers' markets, cooperatives and online sales to cut middlemen; transport support; (4) price monitoring by the authorities with action against hoarding and unfair pricing, and buffer stocks or temporary fair-price outlets during shortages; (5) a market information system so farmers and traders know prices and demand."),
    ("3. \"Urban Agriculture Flops as winter sets in.\" This is the recent headline in one of Kuensel's news coverage. As a technical person, do you think it is possible to do farming in high altitude areas during winter? What are the challenges and the associated opportunities? What could be the possible interventions you would recommend?", 15,
     [("View: possible with protected cultivation and suitable crops (cold-tolerant leafy vegetables, root crops)", 3),
      ("Challenges: low temperature/ frost, short days and low light, frozen soil, water shortage/ frozen pipes, high cost of structures and heating, lack of skills", 4),
      ("Opportunities: high off-season prices, fewer pests, import substitution, year-round jobs and income", 4),
      ("Interventions: greenhouses/ polyhouses/ low tunnels, mulching, cold-hardy varieties, hydroponics, water storage/ insulation, training and subsidy, solar/ passive heating", 4)],
     "Yes, it is possible, but not with open-field methods. In winter at high altitude the challenges are very low temperatures and frost, frozen soil, short days and low light, scarce or frozen water supplies, the high cost of greenhouses and heating, and lack of technical skills; this is why open urban farms failed. The opportunities are large: winter vegetables fetch high off-season prices, there are fewer pests and diseases in the cold, local production replaces imports, and farmers and youth get year-round work and income. Interventions: (1) protected cultivation - polyhouses, greenhouses with double plastic or passive solar design, low tunnels and cold frames; (2) cold-tolerant crops and varieties - spinach, lettuce, mustard greens, coriander, radish, carrot, onion, garlic and microgreens; (3) mulching (plastic or straw) and raised beds to keep the soil warm; (4) water management - storage tanks, insulated or buried pipes and drip irrigation inside structures; (5) hydroponic or vertical systems indoors; (6) training, subsidies and credit for structures, and links to markets."),
    ("4. Define sustainable agriculture. Do you think farming is a sustainable source of livelihood? Write in brief the advantages of sustainable agriculture for sustainable livelihood.", 10,
     [("Definition: farming that meets present food and fibre needs profitably without harming the environment or the ability of future generations to meet theirs (economic, environmental, social)", 3),
      ("View on farming as a sustainable livelihood, with reasons/ conditions", 2),
      ("Advantages: conserves soil, water and biodiversity; lower input costs; stable and diverse income; better health and nutrition; resilience to climate change; social and community benefits", 5)],
     "Sustainable agriculture is farming that meets today's needs for food, fibre and income in a way that is economically profitable, environmentally sound and socially fair, without reducing the ability of future generations to meet their own needs - for example through crop rotation, integrated nutrient and pest management, soil and water conservation and agroforestry. Farming can be a sustainable livelihood when it is managed as a business, is profitable and protects its natural base; poorly managed farming that degrades soil and water is not. Advantages for livelihoods: (1) it conserves soil fertility, water and biodiversity, so the land keeps producing; (2) it lowers costs by using on-farm resources such as compost and less chemical input; (3) diverse crops and livestock give a stable income and spread risk; (4) safer food and diverse diets improve health and nutrition; (5) healthier soils and diverse systems are more resilient to drought, floods and climate change; (6) it strengthens rural communities, creates local jobs and keeps young people in farming."),
])
PATTERN = STANDARD
