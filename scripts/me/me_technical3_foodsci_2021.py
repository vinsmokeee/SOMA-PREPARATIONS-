"""ME Technical Paper III (Subject Specialisation Paper), Food Science, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 Food Science layout (the latest): 30 MCQs, five short answers x 4, two 50-mark cases (answer one).
The 2021 paper had four short answers x 5: each is re-marked to 4 (short answer 1: 2+3 -> 2+2; short answer 2:
1.5+3.5 -> 1.5+2.5; short answer 3: 1+4 -> 1+3; short answer 4: 2+3 -> 1+3) and a fifth short answer (marked new,
food infection vs food intoxication) is added. Case question marks are as printed (Case I 15+15+6+10+4; Case II 5 x 10).
Case I Q4 is the paper's hurdle table (symbol / parameter / application, blanks numbered 1-10), typed as text - no figure.
Case II has no case text in the paper: a one-line lead-in was added. Sub-parts in case questions written as (i), (ii).
Fixed: MCQ 15 wording (super-HTST); MCQ 2 grammar.
Repeats: none found against the live Food Science bank (2022-2025).
Replaced by new MCQs (marked new): 1 (percentage of protein in the human body - sources give 15-20%, more than one
option defensible), 3 (macrominerals 'greater than 0.005%' - textbooks use 0.005% or 0.01% of body weight; unclear key),
4 (bacterium causing the most food poisoning cases - differs by country and by year; Salmonella and C. perfringens both
defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food Science): BCSE 2021, batch 1"
GROUP_TAG = "foodsci2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
ADDS_TO_PAPER = True  # 2025 is the latest Food Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Food Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food Science"

MCQ = r"""[
{
"n": 1,
"stem": "What percent of man body is protein?",
"opts": [
"15 %",
"17 %",
"19 %",
"21 %"
]
},
{
"n": 2,
"stem": "Hypertension in human is classified as a chronic disease possibly linked due to excess of",
"opts": [
"Fats",
"Water",
"Salt",
"Alcohol"
]
},
{
"n": 3,
"stem": "Macro nutrients which exists in the body at a level greater than",
"opts": [
"0.005 %",
"0.015 %",
"0.0005 %",
"0.05 %"
]
},
{
"n": 4,
"stem": "Which one of the following bacteria causes the greatest number of cases of food poisoning?",
"opts": [
"Clostridium perfringens",
"Listeria Spp",
"Staphylococcus aureus",
"Salmonella Spp"
]
},
{
"n": 5,
"stem": "The food hygiene regulations state that food that is to be kept hot before serving must be stored at a temperature above",
"opts": [
"5°C",
"10°C",
"37°C",
"63°C"
]
},
{
"n": 6,
"stem": "Omega-3 fatty acids are naturally high in salmon. Therefore, salmon can be classified as which one of the following type of food?",
"opts": [
"A nutraceutical",
"A functional food",
"A dietary supplement",
"A fortified food"
]
},
{
"n": 7,
"stem": "Vitamins aid the body in obtaining _______ from food.",
"opts": [
"water",
"energy",
"minerals",
"protein"
]
},
{
"n": 8,
"stem": "Fresh, uncooked pork can be safely stored in a freezer for",
"opts": [
"6 days",
"6 months",
"6 weeks",
"6 years"
]
},
{
"n": 9,
"stem": "At the temperature of a domestic refrigerator, most food poisoning bacteria",
"opts": [
"Die",
"multiply rapidly",
"form spores",
"are dormant"
]
},
{
"n": 10,
"stem": "Which cooking method would be recommended for a less tender cut of meat?",
"opts": [
"Broiling",
"Panfrying",
"Roasting",
"Braising"
]
},
{
"n": 11,
"stem": "Meat is basted during roasting to",
"opts": [
"tenderize the meat.",
"speed up the cooking process.",
"prevent it from drying out.",
"make it brown."
]
},
{
"n": 12,
"stem": "Docking is a term best related to which one of the following method of cookery?",
"opts": [
"Roasting",
"Microwave",
"Baking",
"Poêlé"
]
},
{
"n": 13,
"stem": "In extrusion cooking, restructuring of the melt into lamellar or fibrous form is known as",
"opts": [
"Texturization",
"Thawing",
"Tempering",
"Gelatinization"
]
},
{
"n": 14,
"stem": "Which one of the following product is manufactured using cold extrusion process?",
"opts": [
"Corn flakes",
"Pasta",
"Bread",
"Texturized soy protein"
]
},
{
"n": 15,
"stem": "Destruction of which enzyme is used as index of super – HTST pasteurization",
"opts": [
"Catalase",
"Lipase",
"Lactoperoxidase",
"All of the above"
]
},
{
"n": 16,
"stem": "The process to increase in volume caused by whipping air into the ice cream mix during freezing is called",
"opts": [
"Homogenization",
"Aging",
"Overrun",
"Hardening"
]
},
{
"n": 17,
"stem": "Acetic acid bacteria______________________.",
"opts": [
"convert ethanol to acetic acid",
"convert acetic acid to ethanol",
"convert acetic acid to vinegar",
"convert raw vinegar to distilled vinegar"
]
},
{
"n": 18,
"stem": "The incomplete oxidation and reduction of glucose is",
"opts": [
"Metabolism",
"Respiration",
"Fermentation",
"digestion"
]
},
{
"n": 19,
"stem": "The basic operations done in the food process engineering are called as",
"opts": [
"Unit operations",
"Processing",
"Process management",
"Unit process"
]
},
{
"n": 20,
"stem": "What are the properties to be considered for designing a unit operation equipment?",
"opts": [
"Only Physical properties and mechanical properties",
"Only Chemical properties and mechanical properties",
"Only Physical properties and chemical properties",
"Physical, chemical, mechanical properties"
]
},
{
"n": 21,
"stem": "What is the minimum temperature to which ground beef should be cooked to make sure it is free from harmful bacteria?",
"opts": [
"104°C",
"60°C",
"74°C",
"71°C"
]
},
{
"n": 22,
"stem": "A substance intentionally added that affects the nature and quality of food is called",
"opts": [
"Food poison",
"Food adulterant",
"Food contaminant",
"Food material"
]
},
{
"n": 23,
"stem": "Food Authenticity means",
"opts": [
"The food should match the description",
"The food should taste good",
"It should be cheap",
"None of the mentioned"
]
},
{
"n": 24,
"stem": "Which of the following is used for microwave ovenable trays?",
"opts": [
"PVC",
"HDPE",
"PET",
"PS"
]
},
{
"n": 25,
"stem": "Twist wrapping is used in which of the following products?",
"opts": [
"Biscuit",
"Toffees",
"Bread",
"Cookies"
]
},
{
"n": 26,
"stem": "Which one of the following statements best describes the effect that food poisoning bacteria usually have on food?",
"opts": [
"It appears normal but it tastes horrible.",
"It appears stale and dry and it has an 'off' taste.",
"It tastes, smells and looks normal.",
"It appears and tastes normal but it has an unpleasant smell."
]
},
{
"n": 27,
"stem": "Cholesterol is used to synthesize",
"opts": [
"Essential amino acids",
"B vitamins",
"Essential fatty acids",
"Vitamin D"
]
},
{
"n": 28,
"stem": "Which of the following is NOT one of the seven principles of HACCP?",
"opts": [
"Notify the public when a violation is found",
"Establish corrective actions",
"Conduct a hazard analysis",
"Establish record keeping procedures"
]
},
{
"n": 29,
"stem": "A consumer found an off-flavor in milk packaged in transparent plastic and exposed to high intensity fluorescent light. The off-flavor probably was",
"opts": [
"High acid",
"Bitter",
"Oxidized",
"Rancid (lipolyzed)"
]
},
{
"n": 30,
"stem": "Which of the following nutrients are lost in all steps of food engineering (including packaging and freezing)?",
"opts": [
"Minerals",
"Vitamins",
"Fats",
"Proteins"
]
}
]"""
FIX = {2: {"stem": "Hypertension in humans is classified as a chronic disease possibly linked to an excess of"},
       15: {"stem": "Destruction of which enzyme is used as the index of super-HTST pasteurisation?"}}
KEY = {
    2: ("c", "High salt (sodium) intake is linked with high blood pressure."),
    5: ("d", "Hot-holding rules require food to be kept above 63 °C."),
    6: ("b", "A conventional food with a health benefit beyond basic nutrition (omega-3s in salmon) is a functional food."),
    7: ("b", "B vitamins act as coenzymes that help release energy from carbohydrate, fat and protein."),
    8: ("b", "Raw pork chops and roasts keep good quality in the freezer for about 4-6 months (safe indefinitely at -18 °C)."),
    9: ("d", "At about 1-5 °C most food-poisoning bacteria are dormant: they survive but grow very slowly or not at all."),
    10: ("d", "Braising (slow moist-heat cooking) softens the connective tissue of less tender cuts."),
    11: ("c", "Basting with fat or juices keeps the surface moist and prevents drying out."),
    12: ("c", "Docking is pricking pastry or dough with a fork or docker before baking to stop it rising unevenly."),
    13: ("a", "Restructuring the melt into a fibrous or lamellar form is texturisation (e.g. textured vegetable protein)."),
    14: ("b", "Pasta is formed by cold (low-temperature) extrusion; corn snacks and TVP are hot-extruded."),
    15: ("c", "Lactoperoxidase is more heat-stable than alkaline phosphatase; its destruction indexes super-HTST (flash) heating."),
    16: ("c", "Overrun is the increase in volume from air whipped into the mix during freezing."),
    17: ("a", "Acetobacter oxidise ethanol to acetic acid (vinegar)."),
    18: ("c", "Fermentation is the incomplete oxidation of glucose, with an organic molecule as the final electron acceptor."),
    19: ("a", "The basic physical steps (drying, mixing, heat transfer) are unit operations."),
    20: ("d", "Equipment design needs the physical, chemical and mechanical properties of the materials."),
    21: ("d", "Ground beef should reach 71 °C (160 °F)."),
    22: ("b", "A substance added intentionally that lowers the nature or quality of food is an adulterant."),
    23: ("a", "Authentic food matches its label and description (origin, species, composition)."),
    24: ("c", "Crystallised PET (CPET) trays withstand microwave and conventional oven temperatures."),
    25: ("b", "Toffees and sweets are twist-wrapped."),
    26: ("c", "Food carrying food-poisoning bacteria usually looks, smells and tastes normal."),
    27: ("d", "Cholesterol (7-dehydrocholesterol in the skin) is the precursor of vitamin D; it also forms bile acids and steroid hormones."),
    28: ("a", "Notifying the public is not a HACCP principle; the seven are hazard analysis, CCPs, critical limits, monitoring, corrective action, verification, records."),
    29: ("c", "Light (fluorescent or sunlight) causes oxidised (light-activated) off-flavour in milk."),
    30: ("b", "Vitamins (especially C, thiamine, folate) are lost at every stage: washing, blanching, heating, storage, packaging, freezing."),
}
T = TOPIC


def _new(x):
    return dict(x, real=False, new=True)


Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Water makes up roughly what proportion of the body weight of a healthy adult?",
            ["20-30%", "35-45%", "55-65%", "80-90%"], "c", "Water is about 60% of adult body weight (more in infants, less with more body fat)."),
    new_mcq(2, T, "Which of the following is a trace mineral (needed in milligram or microgram amounts) rather than a macromineral?",
            ["Calcium", "Phosphorus", "Iron", "Magnesium"], "c", "Iron is a trace mineral; calcium, phosphorus and magnesium are macrominerals (needed at over 100 mg a day)."),
    new_mcq(3, T, "Which food-poisoning bacterium is most typically linked with large batches of cooked meat, stew or gravy that are cooled slowly or kept warm for hours?",
            ["Clostridium perfringens", "Bacillus cereus", "Campylobacter jejuni", "Listeria monocytogenes"], "a",
            "C. perfringens spores survive cooking and germinate as large meat dishes cool slowly; B. cereus is classically linked with cooked rice."),
    saq(1, T, "List the nutrients present in food and explain the physiological functions of food. (2+2 = 4 marks)",
        [("Nutrients: carbohydrates, proteins, fats (lipids), vitamins, minerals, water (and dietary fibre)", 2),
         ("Physiological functions: energy-giving (carbohydrates, fats); body-building, growth and repair of tissues (proteins, minerals); protective and regulatory - immunity, enzymes, hormones, body temperature, fluid balance, digestion (vitamins, minerals, water, fibre)", 2)],
        "Food contains six main groups of nutrients: carbohydrates, proteins, fats (lipids), vitamins, minerals and water, together with dietary fibre. The physiological functions of food are: (1) energy-giving - carbohydrates and fats (and some protein) are oxidised to provide energy for basal metabolism, physical activity and body heat; (2) body-building - proteins, together with minerals such as calcium and phosphorus, are used for growth, building new tissues and repairing worn-out tissues; (3) protective and regulatory - vitamins and minerals protect against deficiency diseases and infections and regulate body processes such as enzyme action, hormone production, nerve and muscle function, blood clotting, fluid and acid-base balance; water regulates body temperature and carries nutrients and wastes; fibre regulates bowel movement.", marks=4),
    saq(2, T, "Name three conditions which bacteria need to grow/multiply. Why should food not be refrozen once it has thawed? (1.5+2.5 = 4 marks)",
        [("Any three: food/ nutrients, moisture (water activity), suitable temperature (5-63 °C danger zone), time; also suitable pH and oxygen conditions (0.5 each)", 1.5),
         ("Refreezing: freezing does not kill most bacteria; during thawing the food warms into the danger zone and drip/ moisture lets surviving bacteria multiply; refreezing locks in the larger number, and they grow again at the next thaw - food safety risk; also ice crystal damage - loss of texture, drip, nutrients and flavour", 2.5)],
        "Bacteria need food (nutrients, especially in high-protein moist foods), moisture (available water), a suitable temperature (most food-poisoning bacteria grow between 5 °C and 63 °C, fastest near 37 °C) and time; suitable pH and oxygen conditions also matter. Food should not be refrozen once thawed because freezing does not kill most bacteria - it only makes them dormant. As food thaws, its surface warms into the danger zone and the drip provides moisture and nutrients, so surviving bacteria start to multiply. Refreezing locks in this larger population, which multiplies again when the food is thawed a second time, so the risk of food poisoning rises. Repeated freezing and thawing also forms larger ice crystals that damage cells, so the food loses texture, juices, flavour and nutrients.", marks=4),
    saq(3, T, "What are nutraceuticals? Explain any 4 phytochemicals with examples. (1+3 = 4 marks)",
        [("Nutraceuticals: foods or food components (often in concentrated/ medicinal form) that give health or medical benefits beyond basic nutrition, including prevention or treatment of disease", 1),
         ("Any four phytochemicals with role and source (0.75 each): carotenoids (beta-carotene, lycopene - carrot, tomato; antioxidant, vitamin A); flavonoids/ polyphenols (quercetin, catechins - onion, tea, apple; antioxidant, heart health); glucosinolates/ isothiocyanates (sulforaphane - broccoli, cabbage; anticancer); phytosterols (vegetable oils, nuts; lower LDL cholesterol); allyl sulphides/ allicin (garlic, onion); phytoestrogens/ isoflavones (soybean); capsaicin (chilli); curcumin (turmeric)", 3)],
        "Nutraceuticals are foods or parts of foods - often isolated and sold in concentrated or medicinal forms such as capsules and powders - that provide health or medical benefits beyond basic nutrition, including the prevention or treatment of disease (e.g. omega-3 capsules, probiotics, lycopene tablets). Phytochemicals are biologically active plant compounds: (1) carotenoids such as beta-carotene (carrot, pumpkin) and lycopene (tomato) act as antioxidants, and beta-carotene is a vitamin A precursor; (2) flavonoids and other polyphenols such as quercetin (onion, apple) and catechins (green tea) are antioxidants that protect the heart and blood vessels; (3) glucosinolates in cabbage, broccoli and other crucifers give isothiocyanates such as sulforaphane with anticancer activity; (4) organosulphur compounds such as allicin (garlic, onion) lower cholesterol and have antimicrobial action; (5) phytosterols (vegetable oils, nuts) lower LDL cholesterol; (6) isoflavones (soybean) are phytoestrogens; capsaicin (chilli) and curcumin (turmeric) are further examples.", marks=4),
    saq(4, T, "What are the basic steps in milk processing? Explain pasteurisation/ heat treatment of milk in detail. (1+3 = 4 marks)",
        [("Basic steps: reception and testing of raw milk, filtration/ clarification, chilling and storage, standardisation (fat), homogenisation, pasteurisation/ heat treatment, cooling, packaging, cold storage and distribution", 1),
         ("Pasteurisation: heating every particle of milk to a set temperature for a set time to destroy pathogens (target organism Coxiella burnetii; also Mycobacterium tuberculosis) and most spoilage organisms and enzymes with minimal change; LTLT/ batch 63 °C for 30 min; HTST 72 °C for 15 s in a plate heat exchanger with regeneration, holding tube and flow diversion valve; immediately cooled to below 4-5 °C; checked by the alkaline phosphatase test; other heat treatments: UHT 135-150 °C for 2-5 s with aseptic packing, sterilisation in bottle (about 110-120 °C for 10-20 min), thermisation", 3)],
        "Basic steps in milk processing: reception of raw milk and platform tests (organoleptic, temperature, acidity, alcohol test), weighing, filtration and clarification, chilling to about 4 °C and storage, standardisation of fat content, homogenisation, pasteurisation or other heat treatment, cooling, packaging, cold storage and distribution. Pasteurisation is the heating of every particle of milk to a definite temperature for a definite time, followed by immediate cooling, to destroy all pathogenic microorganisms (the index organism is Coxiella burnetii, which also covers Mycobacterium tuberculosis) and most spoilage organisms and enzymes, with minimum change in composition, flavour and nutritive value. Methods: (1) LTLT or batch (holder) pasteurisation - 63 °C for 30 minutes in a jacketed vat; (2) HTST (continuous flow) pasteurisation - 72 °C for 15 seconds in a plate heat exchanger with regeneration, heating, holding tube and a flow diversion valve that returns under-heated milk, followed by cooling to below 5 °C. Adequate pasteurisation is checked by the negative alkaline phosphatase test. Other heat treatments: thermisation (about 63-65 °C for 15 s) to extend raw milk storage; UHT treatment at 135-150 °C for 2-5 seconds with aseptic packaging, giving milk that keeps for months at room temperature; and in-bottle sterilisation (about 110-120 °C for 10-20 minutes). Pasteurised milk must be kept refrigerated and has a shelf life of about a week.", marks=4),
    _new(saq(5, T, "Differentiate between food infection and food intoxication. Give one example of each. (2+2 = 4 marks)",
        [("Food infection: illness from eating food containing live pathogenic microorganisms that multiply in the gut; longer incubation (12-72 h), often fever; example: Salmonella, Campylobacter, Listeria", 2),
         ("Food intoxication: illness from a toxin already formed in the food by microorganisms (live cells not needed); short onset (1-6 h for S. aureus), vomiting, usually no fever; reheating may not destroy heat-stable toxins; example: Staphylococcus aureus enterotoxin, botulism (Clostridium botulinum), Bacillus cereus emetic toxin", 2)],
        "Food infection is illness caused by eating food that contains living pathogenic microorganisms, which then multiply in the intestine and invade or damage it; the incubation period is longer (usually 12-72 hours) and symptoms often include diarrhoea, abdominal pain and fever. Examples: salmonellosis (Salmonella), campylobacteriosis, listeriosis. Food intoxication is illness caused by eating food in which microorganisms have already produced a toxin; living cells are not needed, so the illness can follow even if the bacteria were later killed, and some toxins are heat-stable and survive reheating. Onset is usually rapid (about 1-6 hours for staphylococcal toxin), with nausea and vomiting and usually no fever. Examples: staphylococcal food poisoning (Staphylococcus aureus enterotoxin), botulism (Clostridium botulinum neurotoxin), emetic Bacillus cereus poisoning from cooked rice.", marks=4)),
]
C1 = """CASE I
In recent years, food preservation and food security have become an important factor of concern. In modern era of food processing, the demand for fresh and good quality food products has led to the emergence of hurdle technology. Hurdle technology is an efficient technique for improving the quality of food and to enhance its shelf life. The main objective of this technology is food preservation, storage of food products and enhancement of their shelf life thereby giving us good quality products."""
C2 = """CASE II
Answer the following questions on milk: its constituents, enzymes and composition, milk products and yoghurt processing."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What are the basic objectives of food preservation? Explain the fundamental aspects of hurdle technology for preservation of food. (3+12)", 15,
     [("Objectives: prevent or delay microbial spoilage; prevent or slow enzymatic and chemical deterioration (oxidation, browning); protect from insects, rodents and physical damage; keep food safe (destroy/ control pathogens); retain nutritive value, colour, flavour and texture; extend shelf life and make seasonal food available year-round; reduce losses", 3),
      ("Hurdle concept (Leistner): several preservative factors (hurdles) used together at mild levels so that microorganisms cannot overcome ('jump') all of them; each hurdle alone would be insufficient", 4),
      ("Main hurdles: temperature (F, t), water activity (aw), acidity (pH), redox potential (Eh), preservatives, competitive flora; also modified atmosphere, packaging, pressure, irradiation", 4),
      ("Mechanisms: homeostasis disturbance of microbes, metabolic exhaustion, stress reactions; multi-target preservation; synergy between hurdles", 2),
      ("Advantages: milder processing, better sensory and nutritional quality, less energy, minimally processed/ shelf-stable products; examples (intermediate-moisture foods, fermented sausages, cheese)", 2)],
     "Objectives of food preservation: to prevent or delay spoilage by microorganisms; to prevent or slow enzymatic and chemical changes such as oxidation, rancidity and browning; to protect food from insects, rodents and physical damage; to make food safe by destroying or controlling pathogens and toxins; to keep the nutritive value, colour, flavour and texture; and to extend shelf life so that seasonal food is available all year and losses are reduced. Hurdle technology (Leistner) uses a combination of several preservative factors - hurdles - each at a mild level, so that the microorganisms present cannot overcome all of them; one hurdle alone would not be enough, but together they make the food stable and safe. The main hurdles are high temperature (F), low temperature (t), reduced water activity (aw), increased acidity (low pH), reduced redox potential (Eh), preservatives (pres.) and competitive flora (c.f.); others include modified atmosphere, packaging, high pressure and irradiation. The hurdles act through the microbes' homeostasis: each disturbs their internal balance (pH, water, energy), and the microorganisms use up their energy trying to repair it (metabolic exhaustion) and die or cannot grow. Using hurdles that hit different targets in the cell (multi-target preservation) gives a synergistic effect, so lower intensities of each are needed. The approach therefore gives milder processing, better sensory and nutritional quality, lower energy use and minimally processed or shelf-stable products - for example intermediate-moisture foods, fermented sausages, cheeses and shelf-stable fruit products. The number and intensity of hurdles must be designed for the initial microbial load: a food with a high load or nutrient-rich food needs more or stronger hurdles."),
    ("2. Describe any five current food preservation technologies in detail with examples. (5x3)", 15,
     [("Any five described (principle, how it works, example), 3 each: high-pressure processing (300-600 MPa; juices, guacamole, oysters); pulsed electric field (short high-voltage pulses electroporate cells; juices, milk); irradiation (gamma rays, electron beam; spices, onions, potatoes - sprout inhibition, insect disinfestation); modified/ controlled atmosphere packaging (CO2, N2, low O2; fresh produce, meat, bakery); ohmic heating; microwave/ radio-frequency heating; aseptic processing and packaging (UHT milk, juices); freeze-drying; membrane processing; ultrasound; cold plasma; active and intelligent packaging; natural antimicrobials/ biopreservation (nisin, bacteriocins)", 15)],
     "(1) High-pressure processing (HPP): packaged food is held at 300-600 MPa for a few minutes at low temperature; pressure inactivates vegetative microorganisms and some enzymes without heat, keeping fresh flavour and nutrients - e.g. fruit juices, guacamole, ready meals, shucking oysters. (2) Pulsed electric field (PEF): pumpable foods pass between electrodes receiving very short, high-voltage pulses (20-80 kV/cm) that make pores in microbial cell membranes (electroporation), killing vegetative cells with little heating - e.g. fruit juices, milk, liquid egg. (3) Food irradiation: food is exposed to controlled doses of ionising radiation (gamma rays from cobalt-60, electron beams or X-rays) that damage microbial DNA; low doses inhibit sprouting of potatoes and onions and kill insects in grains, medium doses reduce pathogens in spices, meat and seafood. (4) Modified atmosphere packaging (MAP) and controlled atmosphere storage: the air in the package or store is replaced by a mixture of CO2, N2 and low O2, slowing respiration of produce and growth of aerobic spoilage organisms - e.g. fresh-cut salads, meat, bakery goods, apples in CA stores. (5) Aseptic processing and packaging: the product is sterilised (UHT, 135-150 °C for a few seconds) and filled into sterile containers in a sterile zone, giving shelf-stable products with better quality than in-container sterilisation - e.g. UHT milk, juices in cartons. Other current technologies: ohmic heating (electric current through the food heats it uniformly), microwave and radio-frequency heating, freeze-drying, membrane filtration, ultrasound, cold plasma, active and intelligent packaging (oxygen scavengers, time-temperature indicators) and biopreservation with protective cultures and bacteriocins such as nisin."),
    ("3. Explain the hurdle technology used in the following food products: (i) dairy-based products; (ii) fruits and vegetables; (iii) meat and meat products. (3x2)", 6,
     [("(i) Dairy: pasteurisation (F) + refrigeration (t) + low pH from lactic fermentation (curd, yoghurt, cheese) + salt/ reduced aw (cheese, butter) + competitive starter flora + preservatives (sorbate, nisin in processed cheese) + packaging; e.g. paneer, khoa, cheese", 2),
      ("(ii) Fruits and vegetables: mild heat/ blanching + reduced aw (sugar, partial drying - intermediate-moisture fruits) + low pH (acidulants, pickling) + preservatives (sulphite, benzoate, sorbate) + MAP/ refrigeration; e.g. shelf-stable fruit purées, pickles, minimally processed fresh-cut produce", 2),
      ("(iii) Meat: curing salt and nitrite (aw, pres.) + fermentation (pH, c.f.) + drying (aw) + smoking + mild heat + low Eh (vacuum packaging) + chilling; e.g. fermented/ dry sausages, ham, jerky", 2)],
     "(i) Dairy-based products: milk is pasteurised (F) and kept cold (t); in fermented products such as curd, yoghurt and cheese the lactic starter cultures lower the pH and act as competitive flora; cheese and butter have salt and reduced water activity, and preservatives such as sorbate or nisin may be added to processed cheese, with hygienic packaging - e.g. paneer, khoa and cheese combine heat, low aw, acidity and refrigeration. (ii) Fruits and vegetables: mild heat or blanching is combined with reduced water activity (sugar infusion, partial drying - intermediate-moisture fruits), lowered pH (citric acid, pickling in vinegar), chemical preservatives (potassium metabisulphite, sodium benzoate, potassium sorbate) and modified atmosphere packaging or refrigeration - e.g. shelf-stable fruit purées and slices, pickles and minimally processed fresh-cut vegetables. (iii) Meat and meat products: curing salt and nitrite (low aw, preservative), fermentation by lactic acid bacteria (low pH, competitive flora), drying (low aw), smoking (antimicrobial compounds and surface drying), mild cooking (F), vacuum packaging (low Eh) and chilling (t) are combined - e.g. fermented and dry sausages, raw ham, jerky and dried meat."),
    ("""4. Complete the following table, indicating the symbol, parameter and application where appropriate, to define the most important hurdles for food preservation. Answer against each number (1) to (10).
Symbol | Parameter | Application
(1) | High temperature | Heating
t | (2) | (3)
(4) | Reduced water activity | Drying, curing, conserving
(5) | (6) | Acid addition or formation
Eh | Reduced redox potential | (7)
(8) | Preservatives | (9)
c.f. | (10) | Microbial fermentations""", 10,
     [("(1) F", 1), ("(2) Low temperature", 1), ("(3) Chilling, freezing", 1), ("(4) aw", 1), ("(5) pH", 1),
      ("(6) Increased acidity (low pH)", 1), ("(7) Removal of oxygen or addition of ascorbate (vacuum/ oxygen-free packaging)", 1),
      ("(8) Pres.", 1), ("(9) Sorbate, sulphite, nitrite (benzoate)", 1), ("(10) Competitive flora", 1)],
     "(1) F; (2) low temperature; (3) chilling, freezing; (4) aw; (5) pH; (6) increased acidity (low pH); (7) removal of oxygen or addition of ascorbate (e.g. vacuum or oxygen-free packaging); (8) Pres.; (9) sorbate, sulphite, nitrite (also benzoate); (10) competitive flora."),
    ("5. Explain the challenges and future prospects of hurdle technology and its application in food preservation. (4)", 4,
     [("Challenges: choosing the right combination and intensity for each product needs detailed knowledge and testing; microbial stress adaptation/ resistance; interactions may change sensory quality; regulatory acceptance and validation; consumer acceptance of some hurdles (preservatives, irradiation); cost and equipment for new hurdles", 2),
      ("Future prospects: combination with emerging non-thermal hurdles (HPP, PEF, cold plasma, natural antimicrobials, bacteriocins, active packaging); predictive microbiology and modelling to design hurdles; minimally processed, clean-label, ready-to-eat and shelf-stable foods for developing countries without refrigeration; energy saving", 2)],
     "Challenges: the right combination and intensity of hurdles must be worked out separately for each food, which needs detailed knowledge of the product's microbiology and chemistry and a lot of challenge testing; microorganisms can adapt to stress and become more resistant if hurdles are poorly designed; combining hurdles can change taste, colour and texture; the process must be validated and accepted by regulators; consumers may reject some hurdles such as chemical preservatives or irradiation; and some new hurdles need costly equipment. Future prospects: hurdle technology can be combined with emerging non-thermal methods (high pressure, pulsed electric field, cold plasma, ultrasound), natural antimicrobials and bacteriocins, protective cultures and active packaging; predictive microbiology and mathematical models will help design the best hurdle combinations; and it supports the growing demand for minimally processed, fresh-like, clean-label, ready-to-eat and shelf-stable foods, including foods that keep without refrigeration in developing countries, while saving energy."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Explain any five major constituents of milk. (5x2)", 10,
     [("Any five with amount and nature (2 each): water (about 87%); fat (3-6%, globules with membrane, triglycerides, carries vitamins A, D, E, K); proteins (3-3.5%: casein about 80% in micelles, coagulated by acid/ rennet; whey proteins - beta-lactoglobulin, alpha-lactalbumin, heat-sensitive); lactose (about 4.5-5%, milk sugar, fermented to lactic acid); minerals/ ash (about 0.7%: calcium, phosphorus, potassium); vitamins (A, riboflavin, B12); enzymes", 10)],
     "(1) Water - about 85-88% of milk; the medium in which the other constituents are dissolved, dispersed or emulsified. (2) Milk fat - about 3.5-4% in cow milk (6-8% in buffalo and yak milk); present as globules surrounded by a membrane, mainly triglycerides with some phospholipids and cholesterol; gives energy, flavour and carries vitamins A, D, E and K; it is the basis of cream, butter and ghee. (3) Proteins - about 3-3.5%: casein (about 80%) exists as micelles with calcium phosphate and is precipitated by acid (pH 4.6) or rennet - the basis of cheese and paneer; whey proteins (beta-lactoglobulin, alpha-lactalbumin, immunoglobulins) remain in solution and are denatured by heat. (4) Lactose - about 4.5-5%; the milk sugar (glucose + galactose), less sweet than sucrose, fermented by lactic acid bacteria to lactic acid in curd and yoghurt; some people are lactose intolerant. (5) Minerals (ash) - about 0.7%: calcium, phosphorus, potassium, sodium, magnesium and chloride; milk is an important source of calcium and phosphorus. Milk also contains vitamins (A, riboflavin, B12; little iron and vitamin C) and enzymes."),
    ("2. Name any five enzymes in milk and explain their role. (5x2)", 10,
     [("Any five with role (2 each): alkaline phosphatase (destroyed by pasteurisation - test of adequate pasteurisation); lipase (hydrolyses fat - rancid/ lipolysed flavour; activated by agitation, homogenisation of raw milk); lactoperoxidase (antibacterial lactoperoxidase system; index of super-HTST heating); catalase (rises in mastitis milk - test for abnormal milk); xanthine oxidase (oxidised flavour; nitrate reduction in cheese); protease/ plasmin (breaks down casein - bitterness, gelation in UHT milk); lysozyme (antibacterial); amylase", 10)],
     "(1) Alkaline phosphatase - hydrolyses phosphate esters; it is destroyed by correct pasteurisation, so a negative phosphatase test shows milk was properly pasteurised. (2) Lipase (lipoprotein lipase) - hydrolyses milk fat into free fatty acids, causing rancid (lipolysed) flavour, especially when raw milk is agitated, foamed or homogenised; it is inactivated by pasteurisation. (3) Lactoperoxidase - with thiocyanate and hydrogen peroxide it forms the lactoperoxidase system, which is antibacterial and is used to preserve raw milk without cooling; it is more heat-stable, so it is used as an index of super-HTST heating. (4) Catalase - breaks down hydrogen peroxide; its level rises in mastitis and colostrum milk, so it is used to detect abnormal milk. (5) Plasmin (alkaline protease) - breaks down casein, causing bitterness and age gelation in UHT milk and contributing to cheese ripening. (6) Xanthine oxidase - linked with oxidised flavours and reduces nitrate in cheese. Others: lysozyme (antibacterial) and amylase."),
    ("3. Describe the various factors affecting the composition of milk. (10x1)", 10,
     [("Any ten (1 each): species; breed; individual animal (genetics); stage of lactation (colostrum, late lactation); age/ number of lactations; feed and nutrition (fibre raises fat, energy raises protein); season and climate/ temperature; milking interval; first vs last milk drawn in a milking (fore-milk low fat, strippings high fat); completeness of milking; frequency of milking; disease (mastitis lowers lactose and casein, raises sodium, chloride); oestrus; exercise; drugs/ hormones; adulteration", 10)],
     "(1) Species - buffalo and yak milk have more fat and solids than cow milk, goat milk differs again. (2) Breed - Jersey milk is richer in fat than Holstein Friesian milk. (3) Individual animal - genetic differences within a breed. (4) Stage of lactation - colostrum is very high in protein and immunoglobulins; fat and protein are lowest at peak yield and rise in late lactation. (5) Age or lactation number - fat and SNF fall slightly with age. (6) Feed and nutrition - roughage (fibre) raises fat; energy-rich feed raises protein; underfeeding lowers SNF; certain fats change fat composition. (7) Season and climate - fat and SNF are lower in hot summer and higher in winter; heat stress lowers intake. (8) Interval between milkings - a longer interval gives more milk with lower fat. (9) Portion of milking - fore-milk is low in fat and the last milk (strippings) is richest in fat, so incomplete milking lowers fat. (10) Frequency of milking. (11) Disease, especially mastitis - lactose, casein and fat fall while sodium, chloride and whey proteins rise. (12) Oestrus, excitement, exercise and drugs or hormones also affect composition."),
    ("4. Define the following terms: (i) condensed milk; (ii) dried milk; (iii) pasteurised milk; (iv) sterilised milk; (v) homogenised milk; (vi) flavoured milk; (vii) mineralised milk; (viii) fermented milk; (ix) toned milk; (x) recombined milk. (10x1)", 10,
     [("(i) Condensed milk: milk concentrated by evaporating part of the water under vacuum, sweetened (sweetened condensed milk, preserved by sugar) or unsweetened (evaporated milk, sterilised)", 1),
      ("(ii) Dried milk: milk powder made by removing nearly all water (spray or roller drying), about 2-5% moisture", 1),
      ("(iii) Pasteurised milk: milk heated to a set temperature for a set time (63 °C/ 30 min or 72 °C/ 15 s) and cooled promptly to destroy pathogens", 1),
      ("(iv) Sterilised milk: milk heated (in bottle about 110-120 °C for 10-20 min, or UHT 135-150 °C for a few seconds and aseptic filling) to destroy all microorganisms and spores; keeps at room temperature", 1),
      ("(v) Homogenised milk: milk treated under high pressure to break fat globules to below about 2 µm so cream does not rise", 1),
      ("(vi) Flavoured milk: milk with added sugar, flavours and colours (chocolate, strawberry), heat-treated", 1),
      ("(vii) Mineralised milk: milk fortified with minerals such as iron, calcium, iodine", 1),
      ("(viii) Fermented milk: milk fermented by lactic acid bacteria (and/ or yeasts) - curd, yoghurt, kefir, buttermilk", 1),
      ("(ix) Toned milk: whole (buffalo) milk with added water and skim milk powder (reconstituted skim milk) to reduce fat to about 3% and raise SNF to about 8.5%", 1),
      ("(x) Recombined milk: milk made by combining milk fat (butter oil) with skim milk powder and water", 1)],
     "(i) Condensed milk - milk concentrated by evaporating part of its water under vacuum; sweetened condensed milk has sugar added and is preserved by the high sugar, while unsweetened (evaporated) milk is sterilised in the can. (ii) Dried milk - milk powder made by removing almost all water (to about 2-5% moisture) by spray or roller drying; whole or skim. (iii) Pasteurised milk - milk heated to a definite temperature for a definite time (63 °C for 30 min or 72 °C for 15 s) and promptly cooled to destroy pathogens. (iv) Sterilised milk - milk heated so that all microorganisms and spores are destroyed (in-bottle at about 110-120 °C for 10-20 min, or UHT at 135-150 °C for a few seconds with aseptic packing), so it keeps at room temperature. (v) Homogenised milk - milk forced through a narrow valve at high pressure so the fat globules are broken to less than about 2 µm and the cream does not separate. (vi) Flavoured milk - milk with added sugar, flavouring and colour such as chocolate, strawberry or cardamom, then heat-treated. (vii) Mineralised milk - milk fortified with minerals such as iron, calcium or iodine. (viii) Fermented milk - milk fermented by lactic acid bacteria (sometimes with yeasts), such as curd, yoghurt, kefir and cultured buttermilk. (ix) Toned milk - whole (usually buffalo) milk to which water and skim milk powder are added to lower the fat to about 3% and keep SNF at about 8.5%. (x) Recombined milk - milk made by combining milk fat (butter oil or anhydrous milk fat) with skim milk powder and water."),
    ("5. Draw a flow chart indicating the basic steps in the processing of yoghurt. Describe the batch processing of yoghurt. (5+5)", 10,
     [("Flow chart: raw milk reception → standardisation of fat and SNF (add skim milk powder) → (sugar/ stabiliser) → homogenisation → heat treatment (85-95 °C for 5-30 min) → cooling to 42-45 °C → inoculation with starter (Streptococcus thermophilus + Lactobacillus delbrueckii subsp. bulgaricus, about 2-3%) → filling into cups (set) or incubation in tank (stirred) → incubation at 42-45 °C for 3-6 h to pH about 4.5 → cooling to below 5 °C → (fruit/ flavour, packing) → cold storage", 5),
      ("Batch processing: milk standardised and fortified with SMP, heated in a vat, cooled, inoculated and incubated in the vat (stirred yoghurt) or cups (set yoghurt) until acidity about 0.8-1% lactic acid; curd broken/ stirred and cooled; flavour/ fruit added; packed and stored at 4 °C; shelf life about 2-3 weeks; quality points - hygiene, starter activity, temperature control", 5)],
     "Flow chart (drawn): raw milk → testing and filtration → standardisation of fat and SNF (skim milk powder added to about 14-16% total solids; sugar and stabiliser if used) → homogenisation → heat treatment at 85-95 °C for 5-30 minutes (destroys microorganisms, denatures whey proteins for a firmer gel) → cooling to 42-45 °C → inoculation with 2-3% starter culture (Streptococcus thermophilus and Lactobacillus delbrueckii subsp. bulgaricus) → filling into cups (set yoghurt) or incubation in a tank (stirred yoghurt) → incubation at 42-45 °C for about 3-6 hours until pH about 4.5 (0.8-1% lactic acid) → cooling to below 5 °C → (stirring, fruit or flavour addition, filling for stirred yoghurt) → cold storage at about 4 °C. Batch processing: a single batch of milk is standardised and fortified in a jacketed vat, heated in the same vat to about 90 °C and held, then cooled to the incubation temperature by running cold water through the jacket. The starter culture is mixed in and the milk is either filled into retail cups and incubated in an incubation room (set yoghurt) or left to ferment in the vat (stirred yoghurt). When the required acidity and a firm coagulum are reached, fermentation is stopped by cooling; for stirred yoghurt the coagulum is gently stirred, cooled, mixed with fruit or flavour and filled. The product is stored and distributed at about 4 °C and keeps for about two to three weeks. Good hygiene, an active starter and accurate time-temperature control are essential to avoid weak body, whey separation and off-flavours."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
