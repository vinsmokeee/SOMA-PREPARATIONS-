"""ME Technical Paper III (Subject Specialisation Paper), Food Science, BCSE 2019 - real paper 'Food Technology' (PDF sent by the
founder; exam held 13 October 2019). On the site the subject is Food Science.
Re-laid to the 2025 Food Science layout (the latest): 30 MCQs, five short answers x 4, two 50-mark cases (answer one).
The 2019 paper had four short answers x 5 (each 2+3): each is re-marked to 4 (1+3) and a fifth short answer (marked new,
modified atmosphere packaging) is added. Case question marks are as printed (Case I 10+10+10+10+10, with Q4 5+5 and
Q5 3+5+2; Case II 13+12+9+16). Sub-parts in case questions written as (i), (ii).
Repeats: none found against the live Food Science bank. MCQ 6 (cow milk is yellow because of beta carotene) tests the same
fact as the 2024 MCQ on the yellow colour of milk fat (carotenoid) but with a different stem and options - kept.
Replaced by new MCQs (marked new): 1 (enrichment vs fortification - textbooks define the two terms differently, both
defensible), 7 (strategies to reduce food-manufacturing waste - options b, c and d all reduce waste; no single answer),
16 (what happens when KMS is added - 'gives out SO2' and 'all of the above' both keyed in common sources), 19 (stem is
garbled; pectic acid vs protopectin both arguable).
Fixes: MCQ 3 'Aectaldehyde' -> 'Acetaldehyde'; MCQ 12 stem grammar (trimethylamine oxide reduced to trimethylamine); MCQ 11 'Sequest-rants' -> 'Sequestrants'; MCQ 13 'Palmatic' -> 'Palmitic';
MCQ 17 'soyebean' -> 'soybean'; MCQ 18 options 'Benedict's / Barfoed's / Bial's / Seliwanoff's test'; MCQ 23 stem says
'virus' but option b is a bacterium (left as printed, key a); MCQ 27 'Pipperin' -> 'Piperine', 'Euginol' -> 'Eugenol'.
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food Science): BCSE 2019, batch 1"
GROUP_TAG = "foodsci2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
ADDS_TO_PAPER = True  # 2025 is the latest Food Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food Science"

MCQ = r"""[
{
"n": 1,
"stem": "Addition to the food of one or more dietary essentials in amounts higher than those present in the food in the natural state is called",
"opts": [
"Enrichment",
"Fortification",
"Restoration",
"None of the above."
]
},
{
"n": 2,
"stem": "Tocopherol is the chemical name of vitamin _____________.",
"opts": [
"vitamin A",
"vitamin C",
"vitamin D",
"vitamin E"
]
},
{
"n": 3,
"stem": "In the liver, alcohol is converted into:",
"opts": [
"Caffeine",
"Acetone",
"Aectaldehyde",
"All of the above."
]
},
{
"n": 4,
"stem": "Bacteria that can live with or without oxygen are called",
"opts": [
"Facultative anaerobes",
"Autotrophic anaerobes",
"Obligate anaerobes",
"Hilotrophic anaerobes"
]
},
{
"n": 5,
"stem": "Saturated fatty acids",
"opts": [
"elevate blood cholesterol.",
"minimize the level of blood cholesterol.",
"has no effect.",
"None of the above."
]
},
{
"n": 6,
"stem": "Cow milk is yellow in color due to the presence of",
"opts": [
"Riboflavin",
"Xanthophenol",
"Beta carotene",
"None of the above."
]
},
{
"n": 7,
"stem": "Strategies that reduce the amount of waste from food manufacturing and improve the sustainability of food production systems include",
"opts": [
"reducing the manufacture of foods that produce greenhouse gases.",
"discounting the price of unsold food and donating it to charity.",
"developing new food products from the waste left from food processing.",
"increasing the use of waste as fertilizer for organic farming."
]
},
{
"n": 8,
"stem": "Refractometer is used for the analysis of",
"opts": [
"TSS",
"Ash content",
"Moisture",
"Fat"
]
},
{
"n": 9,
"stem": "Proteases are used for degradation of",
"opts": [
"Polypeptides",
"Fats",
"Carbohydrates",
"Nucleic acid"
]
},
{
"n": 10,
"stem": "Bacterial growth occur maximum at temperature of",
"opts": [
"20°C",
"5°C",
"100°C",
"37°C"
]
},
{
"n": 11,
"stem": "A food additive causing the classical symptoms of the Chinese Restaurant Syndrome is",
"opts": [
"Monosodium glutamate",
"Anticaking agents",
"Sequest-rants",
"Buffering agents"
]
},
{
"n": 12,
"stem": "Trimethyl amine oxide is reduced to trimethyl amine is an indicator of",
"opts": [
"Meat spoilage",
"Egg spoilage",
"Fish spoilage",
"Poultry spoilage"
]
},
{
"n": 13,
"stem": "Which of the following is polyunsaturated fatty acid?",
"opts": [
"Palmatic acid",
"Butyric acid",
"Arachidonic acid",
"None of the above."
]
},
{
"n": 14,
"stem": "Papain and bromelain are used in",
"opts": [
"Beverages industry",
"Milk industry",
"Meat industry",
"Bakery"
]
},
{
"n": 15,
"stem": "The first enzyme to be purified and crystallized was",
"opts": [
"Urease",
"Diastase",
"Insulin",
"Zymase"
]
},
{
"n": 16,
"stem": "What happens when Potassium Metabisulphate (KMS) is added as a preservative?",
"opts": [
"Gives out sulpher dioxide.",
"Gas collects on top.",
"Prevents entry of micro-organism.",
"All of the above"
]
},
{
"n": 17,
"stem": "Tempeh is a highly popular soyebean preparation in",
"opts": [
"Indonesia",
"Japan",
"China",
"Africa"
]
},
{
"n": 18,
"stem": "Ketose like fructose is distinguished from other sugar by",
"opts": [
"Benedicts",
"Barfodes",
"Bialis test",
"Selliwanoffs"
]
},
{
"n": 19,
"stem": "The non-methylated galacturonic with polymers found in immature fruit is",
"opts": [
"Protopectin",
"Pectic",
"Pectinic acid",
"Pectin"
]
},
{
"n": 20,
"stem": "Commercial food producers are legally obliged to produce food that is",
"opts": [
"consistently available and convenient.",
"safe to consume and labelled correctly.",
"labelled correctly and consistently available.",
"safe to consume and convenient."
]
},
{
"n": 21,
"stem": "The measure of the availability of water molecules to enter into microbial, enzymatic or chemical reactions is",
"opts": [
"Moisture content",
"Water activity",
"Bound water",
"Relative humidity"
]
},
{
"n": 22,
"stem": "Which condition is common to meats that are frozen before rigor mortis is established?",
"opts": [
"Pale Soft Exudative (PSE)",
"Cold shortening",
"Pre-rigor",
"Dark Firm Dry (DFD)"
]
},
{
"n": 23,
"stem": "The virus most often linked to food handlers is",
"opts": [
"Hepatitis A",
"Salmonella",
"Claviceps",
"Hepatitis C"
]
},
{
"n": 24,
"stem": "In a product like bread, why is calcium propionate used?",
"opts": [
"Antioxidant",
"Dough strengthener",
"Emulsifier",
"Antimicrobial agent"
]
},
{
"n": 25,
"stem": "The principle behind the application of several treatments to prevent bacterial growth is",
"opts": [
"the hurdle effect.",
"the inhibitory effect.",
"the antimicrobial principle.",
"the inhibitory principles."
]
},
{
"n": 26,
"stem": "A phospholipid in egg yolk that is very effective emulsifying agent is",
"opts": [
"Lecithin",
"Calcium propionate",
"Glyceryl monostearate",
"Ethanol amine"
]
},
{
"n": 27,
"stem": "The pungent principle in chili is an alkaloid called",
"opts": [
"Pipperin",
"Capsaicin",
"Curcumin",
"Euginol"
]
},
{
"n": 28,
"stem": "Nutritive value of proteins of legumes is improved by",
"opts": [
"Diet planning",
"Eating raw",
"Heat processing",
"None of the above."
]
},
{
"n": 29,
"stem": "Which drug is present in cola drinks?",
"opts": [
"Valium",
"Cocaine",
"Opiate",
"Caffeine"
]
},
{
"n": 30,
"stem": "A free trade agreement allows trade",
"opts": [
"without the use of barriers such as tariffs, subsidies and embargoes.",
"with farmers in developing countries offering a fair price for crops.",
"without tariffs or taxes added to the cost of exported goods only.",
"to secure income and support sustainable farming practices."
]
}
]
"""

FIX = {3: {"opts": ["Caffeine", "Acetone", "Acetaldehyde", "All of the above."]},
       11: {"opts": ["Monosodium glutamate", "Anticaking agents", "Sequestrants", "Buffering agents"]},
       12: {"stem": "Reduction of trimethylamine oxide to trimethylamine is an indicator of"},
       13: {"opts": ["Palmitic acid", "Butyric acid", "Arachidonic acid", "None of the above."]},
       17: {"stem": "Tempeh is a highly popular soybean preparation in"},
       18: {"opts": ["Benedict's test", "Barfoed's test", "Bial's test", "Seliwanoff's test"]},
       27: {"opts": ["Piperine", "Capsaicin", "Curcumin", "Eugenol"]}}
KEY = {
    2: ("d", "Tocopherols are the chemical form of vitamin E."),
    3: ("c", "Alcohol dehydrogenase in the liver converts ethanol to acetaldehyde, which is then oxidised to acetate."),
    4: ("a", "Facultative anaerobes grow with oxygen (aerobic respiration) or without it (fermentation)."),
    5: ("a", "Saturated fatty acids raise blood (LDL) cholesterol."),
    6: ("c", "Cow milk fat is yellowish because of beta-carotene from green fodder (buffalo milk is whiter)."),
    8: ("a", "A refractometer measures the refractive index, read as total soluble solids (TSS, °Brix)."),
    9: ("a", "Proteases hydrolyse the peptide bonds of proteins and polypeptides."),
    10: ("d", "Most food-borne pathogens are mesophiles that grow fastest near body temperature, 37 °C."),
    11: ("a", "Monosodium glutamate (MSG) was linked with the 'Chinese restaurant syndrome' (headache, flushing, sweating)."),
    12: ("c", "Bacteria in fish reduce trimethylamine oxide to trimethylamine, giving the 'fishy' smell of spoilage."),
    13: ("c", "Arachidonic acid (20:4) has four double bonds; palmitic and butyric acids are saturated."),
    14: ("c", "Papain (papaya) and bromelain (pineapple) are proteases used to tenderise meat."),
    15: ("a", "James Sumner crystallised urease in 1926, the first enzyme to be crystallised."),
    17: ("a", "Tempeh is a fermented soybean cake from Indonesia (Java), made with Rhizopus mould."),
    18: ("d", "Seliwanoff's test (resorcinol and HCl) gives a quick red colour with ketoses such as fructose."),
    20: ("b", "Food law requires food to be safe to eat and correctly labelled; availability and convenience are not legal duties."),
    21: ("b", "Water activity (aw) measures the water available for microbial growth and chemical and enzymatic reactions."),
    22: ("b", "Meat chilled or frozen before rigor sets in contracts strongly (cold shortening; thaw rigor on thawing) and becomes tough."),
    23: ("a", "Hepatitis A virus is commonly spread to food by infected food handlers (faecal-oral route)."),
    24: ("d", "Calcium propionate is an antimicrobial (mould inhibitor) used in bread."),
    25: ("a", "Combining several mild preservation factors (aw, pH, temperature, preservatives) is the hurdle effect."),
    26: ("a", "Lecithin (phosphatidylcholine) in egg yolk is a strong natural emulsifier, e.g. in mayonnaise."),
    27: ("b", "Capsaicin is the pungent principle of chilli."),
    28: ("c", "Heat processing destroys trypsin inhibitors and other anti-nutrients in legumes, improving protein digestibility."),
    29: ("d", "Cola drinks contain caffeine (from the cola nut or added)."),
    30: ("a", "A free trade agreement removes trade barriers such as tariffs, quotas, subsidies and embargoes between the partners."),
}
T = TOPIC


def _new(x):
    return dict(x, real=False, new=True)


Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Double fortified salt (DFS), used in some national nutrition programmes, is common salt fortified with iodine and",
            ["Iron", "Calcium", "Zinc", "Vitamin A"], "a",
            "Double fortified salt carries iodine (against goitre) and iron (against anaemia)."),
    new_mcq(2, T, "Peels and seeds left over from mango pulp processing are a rich source of which compound that can be recovered as a by-product?",
            ["Pectin", "Casein", "Gluten", "Collagen"], "a",
            "Fruit peels (mango, citrus, apple pomace) contain pectin, which is extracted and used as a gelling agent."),
    new_mcq(3, T, "Potassium metabisulphite (KMS) acts as a preservative in fruit juices and squashes because it releases",
            ["Carbon dioxide", "Sulphur dioxide", "Benzoic acid", "Nitrogen"], "b",
            "KMS releases sulphur dioxide in acid products; SO₂ inhibits moulds, yeasts and bacteria (it is not used in coloured juices as it bleaches anthocyanins)."),
    new_mcq(4, T, "Pectin consists mainly of chains of which partly methylated sugar acid?",
            ["Glucuronic acid", "Galacturonic acid", "Gluconic acid", "Lactic acid"], "b",
            "Pectin is a polymer of D-galacturonic acid, partly esterified with methanol; the degree of methylation decides how it gels."),
    saq(1, T, "Answer the following on pack-house operations for fruits and vegetables.\na) What are pack-house operations in the post-harvest handling and management of fruits and vegetables? (1 mark)\nb) Explain any six major operations in the pack house. (3 marks)",
        [("a) Pack-house operations: the series of handling steps done at a pack house between harvest and dispatch to prepare produce for market - to keep quality, reduce losses and extend shelf life", 1),
         ("b) Any six explained (0.5 each): receiving/ dumping (gentle, in shade or water); pre-cooling (removing field heat - hydro-cooling, forced air); washing/ cleaning and disinfection (chlorinated water); trimming/ curing; sorting (removing damaged, diseased, immature produce); grading (by size, colour, weight, quality standards); waxing/ coating and fungicide treatment; ripening/ degreening (ethylene) where needed; packing in suitable containers/ packaging; labelling; palletising, cold storage and dispatch", 3)],
        "a) Pack-house operations are the handling steps carried out in a pack house (packing shed) between harvest and dispatch, in which fruits and vegetables are cleaned, selected, treated and packed so that they reach the market in good condition with minimum loss and maximum shelf life.\nb) Six major operations: (1) Receiving and pre-cooling - produce is unloaded gently in shade and the field heat is removed quickly by hydro-cooling, forced-air cooling or room cooling, slowing respiration and decay. (2) Washing and cleaning - soil, dust, latex and residues are removed with clean (often chlorinated) water, followed by drying. (3) Sorting - damaged, diseased, deformed, over-ripe and immature produce is removed so it does not spread rot. (4) Grading - produce is separated into uniform classes by size, weight, colour and quality according to market or national standards, which fetches better prices. (5) Treatment - waxing or edible coating to reduce moisture loss, approved fungicide or hot-water treatment against decay, curing (e.g. potato, onion) or ethylene ripening/ degreening (e.g. banana, citrus) where needed. (6) Packing, labelling and storage - packing in clean, ventilated, strong containers (crates, corrugated boxes) of standard size with cushioning, labelling with variety, grade, weight and origin, then palletising, cold storage and dispatch in refrigerated transport.", marks=4),
    saq(2, T, "Answer the following on the sensory attributes of food.\na) What are the sensory attributes of a food product? (1 mark)\nb) Explain in detail the appearance of food as a sensory attribute. (3 marks)",
        [("a) Sensory attributes: appearance, flavour (taste and aroma/ odour), texture (and mouthfeel) and sound, perceived by sight, taste, smell, touch and hearing", 1),
         ("b) Appearance: first attribute perceived, decides acceptance/ expectation; includes colour (hue, intensity, uniformity - indicates ripeness, freshness, doneness, defects), size and shape, surface texture/ gloss, translucency/ clarity or turbidity, consistency/ viscosity, defects (bruises, spots, foreign matter); measured visually by panel or with colorimeters (L*a*b*); affects perceived flavour", 3)],
        "a) The sensory attributes of a food product are its appearance, flavour (taste and aroma or odour), texture (including mouthfeel and consistency) and sound (for example the crunch of a chip), which are perceived by the senses of sight, taste, smell, touch and hearing.\nb) Appearance is the first attribute a consumer perceives, usually before tasting, and it often decides whether the food is bought or eaten and what flavour is expected. It includes: colour - its hue, intensity and uniformity, which indicate ripeness, freshness, degree of cooking and spoilage (e.g. browning of cut apples, greying of meat); size and shape - uniformity and correct form (e.g. graded fruit, evenly cut fries); surface characteristics - gloss or dullness, smoothness, roughness, wrinkles; transparency, clarity or turbidity of liquids (clear juice, cloudy beer); consistency and viscosity seen when the food is poured or spread; and defects such as bruises, spots, cracks, mould or foreign matter. Appearance strongly influences other sensory judgements - a wrongly coloured drink may be identified as the wrong flavour - so it is controlled in product development and quality control, using trained panels under standard lighting and instruments such as colorimeters (L*, a*, b* values).", marks=4),
    saq(3, T, "Answer the following on microorganisms in food.\na) Explain the importance of microorganisms in food. (1 mark)\nb) What are the factors affecting microbial behaviour in food? (3 marks)",
        [("a) Importance: beneficial - fermentation (curd, cheese, bread, alcohol, vinegar, pickles), probiotics, production of enzymes, vitamins, additives; harmful - spoilage and food-borne disease (infection, intoxication); used as indicators of hygiene", 1),
         ("b) Intrinsic factors: pH, water activity (aw), oxidation-reduction potential, nutrient content, antimicrobial constituents, biological structure (1.5); extrinsic factors: temperature of storage, relative humidity, gaseous atmosphere (O₂, CO₂), presence and activity of other microorganisms; implicit/ processing factors (1.5)", 3)],
        "a) Microorganisms are important in food in three ways. Beneficial: bacteria, yeasts and moulds are used to make fermented foods such as curd, cheese, yoghurt, bread, beer, wine, vinegar, soy sauce and pickles, and as probiotics; they also produce enzymes, vitamins, amino acids and other food ingredients. Harmful: they cause spoilage, changing the colour, flavour and texture of food and causing economic loss, and pathogens cause food-borne infections and intoxications. They are also used as indicators of hygiene and food safety.\nb) Microbial growth and survival in food depend on: intrinsic factors (properties of the food) - pH (most bacteria prefer near neutral; acid foods favour moulds and yeasts), water activity (most bacteria need aw above about 0.91), oxidation-reduction (redox) potential, nutrient content, natural antimicrobial substances (lysozyme in eggs, essential oils in spices) and biological structures such as shells, skins and rinds; extrinsic factors (the storage environment) - temperature (psychrotrophs, mesophiles, thermophiles; the danger zone 5-63 °C), relative humidity of storage, and the gaseous atmosphere (oxygen, carbon dioxide, modified atmospheres); and implicit factors - the growth rate of the organisms and interactions between the microorganisms present (competition, antagonism, synergism), together with processing factors such as heating, slicing and preservatives.", marks=4),
    saq(4, T, "Answer the following on food irradiation.\na) What is food irradiation? (1 mark)\nb) Give six examples of foods irradiated, each with its purpose. (3 marks)",
        [("a) Food irradiation: exposing food to controlled doses of ionising radiation (gamma rays from Co-60/ Cs-137, electron beams or X-rays) to destroy or inactivate microorganisms and insects, inhibit sprouting and delay ripening, without making the food radioactive; dose measured in kGy", 1),
         ("b) Any six with purpose (0.5 each): potatoes, onions, garlic - inhibit sprouting (low dose < 0.15 kGy); grains, pulses, flour, dried fruit - insect disinfestation; mangoes, papayas, other fruit - quarantine (fruit fly) and delay of ripening; spices, herbs and seasonings - reduce microbial load (decontamination); meat, poultry, seafood (shrimp, frozen fish) - destroy pathogens such as Salmonella, E. coli O157:H7 and Listeria; strawberries, mushrooms - extend shelf life; sterilised meals for hospital patients and astronauts", 3)],
        "a) Food irradiation is a non-thermal preservation process in which food is exposed to a controlled dose of ionising radiation - gamma rays from cobalt-60 (or caesium-137), high-energy electron beams or X-rays. The radiation damages the DNA of microorganisms, insects and parasites and slows physiological processes such as sprouting and ripening, while the food does not become radioactive and its temperature hardly rises. Doses are measured in kilograys (kGy): low (below 1 kGy), medium (1-10 kGy) and high (above 10 kGy).\nb) Examples: (1) potatoes, (2) onions and garlic - low doses inhibit sprouting during storage; (3) cereals, pulses and flour - disinfestation of insects in storage; (4) mangoes and papayas - quarantine treatment against fruit flies and delay of ripening for export; (5) spices, herbs and dried vegetable seasonings - medium doses reduce bacteria and moulds without heat that would destroy flavour; (6) poultry, meat and seafood such as shrimps and frozen fish - destroy pathogens like Salmonella, Campylobacter, E. coli O157:H7 and Listeria and extend shelf life; also strawberries and mushrooms for longer shelf life, and high-dose sterilised meals for immunocompromised hospital patients and astronauts.", marks=4),
    _new(saq(5, T, "Answer the following on modified atmosphere packaging.\na) What is modified atmosphere packaging (MAP)? (1 mark)\nb) Explain the role of carbon dioxide, oxygen and nitrogen in MAP, with one food example. (3 marks)",
        [("a) MAP: packing food in a gas mixture different from air (changed proportions of O₂, CO₂, N₂) inside a package of suitable barrier film, sealed, to slow microbial growth, respiration and oxidation and extend shelf life", 1),
         ("b) CO₂: main antimicrobial gas - inhibits aerobic bacteria and moulds, dissolves in the food (may cause pack collapse, sour taste) (1); O₂: kept low to slow oxidation, respiration and aerobic spoilage, but kept high in red-meat packs to keep the bright red oxymyoglobin colour and some O₂ for fresh produce to avoid anaerobic respiration (1); N₂: inert filler gas - replaces oxygen, prevents pack collapse, reduces rancidity; examples: snacks/ coffee (N₂), red meat (high O₂ + CO₂), cheese, bakery, cut salads (1)", 3)],
        "a) Modified atmosphere packaging (MAP) is the packaging of food in an atmosphere different from normal air: the air in the pack is removed and replaced with a chosen gas mixture, usually of carbon dioxide, oxygen and nitrogen, and the pack is sealed in a film with suitable gas barrier properties. It slows microbial growth, respiration and oxidation and so extends shelf life, usually together with chilled storage.\nb) Carbon dioxide is the main antimicrobial gas: at concentrations above about 20% it inhibits most aerobic spoilage bacteria and moulds; it dissolves in the moisture and fat of the food, which can cause the pack to collapse or a slightly sour taste. Oxygen is normally kept as low as possible to slow oxidative rancidity, respiration and the growth of aerobic organisms, but for red meat a high oxygen level (about 70%) is used to keep the bright red oxymyoglobin colour, and fresh fruits and vegetables need some oxygen to avoid anaerobic respiration and off-flavours. Nitrogen is an inert filler gas: it displaces oxygen, prevents oxidation, and keeps the pack from collapsing when CO₂ dissolves. Examples: potato chips and roasted coffee are flushed with nitrogen; fresh red meat is packed in about 70% O₂ + 30% CO₂; hard cheese and bakery products in CO₂/N₂ mixtures; and cut salads in low-O₂ packs.", marks=4)),
]
C1 = """CASE I
Humankind has always been interested in food. The science of functional foods is the convergence of two major events in our lives - diet and health. The association between food and disease is widely recognized as the bedrock of preventive nutrition. The concept of 'functional foods' is often cited as a newly emerging field."""
C2 = """CASE II
Sensory evaluation is a scientific discipline that analyses and measures human response to the composition and nature of food and drinks. It does not just deal with "likes and dislikes", "OK or not OK" but the process scientifically elicits, measures, analyses and interprets psychological and/or physiological responses to physical stimuli produced by a food product."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Explain the concept of functional food and recent developments worldwide.", 10,
     [("Concept: foods or food ingredients that give a health benefit beyond basic nutrition (reduce disease risk, improve body function); conventional foods, fortified/ enriched/ enhanced foods; consumed as part of the normal diet; difference from nutraceuticals/ supplements", 4),
      ("Origin: Japan in the 1980s - FOSHU (Foods for Specified Health Uses, 1991) regulation; spread to Europe (FUFOSE, EFSA health claims) and USA (FDA health claims)", 2),
      ("Recent developments: probiotics and prebiotics, omega-3 enriched foods, plant sterol spreads, fortified cereals, sports and energy drinks, gut-health and immunity products, personalised nutrition/ nutrigenomics, bioactive peptides, encapsulation technologies, clean-label plant-based foods; fast-growing global market; stricter regulation of health claims", 4)],
     "Functional foods are foods or food ingredients that, beyond supplying basic nutrients, provide a scientifically demonstrated benefit to one or more body functions, improving health and well-being or reducing the risk of disease, and are eaten as part of a normal diet (not as pills or capsules, which are supplements or nutraceuticals). They may be conventional foods naturally rich in bioactive compounds (oats, tomatoes, green tea, fish), modified foods - fortified, enriched or enhanced (iodised salt, omega-3 eggs, calcium-fortified juice) - or specially designed products (probiotic yoghurt, plant-sterol spreads). The concept started in Japan in the 1980s, where the government introduced the FOSHU (Foods for Specified Health Uses) approval system in 1991. It spread to Europe, where the FUFOSE project defined functional foods and EFSA now evaluates health claims, and to the USA and other countries, where health and structure-function claims are regulated. Recent developments worldwide: rapid growth of a large global market; probiotic and prebiotic products for gut health and immunity; omega-3, vitamin D and plant-sterol enriched foods for heart and bone health; low-glycaemic, high-fibre and reduced-sugar foods for diabetes and obesity; sports, energy and cognitive-health drinks; bioactive peptides from milk and fish; plant-based and clean-label products; microencapsulation to protect sensitive ingredients; and personalised nutrition based on nutrigenomics and the microbiome - together with stricter, evidence-based rules on health claims."),
    ("2. Explain the opportunities in the development of functional food products.", 10,
     [("Market and consumer opportunities: rising lifestyle diseases (diabetes, heart disease, obesity), ageing populations, health-conscious consumers willing to pay premium prices; growing global market", 3),
      ("Raw material opportunities: traditional and indigenous foods rich in bioactives (e.g. buckwheat, red rice, quinoa, cordyceps, seabuckthorn, turmeric, millets), by-products of processing as sources of fibre, polyphenols and peptides", 3),
      ("Technology and research opportunities: new ingredients (probiotics, prebiotics, omega-3, peptides), encapsulation, fortification, biotechnology, clinical testing; product formats (beverages, bakery, dairy, snacks)", 2),
      ("Business and public health: value addition, rural income and exports, start-ups and branding (organic/ natural), public health nutrition (fortified foods for deficiencies), collaboration of industry, research and government; supportive regulation", 2)],
     "Opportunities in developing functional foods include: (1) A growing market - lifestyle diseases such as diabetes, hypertension, heart disease and obesity are rising, populations are ageing and consumers are increasingly health conscious and willing to pay more for foods with proven benefits, so the global functional food market is growing fast. (2) Raw materials - many traditional and indigenous foods are naturally rich in bioactive compounds and can be developed into functional products, for example in Bhutan buckwheat, red rice, millets, seabuckthorn, cordyceps, turmeric, chillies and medicinal plants; processing by-products such as fruit peels, bran and whey can be turned into fibre, polyphenol and peptide ingredients. (3) Technology - new ingredients (probiotic strains, prebiotic fibres, omega-3 oils, bioactive peptides, plant sterols), fortification and microencapsulation, biotechnology, and many product formats such as beverages, dairy, bakery, cereals and snacks. (4) Research and validation - clinical studies, biomarkers and nutrigenomics open the way to personalised nutrition and scientifically supported health claims. (5) Business and public health - value addition increases farmers' and processors' incomes, creates jobs, start-ups and export products with 'natural/ organic' branding, and fortified foods can address micronutrient deficiencies in the population, through cooperation between industry, research institutions and regulators."),
    ("3. Explain any five roles and health benefits of different functional food components.", 10,
     [("Any five components with source and benefit (2 each): probiotics (curd, yoghurt - gut health, immunity, prevent diarrhoea); prebiotics/ dietary fibre (inulin, oats beta-glucan, whole grains - feed gut bacteria, lower cholesterol, bowel regularity, blood sugar control); omega-3 fatty acids (fish, flaxseed - heart health, brain/ eye development, anti-inflammatory); carotenoids (lycopene in tomato, beta-carotene, lutein - antioxidant, eye health, cancer risk); flavonoids/ polyphenols (tea, cocoa, berries - antioxidant, heart health); plant sterols/ stanols (fortified spreads - lower LDL cholesterol); glucosinolates (broccoli, cabbage - anticancer); bioactive peptides (milk, fish - lower blood pressure); vitamins and minerals in fortified foods; isoflavones (soy - bone health, menopause symptoms)", 10)],
     "(1) Probiotics - live beneficial bacteria such as Lactobacillus and Bifidobacterium in curd, yoghurt and fermented milks; they improve the balance of gut microflora, aid digestion and lactose tolerance, strengthen immunity and help prevent and treat diarrhoea. (2) Prebiotics and dietary fibre - inulin, fructo-oligosaccharides, beta-glucan in oats and barley, whole grains and legumes; they feed the beneficial gut bacteria, improve bowel regularity, lower blood cholesterol and slow sugar absorption, helping to control diabetes and weight. (3) Omega-3 fatty acids - EPA and DHA from fish and fish oil, alpha-linolenic acid from flaxseed and walnuts; they lower triglycerides and the risk of heart disease, are anti-inflammatory and are needed for brain and eye development. (4) Carotenoids - lycopene in tomatoes, beta-carotene in carrots and pumpkins, lutein and zeaxanthin in green leafy vegetables; they are antioxidants that neutralise free radicals, protect the eyes (macular degeneration) and may reduce the risk of some cancers; beta-carotene is also provitamin A. (5) Flavonoids and other polyphenols - catechins in green tea, anthocyanins in berries and red rice, quercetin in onions, polyphenols in cocoa; they are antioxidants and anti-inflammatory and improve blood vessel function and heart health. (6) Plant sterols and stanols - added to spreads and milk; they block cholesterol absorption and lower LDL cholesterol. Others include glucosinolates in cabbage and broccoli (anticancer), bioactive milk peptides (lower blood pressure) and soy isoflavones (bone health and menopausal symptoms)."),
    ("4. Describe in detail with examples under each category of functional food and their benefits:\n(i) Fermented functional food (5 marks)\n(ii) Functional whole food (5 marks)", 10,
     [("(i) Fermented functional foods: produced by microbial fermentation; examples yoghurt, curd/ dahi, kefir, cheese, kimchi, sauerkraut, miso, tempeh, natto, kombucha, idli/ dosa, Bhutanese fermented foods (datshi, zoedey, fermented soybean); benefits - probiotics for gut health and immunity, better digestibility (lactose broken down), increased vitamins (B12, K2, folate), removal of anti-nutrients (phytates), bioactive peptides (lower blood pressure), longer shelf life", 5),
      ("(ii) Functional whole foods: unmodified natural foods with bioactives; examples oats/ barley (beta-glucan - lower cholesterol), tomatoes (lycopene), garlic (allicin - blood pressure, antimicrobial), green tea (catechins), fatty fish (omega-3), nuts, berries (anthocyanins), broccoli (sulforaphane), turmeric (curcumin), whole grains/ buckwheat (rutin), soybean (isoflavones), legumes; benefits - heart health, antioxidant, anticancer, blood sugar control, digestion", 5)],
     "(i) Fermented functional foods are foods transformed by the action of microorganisms (lactic acid bacteria, yeasts, moulds). Examples: yoghurt, curd (dahi), kefir and cheese; fermented vegetables such as kimchi and sauerkraut; fermented soybean products such as miso, tempeh and natto; fermented cereal and legume foods such as idli and dosa; kombucha; and Bhutanese products such as datshi and fermented cheese (zoedey). Benefits: they supply live probiotic bacteria that improve gut health and immunity; fermentation breaks down lactose and complex compounds, making food easier to digest (useful for lactose-intolerant people); it increases some vitamins (B12, folate, vitamin K2) and reduces anti-nutrients such as phytates, improving mineral absorption; it produces bioactive peptides that can lower blood pressure; and the acids formed preserve the food. (ii) Functional whole foods are natural, unmodified foods that contain significant amounts of bioactive compounds. Examples and benefits: oats and barley - beta-glucan fibre lowers blood cholesterol; tomatoes - lycopene, an antioxidant linked to lower prostate cancer risk; garlic - allicin and sulphur compounds that lower blood pressure and cholesterol and are antimicrobial; green tea - catechins (antioxidant, heart health); fatty fish such as salmon - omega-3 fatty acids for heart and brain health; nuts - healthy fats, fibre and vitamin E; berries - anthocyanins; broccoli and cabbage - sulforaphane (anticancer); turmeric - curcumin (anti-inflammatory); buckwheat - rutin, which strengthens blood vessels; soybeans - isoflavones and protein; and whole grains and legumes - fibre that helps control blood sugar and weight."),
    ("5. Answer the following on functional food from animal products.\n(i) Describe functional food from animal products. (3 marks)\n(ii) Explain the roles and health benefits of functional food from meat with examples. (5 marks)\n(iii) Draw future prospects and limitations of functional food. (2 marks)", 10,
     [("(i) Animal-product functional foods: milk and dairy (probiotic yoghurt, fermented milk, CLA, whey/ bioactive peptides, calcium, vitamin D-fortified milk), eggs (omega-3, lutein, selenium-enriched by feeding hens), fish and seafood (omega-3 EPA/ DHA), meat (CLA, carnosine, enriched products)", 3),
      ("(ii) Functional meat: naturally contains bioactives - conjugated linoleic acid (anticancer, body fat), carnosine and anserine (antioxidant), L-carnitine (fat metabolism), haem iron, zinc, B12, CoQ10; modified by animal diet (omega-3, vitamin E, selenium) or reformulation (reduced fat/ salt, added fibre, plant sterols, probiotics in fermented sausages, natural antioxidants); benefits - less anaemia, heart health, reduced intake of fat and salt", 5),
      ("(iii) Prospects: growing demand, personalised nutrition, new ingredients and technologies; limitations: need for scientific proof and regulation of claims, high cost, stability and taste of ingredients, consumer scepticism, risk of overconsumption", 2)],
     "(i) Functional foods from animal products include milk and dairy products - probiotic yoghurt and fermented milks, milk with added vitamin D, calcium or omega-3, whey proteins and bioactive milk peptides, and milk fat with conjugated linoleic acid (CLA); eggs enriched with omega-3 fatty acids, lutein, vitamin E or selenium by changing the hens' feed; and fish and seafood rich in omega-3 fatty acids EPA and DHA. (ii) Meat as a functional food: meat naturally contains bioactive compounds - conjugated linoleic acid (especially in ruminant meat), which may have anticancer effects and reduce body fat; the dipeptides carnosine and anserine, which are antioxidants; L-carnitine, which helps fat metabolism; coenzyme Q10; and well-absorbed haem iron, zinc and vitamin B12 that prevent anaemia. Meat can be made more functional (a) by changing the animal's diet, for example feeding linseed or fish oil to raise omega-3 levels, or vitamin E and selenium; and (b) by reformulating meat products - reducing fat, salt and nitrite, replacing animal fat with vegetable oils rich in unsaturated fatty acids, adding dietary fibre, plant sterols or natural antioxidants from herbs and spices, and using probiotic cultures in fermented sausages. Benefits include better heart health, lower intake of saturated fat and salt, and prevention of iron and B12 deficiency. (iii) Future prospects: demand is growing because of lifestyle diseases and ageing populations, and new ingredients, encapsulation, biotechnology and personalised nutrition will bring new products. Limitations: health benefits must be proven by clinical studies and claims are strictly regulated; products can be expensive; added ingredients may affect taste, colour and shelf life (e.g. oxidation of omega-3); consumers may distrust claims; and functional foods cannot replace a balanced diet."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Answer the following on sensory evaluation.\n(i) What do you understand by the term 'Sensory Evaluation' of a food product? (2 marks)\n(ii) Why is it important? (3 marks)\n(iii) Explain the steps in developing a sensory analysis test/ study. (8 marks)", 13,
     [("(i) Definition: a scientific discipline used to evoke, measure, analyse and interpret reactions to the characteristics of foods as perceived by the senses of sight, smell, taste, touch and hearing (IFT)", 2),
      ("(ii) Importance: product development and reformulation, quality control and consistency, shelf-life studies, consumer acceptance and preference/ market research, comparing with competitors, cost reduction (ingredient change without detectable difference), linking with instrumental measurements, detection of off-flavours/ taints", 3),
      ("(iii) Steps: define the objective/ problem; choose the test method (discrimination, descriptive, affective); select and train panelists (number, screening); prepare samples uniformly (size, temperature, coding with 3-digit random numbers, randomised/ balanced order); set test conditions (sensory booths, lighting, no odours, palate cleansers); design the score sheet/ questionnaire and scales; conduct the test; analyse data statistically (ANOVA, t-test, binomial tables); interpret and report results and decide", 8)],
     "(i) Sensory evaluation is the scientific discipline used to evoke, measure, analyse and interpret reactions to those characteristics of foods and materials as they are perceived by the senses of sight, smell, taste, touch and hearing (Institute of Food Technologists). It uses people as measuring instruments under controlled conditions and statistical analysis. (ii) It is important because: it guides new product development and reformulation; it is used in quality control to keep products consistent and to detect off-flavours and taints; it is used to determine shelf life; it measures consumer acceptance and preference before launch and compares products with competitors; it shows whether a cheaper ingredient or new process can be used without a detectable difference; and it helps relate instrumental measurements to what people actually perceive. (iii) Steps in developing a sensory test: (1) define the objective - what question must be answered (is there a difference, what is the difference, which is preferred); (2) choose the appropriate test - discrimination, descriptive or affective; (3) select panelists - screened and trained panels for analytical tests (about 8-12 for descriptive, 20-40 for difference tests), and untrained consumers (50-100 or more) for acceptance tests; train them as needed; (4) prepare samples - same size, quantity and temperature, served in identical containers, coded with random three-digit numbers and presented in a randomised or balanced order; (5) control the test environment - individual booths, neutral colours and standard lighting, free from noise and odours, water or crackers to cleanse the palate, suitable time of day; (6) design the score sheet with clear instructions and scales (e.g. 9-point hedonic scale); (7) conduct the test; (8) analyse the results with suitable statistics (binomial tables, t-test, ANOVA) and (9) interpret, report and make decisions."),
    ("2. Answer the following on the senses.\n(i) Name the sense organs responsible for sensory analysis of a food product. (2 marks)\n(ii) Explain how each sense organ perceives different characteristics of food. (10 marks)", 12,
     [("(i) Eyes (sight), nose (smell/ olfaction), tongue and mouth (taste/ gustation), skin, fingers and mouth (touch/ kinaesthesis, trigeminal sense), ears (hearing)", 2),
      ("(ii) Sight: light receptors (rods and cones) in the retina perceive appearance - colour, size, shape, gloss, clarity, defects; first impression and expectation", 2),
      ("(ii) Smell: volatile compounds reach olfactory receptors in the nasal cavity directly (orthonasal) or from the mouth (retronasal); aroma and most of what is called flavour; very sensitive, adapts quickly", 2),
      ("(ii) Taste: taste buds on papillae of the tongue detect water-soluble compounds - sweet, sour, salty, bitter, umami; with smell and trigeminal sensations gives flavour", 2),
      ("(ii) Touch/ somesthesis: receptors in the mouth, teeth, lips, fingers and muscles perceive texture - hardness, chewiness, crispness, viscosity, mouthfeel, temperature; trigeminal nerve perceives pungency/ chemical irritation (chilli heat, cooling of menthol, carbonation)", 2),
      ("(ii) Hearing: ears perceive sounds during biting and chewing - crispness, crunchiness, crackling, fizz; signals freshness", 2)],
     "(i) The sense organs used in sensory analysis are the eyes (sight), the nose (smell), the tongue and mouth (taste), the skin, mouth and muscles (touch, including the trigeminal sense) and the ears (hearing). (ii) Sight: light reflected or transmitted by the food stimulates the rods and cones of the retina, so we perceive appearance - colour, size, shape, surface gloss, clarity or turbidity and defects; this gives the first impression and creates expectations about flavour and quality. Smell: volatile aroma compounds reach the olfactory receptors high in the nasal cavity either directly through the nostrils when we sniff (orthonasal) or from the back of the mouth while eating (retronasal); smell can detect very low concentrations, distinguishes thousands of odours and accounts for most of what we call 'flavour', but it fatigues and adapts quickly. Taste: water-soluble substances dissolved in saliva stimulate the taste buds in the papillae of the tongue, palate and throat, which detect the basic tastes sweet, sour, salty, bitter and umami; taste combines with smell and mouth sensations to give flavour. Touch: pressure and movement receptors in the lips, tongue, teeth, jaw muscles and fingers perceive texture - hardness, firmness, chewiness, crispness, smoothness, stickiness, viscosity and mouthfeel - and thermal receptors perceive temperature; the trigeminal nerve senses chemical irritation such as the burn of chilli (capsaicin), the cooling of menthol and the tingle of carbonation. Hearing: the ears perceive the sounds produced when food is bitten and chewed - the crispness of fresh apples and chips, the crunch of crackers, the fizz of carbonated drinks - which signal freshness and texture."),
    ("3. Describe physiological, psychological and cultural factors affecting sensory evaluation of a food product.", 9,
     [("Physiological: adaptation and fatigue of senses, health (cold, illness, medicines), age, hunger/ satiety, smoking, individual sensitivity (e.g. PROP tasters, anosmia), time of day, interactions of tastes (enhancement, suppression)", 3),
      ("Psychological: expectation error, stimulus error, logical error, halo effect, suggestion, error of habituation, contrast and convergence effects, positional/ order bias (first-sample), central tendency error, motivation, mutual suggestion; reduce by random coding, randomisation, isolated booths, training", 3),
      ("Cultural/ social: food habits, traditions and familiarity (e.g. preference for chilli, datshi in Bhutan), religion and taboos, regional cuisines, socioeconomic status, education, advertising and brand, family and peer influence; important in consumer tests and choosing panels", 3)],
     "Physiological factors: the senses adapt and tire with repeated exposure, so later samples are perceived less intensely; health conditions such as colds, allergies, illness and medicines reduce sensitivity; sensitivity declines with age; hunger or fullness changes liking; smoking and strongly flavoured food before testing dull the senses; people differ in sensitivity (some are very sensitive to bitter compounds, some cannot smell certain odours); and tastes interact - sweetness can suppress sourness, salt can enhance sweetness. Psychological factors: expectation error (knowing what a sample is changes the judgement), stimulus error (being influenced by irrelevant cues such as container or colour), logical error and halo effect (rating one attribute because of another), suggestion from other panelists, habituation (giving the same score to a series of samples), contrast and convergence effects (a sample seems better after a poor one), order or positional bias (first sample rated differently), central tendency (avoiding the ends of the scale), and low motivation. They are reduced by coding samples with random three-digit numbers, randomising the order, testing in separate booths and training panelists. Cultural factors: food habits and traditions, familiarity with a product, religious beliefs and food taboos, regional cuisine, socioeconomic status and education, advertising and brand image, and family and peer influence all shape what people expect and like - for example Bhutanese consumers are used to very hot chilli and cheese dishes such as ema datshi, so their liking for pungency differs from that of other populations. Consumer tests must therefore use panels representative of the target market."),
    ("4. Describe the sensory evaluation methods listed below (4 marks each):\n(i) Discriminatory testing\n(ii) Difference testing\n(iii) Descriptive testing\n(iv) Affective testing", 16,
     [("(i) Discriminatory (discrimination) tests: analytical tests to find whether panelists can detect a difference between samples or rank them by an attribute; trained/ screened panel; e.g. paired comparison, ranking, threshold tests; used in quality control and ingredient substitution; analysed by binomial or chi-square tables", 4),
      ("(ii) Difference tests (overall difference): triangle test (3 samples, 2 alike, pick the odd one - chance 1/3), duo-trio test (reference + 2 samples, pick the one matching reference - chance 1/2), paired difference test, two-out-of-five; answer only 'is there a difference', not its size or nature", 4),
      ("(iii) Descriptive tests: trained panel (8-12) identifies and rates the intensity of the sensory attributes of a product; methods - flavour profile, texture profile, Quantitative Descriptive Analysis (QDA, line scales, spider plots), Spectrum method; used for product development, matching competitors, shelf-life", 4),
      ("(iv) Affective tests: untrained consumers (50-100 or more) measure liking or preference/ acceptance; preference tests (paired preference, ranking) and acceptance tests (9-point hedonic scale, facial hedonic for children, JAR scales); used in market research and launch decisions", 4)],
     "(i) Discriminatory (discrimination) testing is the class of analytical sensory tests that determine whether panelists can perceive a difference between products, or in what direction a specific attribute differs. A small screened or trained panel is used, and the results are analysed statistically (binomial or chi-square tables). Examples are paired comparison (which sample is sweeter?), ranking of samples by intensity of an attribute, and threshold tests. They are used in quality control, ingredient substitution and process changes. (ii) Difference testing (overall difference tests) asks only whether there is any perceptible difference between two products. In the triangle test three coded samples are given, two identical and one different, and the panelist picks the odd one (chance probability one in three). In the duo-trio test a reference sample is given with two coded samples and the panelist picks the one matching the reference (chance one in two). The paired difference ('same or different') and two-out-of-five tests are also used. These tests do not tell the size or nature of the difference. (iii) Descriptive testing uses a highly trained panel (usually 8-12 people) to identify the sensory attributes of a product (appearance, aroma, flavour, texture, aftertaste) and rate their intensities on scales, giving a detailed 'sensory profile'. Methods include the Flavour Profile and Texture Profile methods, Quantitative Descriptive Analysis (QDA, with line scales and results shown as spider plots) and the Spectrum method. It is used in product development, matching a competitor's product, shelf-life studies and relating sensory to instrumental data. (iv) Affective testing measures consumers' liking, preference or acceptance of products, using a large group of untrained consumers (often 50-100 or more) representing the target market. Preference tests ask which sample is preferred (paired preference, ranking for preference); acceptance tests rate how much each product is liked, usually on the 9-point hedonic scale (from 'dislike extremely' to 'like extremely'), facial hedonic scales for children, or just-about-right scales. Results guide marketing and product launch decisions."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
