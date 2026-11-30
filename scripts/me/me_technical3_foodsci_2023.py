"""ME Technical Paper III (Subject Specialisation Paper), Food Science, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Same layout as the 2025 Food Science paper (the latest): 30 MCQs, five short answers x 4, two 50-mark cases (answer one).
Fixed: MCQ 27 listed 'Freezing' twice (option d is now 'Retort sterilisation'); MCQ 30 stem had stray words ('increases tenderness').
Replaced by a new MCQ (marked new): 12 (lactic acid bacteria and Leuconostoc are both correct).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food Science): BCSE 2023, batch 1"
GROUP_TAG = "foodsci2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
ADDS_TO_PAPER = True  # 2025 is the latest Food Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Food Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food Science"

MCQ = r"""[
{
"n": 1,
"stem": "The primary function of an anti-oxidant is",
"opts": [
"to prevent absorption of moisture.",
"to inhibit growth of microbes.",
"retard rancidity in food and prevents browning in food by limiting the accessibility of oxygen.",
"to stabilize an emulsion."
]
},
{
"n": 2,
"stem": "Which of the following is NOT a food preservative?",
"opts": [
"Potassium metabisulphite",
"Sodium Benzoate",
"Sodium Chloride",
"Pectin"
]
},
{
"n": 3,
"stem": "Which of the following is a biological leavening agent used in baking?",
"opts": [
"Rhizopus",
"Lactic Acid Bacteria",
"Yeast",
"Baking Powder"
]
},
{
"n": 4,
"stem": "The acronym HACCP stands for",
"opts": [
"Health Assessment and Critical Control Point",
"Hazard Analysis and Critical Control Point",
"Hazard Assessment and Critical Control Point",
"Health Analysis and Critical Control Point"
]
},
{
"n": 5,
"stem": "Deficiency which results in a condition known as Beriberi which was suspected to be the cause of death for 2 school children in Samdrup Jongkhar:",
"opts": [
"Thiamin",
"Riboflavin",
"Niacin",
"Folate"
]
},
{
"n": 6,
"stem": "Coagulation of this component of milk is the basis of cheese making resulting in insoluble network of non-degradable structure that makes up the body of the cheese.",
"opts": [
"Whey",
"Lactose",
"Casein",
"Carotene"
]
},
{
"n": 7,
"stem": "Storage of food materials at reduced atmospheric pressure is called as storage.",
"opts": [
"controlled atmospheric",
"modified atmospheric",
"hypobaric",
"None of the above"
]
},
{
"n": 8,
"stem": "____________________is a bacteria which causes food poisoning especially in low acid canned food which are not processing using correct time, pressure and temperature combination.",
"opts": [
"Salmonella",
"Campylobacter",
"Clostridium Botulinum",
"Lactobacillus"
]
},
{
"n": 9,
"stem": "The enzyme responsible for enzymatic browning of cut apples and potato when exposed to air is",
"opts": [
"Polyphenol oxidase",
"Amylase",
"Lipoxygenase",
"Chlorophyllase"
]
},
{
"n": 10,
"stem": "Which one of the following is a characteristic of unsaturated fatty acid?",
"opts": [
"They have double bonds in their chemical structure",
"They have low melting point compared to saturated fatty acid",
"Mostly liquid state at room temperature.",
"All of the above"
]
},
{
"n": 11,
"stem": "Which one of the following is an inert gas which is used to prevent oxidation in packaged chip?",
"opts": [
"Neon",
"Nitrogen",
"Carbon dioxide",
"Ammonia"
]
},
{
"n": 12,
"stem": "Sauerkraut is sour fermented cabbage. Fermentation in sauerkraut is due to",
"opts": [
"Yeast",
"Lactic Acid Bacteria",
"Leuconostoc",
"Propionibacterium"
]
},
{
"n": 13,
"stem": "This chemical reaction between amino acid and reducing sugar resulting in a non-enzymatic browning and distinct flavor development in baked and fried food is .",
"opts": [
"Caramelization",
"Maillard reaction",
"Pyrolysis",
"Roasting"
]
},
{
"n": 14,
"stem": "This process transforms vegetable oil into trans fat which gives the same desired characteristic of butter with longer shelf life at a cheaper price:",
"opts": [
"Oxidation",
"Hydrogenation",
"Winterization",
"Neutralization"
]
},
{
"n": 15,
"stem": "The water activity of pure water is equal to",
"opts": [
"0.1",
"10",
"100",
"1"
]
},
{
"n": 16,
"stem": "Vinegar is a sour mixture of an organic acid and water. The organic acid is:",
"opts": [
"Citric acid",
"Acetic acid",
"Malic acid",
"Lactic acid"
]
},
{
"n": 17,
"stem": "Which of the following is a naturally occurring coloring pigment responsible for the yellow color in turmeric?",
"opts": [
"Anthocyanin",
"Carmine",
"Curcumin",
"Carotene"
]
},
{
"n": 18,
"stem": "Which of the following is not an example of fortification?",
"opts": [
"Iodine in salt",
"Vitamin D in milk",
"Artificial sugar in beverages",
"Vitamin B in grains"
]
},
{
"n": 19,
"stem": "Micro-organism that easily grow & tolerate high temperature are known as",
"opts": [
"Thermophiles",
"Mesophiles",
"Osmophiles",
"Halophiles"
]
},
{
"n": 20,
"stem": "Iodine test is used to detect as an adulterant in milk and milk products:",
"opts": [
"Formaldehyde",
"Sodium Bicarbonate",
"Starch",
"Water"
]
},
{
"n": 21,
"stem": "Which of the following is a non-climacteric fruit?",
"opts": [
"Papaya",
"Apple",
"Banana",
"Grape"
]
},
{
"n": 22,
"stem": "Which of the following is a gas used for artificial ripening of fruits?",
"opts": [
"Ethylene",
"Oxygen",
"Nitrogen",
"Carbon dioxide"
]
},
{
"n": 23,
"stem": "What happens when starch is heated with water?",
"opts": [
"Gelatinization",
"Denaturation",
"Caramelization",
"Maillard Reaction"
]
},
{
"n": 24,
"stem": "Which of the following is vitamin is most commonly used to control enzymatic browning in fruits?",
"opts": [
"Vitamin A",
"Vitamin D",
"Vitamin C",
"Vitamin K"
]
},
{
"n": 25,
"stem": "The process used for preparation of malt from cereal and legume is",
"opts": [
"Roasting",
"Parboiling",
"Controlled germination",
"Soaking and drying"
]
},
{
"n": 26,
"stem": "In which of the following foods is solanine considered a toxin?",
"opts": [
"Potato",
"Tomato",
"Coffee",
"Tea"
]
},
{
"n": 27,
"stem": "A food preservation method that does not completely destroys the microorganism in food is",
"opts": [
"Pressure Canning",
"Freezing",
"Irradiation",
"Freezing"
]
},
{
"n": 28,
"stem": "The measure of number of hydrogen and hydroxide ions in a food system is known as measuring the_____________ of the food.",
"opts": [
"Water activity",
"brix",
"pH",
"Sodium concentration"
]
},
{
"n": 29,
"stem": "________________ is an alternative name for baking soda.",
"opts": [
"Sodium bicarbonate",
"Aspartame",
"Potassium Bitartrate",
"Calcium carbonate"
]
},
{
"n": 30,
"stem": "The protein in meat that is primarily responsible for meat color is _____ increases tenderness.",
"opts": [
"Myosin",
"Hemoglobin",
"Myoglobin",
"Actin"
]
}
]"""
FIX = {7: {"stem": "Storage of food materials at reduced atmospheric pressure is called ______ storage."},
       27: {"stem": "A food preservation method that does not completely destroy the microorganisms in food is", "opts": ["Pressure canning", "Freezing", "Irradiation", "Retort sterilisation"]},
       30: {"stem": "The protein in meat that is primarily responsible for meat colour is"}}
KEY = {
    1: ("c", "Antioxidants retard rancidity and browning by limiting oxidation."), 2: ("d", "Pectin is a gelling agent, not a preservative."),
    3: ("c", "Yeast produces CO₂ to leaven bread."), 4: ("b", "Hazard Analysis and Critical Control Point."), 5: ("a", "Beriberi is thiamine (vitamin B1) deficiency."),
    6: ("c", "Casein coagulates (with rennet/ acid) to form the curd."), 7: ("c", "Hypobaric storage."), 8: ("c", "Clostridium botulinum."),
    9: ("a", "Polyphenol oxidase."), 10: ("d", "Unsaturated fatty acids have double bonds, lower melting points and are mostly liquid."),
    11: ("b", "Nitrogen flushing prevents oxidation."), 13: ("b", "Maillard reaction."), 14: ("b", "Partial hydrogenation produces trans fats."),
    15: ("d", "aw of pure water = 1."), 16: ("b", "Acetic acid."), 17: ("c", "Curcumin."), 18: ("c", "Adding artificial sweetener is not fortification."),
    19: ("a", "Thermophiles."), 20: ("c", "Iodine turns blue-black with added starch."), 21: ("d", "Grapes are non-climacteric."), 22: ("a", "Ethylene."),
    23: ("a", "Starch gelatinises when heated with water."), 24: ("c", "Vitamin C (ascorbic acid) prevents enzymatic browning."),
    25: ("c", "Malting is controlled germination (then drying)."), 26: ("a", "Solanine accumulates in green or sprouted potatoes."),
    27: ("b", "Freezing stops growth but does not kill all microorganisms."), 28: ("c", "pH."), 29: ("a", "Sodium bicarbonate."), 30: ("c", "Myoglobin."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Fermentation of cabbage into sauerkraut and kimchi is carried out mainly by", ["moulds", "lactic acid bacteria", "acetic acid bacteria", "Bacillus spores"], "b",
            "Lactic acid bacteria (Leuconostoc, then Lactobacillus) produce the acid."),
    saq(1, T, """a) Define blanching. (2 marks)
b) Give 2 advantages of blanching. (2 marks)""",
        [("a) Brief heat treatment of vegetables/ fruits in hot water or steam (e.g. 70-100 °C for 1-10 min) followed by rapid cooling, before freezing, drying or canning", 2),
         ("b) Any two: inactivates enzymes (peroxidase, PPO) preventing off-flavours/ browning; reduces microbial load; removes air/ shrinks for filling; sets colour; softens; removes surface dirt/ pesticide", 2)],
        """a) Blanching is a short heat treatment of fruits or vegetables in hot water or steam (about 70-100 °C for 1-10 minutes, depending on the product) followed by rapid cooling, usually done before freezing, drying or canning.
b) It inactivates enzymes such as peroxidase and polyphenol oxidase that cause off-flavours, colour and texture loss during storage; and it reduces surface microorganisms, expels air from tissues, brightens colour and softens the product for easier filling.""", marks=4),
    saq(2, T, "Explain the 2 key differences between conventional dehydration and freeze dehydration. (2+2 = 4 marks)",
        [("Principle: conventional removes water by evaporation with heated air at atmospheric pressure; freeze drying freezes then removes ice by sublimation under vacuum", 2),
         ("Quality/ cost: freeze drying - low temperature preserves flavour, colour, nutrients, shape, rapid rehydration, porous; but expensive and slow; conventional - cheaper but shrinkage, browning, nutrient loss", 2)],
        "1. Principle: conventional (hot-air) dehydration removes water by evaporation using heated air at atmospheric pressure, whereas freeze dehydration first freezes the product and then removes the ice directly as vapour by sublimation under vacuum. 2. Product quality and cost: freeze drying works at low temperatures, so it keeps flavour, colour, nutrients and shape, and gives a porous product that rehydrates quickly, but it is slow and expensive; conventional drying is cheaper and faster but causes shrinkage, case hardening, browning and greater nutrient loss.", marks=4),
    saq(3, T, """List down 1 ingredient and 1 process parameter in canning of tuna in brine which prolongs the shelf life of the canned food.
a) Ingredient (2 marks)
b) Process parameter (2 marks)""",
        [("a) Salt (brine) - lowers water activity/ microbial growth and adds flavour (or brine as heat-transfer medium)", 2), ("b) Retort sterilisation time-temperature (e.g. 116-121 °C to F0 ≥ 3 min) - destroys C. botulinum spores (or hermetic seaming/ vacuum/ exhausting)", 2)],
        """a) Salt in the brine - it lowers water activity, inhibits microbial growth and improves flavour, and the brine helps uniform heat transfer.
b) The thermal process (retorting) time and temperature - e.g. about 116-121 °C for the time needed to reach a lethality F0 of at least 3 minutes - which destroys Clostridium botulinum spores and makes the can commercially sterile; correct exhausting and hermetic double seaming also prevent recontamination.""", marks=4),
    saq(4, T, """a) What are the most probable bacteria or its spore that is most likely to survive in the anaerobic condition in the cans? (2 marks)
b) How does acid nature of the food affect the retorting temperature with respect to prevention of this particular bacteria? (2 marks)""",
        [("a) Clostridium botulinum (spores) - anaerobic, heat-resistant spore former, produces botulinum toxin", 2),
         ("b) C. botulinum cannot grow below pH 4.6: high-acid foods (pH ≤ 4.6) need only ~100 °C (boiling/ pasteurisation); low-acid foods (pH > 4.6, e.g. tuna, meat, vegetables) need pressure retorting at ~121 °C (F0 ≥ 3)", 2)],
        """a) Clostridium botulinum - an anaerobic, heat-resistant spore-forming bacterium whose spores can survive inadequate processing and produce the deadly botulinum toxin in low-acid canned foods.
b) C. botulinum cannot grow or produce toxin below pH 4.6. High-acid foods (pH 4.6 or less, e.g. fruits, pickles) can be safely processed at about 100 °C (boiling water). Low-acid foods (pH above 4.6, e.g. tuna, meat, most vegetables) must be retorted under pressure at about 121 °C long enough to destroy the spores (a 12-D process, F0 of at least 3 minutes).""", marks=4),
    saq(5, T, "Explain why commercial ready to drink milk without addition of any preservative have a longer shelf life as compared to fresh pasteurized milk bottled at home. (4 marks)",
        [("UHT (135-150 °C for 2-5 s) sterilises milk killing spores vs home pasteurisation (63 °C 30 min/ 72 °C 15 s) leaves heat-resistant bacteria and spores", 2),
         ("Aseptic packaging in sterile, multilayer (Tetra Pak) light- and oxygen-barrier packs, hermetically sealed, vs home bottles recontaminated; hygiene/ homogenisation/ quality control", 2)],
        "Commercial ready-to-drink milk is UHT-treated (about 135-150 °C for 2-5 seconds), which destroys all microorganisms including spores, making it commercially sterile; it is then filled aseptically into sterile, hermetically sealed multilayer cartons (e.g. Tetra Pak) that block light, oxygen and recontamination, so it keeps for months at room temperature without preservatives. Home-pasteurised milk is heated only to about 63-72 °C, which kills pathogens but leaves heat-resistant spoilage bacteria and spores, and it is bottled in non-sterile containers where recontamination occurs, so it lasts only a few days even in the refrigerator.", marks=4),
]
C1 = """CASE I
Knowledge of food components and the processing parameters is critical in food processing and value addition. Both the process and ingredient have specific functions which affect the quality of food and safety of the consumer. This information is critical in prototype development, formulation and marketing of the product."""
C2 = """CASE II
Food packaging is an integral part of food processing. Compatible packaging material adds numerous values to the finished product."""
Q += case("foodsci2023", 1, T, C1, items=[
    ("1. As a food technologist, what 2 properties of yoghurt would you use to promote the product and why. What step in yoghurt processing is integral to ensure that the milk is safe for human consumption. Explain the technical parameters for this step and what test method is used to confirm that this step is adequately done with brief explanation of the test method. (4+2+4+4)", 14,
     [("Two properties with reasons: probiotic live cultures (gut health), high protein/ calcium, easily digestible for lactose intolerant, texture/ taste", 4), ("Step: heat treatment/ pasteurisation of milk", 2),
      ("Parameters: e.g. 85-95 °C for 5-30 min for yoghurt milk (or HTST 72 °C/ 15 s, LTLT 63 °C/ 30 min minimum), then cooling to ~42-45 °C for inoculation", 4), ("Test: alkaline phosphatase test - enzyme destroyed by proper pasteurisation; negative result (no colour) confirms adequacy", 4)],
     "Properties to promote: (1) it contains live probiotic cultures (Lactobacillus bulgaricus, Streptococcus thermophilus) that support gut health and immunity; (2) it is rich in protein and calcium and easier to digest than milk for lactose-intolerant people (bacteria have broken down much of the lactose); its creamy texture and pleasant taste also sell well. The critical safety step is heat treatment (pasteurisation) of the milk. For yoghurt, milk is usually heated to 85-95 °C for 5-30 minutes (well above the legal minimums of 63 °C for 30 min or 72 °C for 15 s), which kills pathogens and also denatures whey proteins for a firmer gel, then cooled to about 42-45 °C for inoculation. Verification: the alkaline phosphatase test - this natural milk enzyme is destroyed at pasteurisation temperatures; a sample is incubated with a substrate (e.g. disodium phenyl phosphate) and if phosphatase is still active a coloured product forms; no colour (negative test) shows the heat treatment was adequate."),
    ("2. List 3 major ingredients used in bread and the purpose of each in breadmaking. Identify 2 process parameter and explain their importance on the eating quality and or the safety of the bread for consumption. Give 2 key differences between microbial spoilage and staling in bread. (6+4+4)", 14,
     [("Ingredients (any 3 with purpose): flour - gluten network/ structure; yeast - CO₂ for leavening, flavour; water - hydrates, forms dough, activates yeast; salt - flavour, controls yeast, strengthens gluten; sugar/ fat", 6),
      ("Two parameters: proofing time/ temperature (volume, texture), baking temperature/ time (crust, crumb set, kills microbes/ yeast; internal ~95 °C); also mixing time", 4), ("Spoilage vs staling: spoilage is microbial (mould, rope - Bacillus), unsafe/ visible growth, prevented by preservatives/ hygiene; staling is physico-chemical starch retrogradation, firm crumb, not unsafe, can be reversed by reheating, slowed by fat/ emulsifiers", 4)],
     "Ingredients: flour - its proteins form the gluten network that traps gas and gives structure; yeast - ferments sugars to CO₂ for leavening and develops flavour; water - hydrates flour, forms the dough and activates yeast; (also salt - flavour, controls fermentation and strengthens gluten; sugar and fat - food for yeast, softness, shelf life). Process parameters: proofing time and temperature (about 35-38 °C, high humidity) - determine loaf volume and crumb texture; under- or over-proofing gives dense or collapsed bread; baking temperature and time (about 200-230 °C until the centre reaches about 95 °C) - set the crumb, form the crust and flavour (Maillard), and kill yeast and vegetative microbes for safety. Spoilage vs staling: spoilage is caused by microorganisms (moulds such as Rhizopus/ Penicillium, or rope by Bacillus) making bread unsafe and visibly bad, and is prevented by hygiene and preservatives; staling is a physico-chemical change (starch retrogradation and moisture migration) that makes crumb firm and dry but not unsafe, can be partly reversed by reheating and is slowed by fats and emulsifiers, not by preservatives."),
    ("3. For product diversification what would be the first step to determine which new product to add to the existing line and why would you start with this step. Give 2 examples of the methodology and tools that you would be using for this first step with brief explanation of each. Define and explain the role of sensory analysis in product development. List 2 sensory analysis method with description and its pros and cons. (2+4+2+4)", 12,
     [("First step: market research/ consumer needs assessment - ensures demand and fit with capacity before investing", 2), ("Two tools: surveys/ questionnaires, focus group discussions, market/ sales data analysis, competitor analysis, SWOT", 4),
      ("Sensory analysis: scientific evaluation of products using human senses (appearance, aroma, taste, texture) to guide formulation, acceptance, quality", 2), ("Two methods with pros/ cons: hedonic (9-point) scale acceptance test; triangle/ difference test; descriptive analysis (QDA) with trained panel", 4)],
     "First step: market research to identify consumer needs and market gaps, because a new product succeeds only if there is demand; it reduces the risk of investing in products that will not sell and checks the fit with existing capacity. Tools: (1) consumer surveys/questionnaires - structured questions to many consumers about preferences, prices and buying habits; (2) focus group discussions - small guided groups that explore attitudes and reactions to concepts in depth; also analysis of sales data and competitor products, and SWOT analysis. Sensory analysis is the scientific evaluation of food using the human senses (sight, smell, taste, touch, hearing) to measure appearance, flavour and texture; it guides formulation, compares prototypes with competitors, sets quality standards and predicts consumer acceptance. Methods: (1) hedonic test (9-point scale from 'dislike extremely' to 'like extremely') with untrained consumers - easy and shows acceptance, but needs many panellists and does not explain why; (2) triangle test - panellists identify the odd sample among three - simple and statistically powerful for detecting differences, but does not show the size or nature of the difference; descriptive analysis with a trained panel gives detailed profiles but is costly and time-consuming."),
    ("4. You wish to produce a juice with a final sugar content of 15% using apple juice with 10% sugar content and sugar syrup with 60% sugar content. What portion of apple juice and sugar syrup would you use to produce a final sugar content of 15%.", 10,
     [("Mass balance or Pearson square set up: x (juice) + y (syrup); 0.10x + 0.60y = 0.15(x + y)", 4), ("Solve: 0.05y = 0.05x... → juice : syrup = 45 : 5 = 9 : 1 (90% juice, 10% syrup)", 4), ("Check: 90 kg × 0.10 + 10 kg × 0.60 = 15 kg sugar in 100 kg = 15%", 2)],
     "Pearson square: juice parts = 60 - 15 = 45; syrup parts = 15 - 10 = 5; ratio juice : syrup = 45 : 5 = 9 : 1. Or by mass balance for 100 kg product: x kg juice + (100 - x) kg syrup; 0.10x + 0.60(100 - x) = 15 → 60 - 0.5x = 15 → x = 90 kg. So use 90 kg (90%) apple juice and 10 kg (10%) syrup. Check: 9 + 6 = 15 kg sugar in 100 kg = 15%."),
])
Q += case("foodsci2023", 2, T, C2, items=[
    ("1. List down and elaborate with examples 4 vital role of packaging. Explain the difference between primary, secondary and tertiary packaging material with suitable examples. (8+6)", 14,
     [("Four roles with examples (2 each): containment, protection/ preservation (barrier to moisture, oxygen, light, microbes, damage), convenience/ handling, communication/ information/ marketing (labels, branding), traceability", 8),
      ("Primary - in direct contact (bottle, can, pouch); secondary - groups primary units (carton, shrink wrap); tertiary - bulk transport (pallets, stretch wrap, corrugated shipping boxes)", 6)],
     "Roles: (1) containment - holds the product (milk in a carton, flour in a bag); (2) protection and preservation - barriers against moisture, oxygen, light, microbes, insects and physical damage, extending shelf life (vacuum-packed cheese, nitrogen-flushed chips); (3) convenience - easy handling, opening, portioning and storage (resealable pouches, ready-meal trays); (4) communication and marketing - labels give nutrition, ingredients, dates and traceability, and attractive design sells the product. Primary packaging is in direct contact with the food (bottle, can, sachet, pouch); secondary packaging groups primary units for display and handling (cardboard box of 12 bottles, shrink-wrapped multipacks); tertiary packaging is for bulk storage and transport (pallets, stretch film, large corrugated shipping cartons)."),
    ("2. List down 4 key factors that you need to consider whilst selecting the packaging material. Explain with examples. (4×3)", 12,
     [("Four factors explained with examples (3 each): product characteristics (moisture/ oxygen sensitivity, fat, acidity), barrier properties (OTR/ WVTR, light), compatibility/ food safety (no migration), mechanical strength, processing method (retort, microwave, freezing), cost, shelf life, environmental impact/ recyclability, regulations, consumer convenience/ marketing", 12)],
     "(1) Nature of the product and required shelf life - oxygen- and moisture-sensitive foods such as chips need high-barrier metallised films; acidic juices need non-reactive linings. (2) Barrier and protective properties - oxygen and water vapour transmission rates, light protection (amber bottles, foil for milk powder), mechanical strength for transport. (3) Food safety and compatibility - food-grade materials that do not react or migrate harmful substances, suitable for the process (retortable pouches for heat-processed tuna, microwaveable trays). (4) Cost, availability, environmental impact and regulations - affordable local materials, recyclability or biodegradability, and labelling and packaging rules (e.g. Bhutan's plastic restrictions), as well as convenience and attractiveness for consumers."),
    ("3. What is OTR and WTR in packaging technology? Explain whether a high or a low OTR and WTR value is preferred in food packaging. For a highly hygroscopic product that is prone to oxidation which packaging technology would be most appropriate? Justify with 2 reasons. (4+4+2+4)", 14,
     [("OTR: oxygen transmission rate - amount of O₂ passing through unit area of material per day (cc/m²/day); WTR/ WVTR: water vapour transmission rate (g/m²/day)", 4), ("Low values preferred for most foods (better barrier, slower oxidation and moisture gain); high OTR for fresh produce that respires (breathable films)", 4),
      ("Technology: high-barrier packaging (aluminium foil/ metallised laminates) with vacuum or nitrogen flushing (MAP) and oxygen/ moisture absorbers", 2), ("Two reasons: blocks moisture uptake (caking, sogginess, microbial growth); removes/ excludes oxygen (prevents rancidity, nutrient loss), light barrier", 4)],
     "OTR (oxygen transmission rate) is the amount of oxygen that passes through a unit area of packaging material in a given time (cm³/m²/day); WTR or WVTR (water vapour transmission rate) is the amount of water vapour passing through per unit area per day (g/m²/day). For most processed foods low OTR and WVTR are preferred, because a better barrier slows oxidation, moisture gain or loss, and spoilage; only respiring fresh produce needs higher OTR (breathable films) to avoid anaerobic conditions. For a hygroscopic, oxidation-prone product (e.g. milk powder, coffee, chips) the best choice is high-barrier packaging - aluminium foil or metallised multilayer laminates or metal cans - with vacuum or nitrogen flushing (modified atmosphere), plus desiccants or oxygen absorbers. Reasons: (1) the very low WVTR stops moisture uptake, preventing caking, loss of crispness and microbial growth; (2) the low OTR and removal of oxygen prevent rancidity, flavour and vitamin loss, while foil also blocks light."),
    ("4. Plastic materials are one of the most widely used packaging material in the food industry despite its impact on the environment. Explain why plastic packaging material is preferred over other packaging material with 3 justifications. If at all plastic packaging material is to be used, list down 2 ways to sustainable manage the use of plastic packaging material by the food processor. (6+4)", 10,
     [("Three justifications: lightweight and cheap (transport costs), versatile/ mouldable into many forms, good barrier and can be combined in laminates, transparent for display, durable/ unbreakable, heat-sealable, compatible with processes", 6), ("Two sustainable ways: reduce/ lightweight, use recyclable mono-materials, take-back/ deposit schemes, use recycled content or biodegradable/ compostable plastics, reusable containers, partner with recyclers (EPR)", 4)],
     "Plastics are preferred because: (1) they are light and cheap, lowering material and transport costs; (2) they are versatile - films, bottles, trays and pouches can be moulded and heat-sealed in many shapes, and laminated with other materials to give the needed barrier properties; (3) they are durable and shatter-proof, transparent for display, and compatible with processes such as freezing, microwaving and retorting. Sustainable management: reduce and lightweight packaging and avoid unnecessary layers; design with recyclable mono-material plastics and include recycled content; set up take-back or deposit schemes and work with recyclers under extended producer responsibility; and switch to reusable or compostable alternatives where possible."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
