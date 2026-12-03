"""ME Technical Paper III (Subject Specialisation Paper), Food Science, BCSE 2012 - real paper 'Food Sc. & Technology' (PDF
sent by the founder; exam held 14 October 2012). The PDF is a scan with no text layer: every question was typed from the
page images. All 8 pages are present.
Re-laid to the 2025 Food Science layout (the latest): 30 MCQs, five short answers x 4, two 50-mark cases (answer one).
The 2012 paper had four short answers x 5 (2+3, 2+3, 3+2, 5): each is re-marked to 4 (1+3, 1+3, 2+2, 4) and a fifth short
answer (marked new, rancidity) is added. Case marks as printed: Case 1 a 20, b 10, c 10, d 10; Case 2 a 15, b 20, c 15;
each case totals 50. Sub-parts in case questions written as (i), (ii).
Repeats (same question already live for Food Science, recorded as 2012 appearances, NOT loaded and not padded): MCQ 13
(the enzyme that browns cut fruits and vegetables - polyphenol oxidase; same as the live 'The enzyme responsible for
enzymatic browning of cut apples and potato when exposed to air is') and MCQ 18 (orange juice 10% sugar + syrup 60% sugar
to a 15% product by Pearson square - the same calculation as the live 2023 Case I Q4 'You wish to produce a juice with a
final sugar content of 15%...'). So Part I has 28 MCQs here. Kept although similar: MCQ 5 (non-climacteric fruit, orange
- the live MCQ has other options and keys grape).
Replaced by new MCQs (marked new): 6 (ethylene storage compatibility - FAO's group 1 (0-2 C) lists apples and apricots
but not persimmons, while other guides call persimmon ethylene-sensitive; no single defensible pair; FAO Manual for the
preparation and sale of fruits and vegetables, https://www.fao.org/4/ae075e/ae075e16.htm), 12 (which amylopectin chain
'gives the amorphous region' - in the cluster model the amorphous lamellae hold the branch points, not one chain type; no
clear key), 22 (marketing-mix pair 'intended for market positioning' - no single textbook answer), 26 (packaging needs
'oxygen gain protection, water gain or loss protection and volatile barrier' - several food types fit), 28 ('the known
bioactive component' of yoghurt - Lactobacillus and Streptococcus salivarius (subsp. thermophilus) are both yoghurt
bacteria).
Keys checked on the web: MCQ 30 potato dry matter for chips 20-24% (ICAR Potato Journal review 'Potato tuber dry matter: a
critical trait for breeding, processing and productivity', https://epubs.icar.org.in/index.php/PotatoJ/article/view/167694 -
above 20% recommended for chips; processing guides give 20-24%). MCQ 29 keyed inhibition (Gould's classification:
inactivation, inhibition, avoiding recontamination; chilling and freezing inhibit growth). MCQ 9 keyed astringency (not one
of the basic tastes; a 'secondary' mouthfeel sensation).
Fixes: MCQ 3 'Salminella' -> Salmonella; MCQ 15 'Soxhelt', 'Kjedahl' -> Soxhlet, Kjeldahl; SAQ 1 'diary' -> dairy; Case 1
text said the germ contains the protein gluten - corrected (gluten-forming proteins are in the endosperm; the germ holds
fat, protein and vitamins) and noted in the stem; Case 2 printed back fat as '15% water, 80% fat and 30% protein' (125%) -
corrected to 3% protein (the standard textbook example: Toledo, Fundamentals of Food Process Engineering), FLAGGED.
Figures: none needed (the Case 1 a) table is a blank answer layout, described in words).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food Science): BCSE 2012, batch 1"
GROUP_TAG = "foodsci2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
ADDS_TO_PAPER = True  # 2025 is the latest Food Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food Science"

MCQ = r"""[
{"n": 1, "stem": "What are the respective polysaccharides that plants and animals use for storage of food energy?", "opts": ["Starch & Glycogen", "Maltose & Amylose", "Sucrose & Glycogen", "Lactose & homoglycans"]},
{"n": 2, "stem": "_____ is the complex lipids.", "opts": ["Glycerides", "Sterol", "Phospholipids", "Vitamin A"]},
{"n": 3, "stem": "Which is the target microorganism in the food processing industry because of it being the neurotoxin producer?", "opts": ["Salmonella", "Staphylococcus aureus", "Bacillus cereus", "Clostridium botulinum"]},
{"n": 4, "stem": "_____ is the time dependent non-Newtonian fluid.", "opts": ["Shear-thickening", "Ideal Bingham plastic", "Thixotropic", "Shear-thinning"]},
{"n": 5, "stem": "Which fruit is non-climacteric?", "opts": ["Apple", "Orange", "Mango", "Persimmon"]},
{"n": 6, "stem": "Which pairs of fresh products are compatible for storage in terms of ethylene sensitivity?", "opts": ["Apple & Persimmon", "Apricot & Lemon", "Orange and Mango", "Potato and Apple"]},
{"n": 7, "stem": "The lipid oxidation is lesser in the water activity (aw) value range of _____", "opts": ["Less than 0.3 aw", "More than 0.5 aw", "Between 0.3 aw to 0.5 aw", "None of the above"]},
{"n": 8, "stem": "Which enzyme is responsible for the tissue firming of fruits and vegetables?", "opts": ["Amylase", "Lipase", "Polygalacturonase", "Pectin esterase"]},
{"n": 9, "stem": "Which is the secondary taste parameter?", "opts": ["Sweetness", "Bitterness", "Sourness", "Astringency"]},
{"n": 10, "stem": "Which statement is correct in three steps of lipid autoxidation?", "opts": ["Free radical is generated in initiation step", "Peroxy radicals is generated in termination step", "Non-radical products in propagation step", "None of the above"]},
{"n": 11, "stem": "The fat soluble vitamin is", "opts": ["Thiamin", "Retinol", "Folic acid", "Niacin"]},
{"n": 12, "stem": "Which of the chain in amylopectin cluster model gives amorphous region?", "opts": ["A chain that contains only α(1→4) linkages", "B chain that contains α(1→4) and α(1→6) linkages", "C chain that contains α(1→4) and α(1→6) linkages plus a reducing group", "None of the above"]},
{"n": 13, "stem": "_____ enzyme cause the browning of fruits and vegetables", "opts": ["Peroxidase", "Polygalacturonase", "Polyphenoloxidase", "Myrosinase"]},
{"n": 14, "stem": "If 12D process is applied while sterilizing the raw material which contains 1000 spores per container, what will be microbial numbers per container after sterilization?", "opts": ["10^-3", "10^-6", "10^-9", "10^-12"]},
{"n": 15, "stem": "Which method is used for determining the nitrogen?", "opts": ["The Soxhlet method", "The Gerber method", "The Kjeldahl method", "None of the above"]},
{"n": 16, "stem": "In _____, the light absorbance is measured either in a transmission mode for solutions or in a reflectance mode for solids, or even in a combination of both for dispersions.", "opts": ["Infrared spectroscopy", "Microwave spectroscopy", "Fluorescence spectroscopy", "Near infrared spectroscopy"]},
{"n": 17, "stem": "Which type of reaction causes food browning by the direct heating of carbohydrates, particularly sugars and sugar syrups?", "opts": ["Maillard reaction", "Oxidative browning", "Caramelization", "Enzymatic browning"]},
{"n": 18, "stem": "If the orange juice (10% sugar) is mixed with sugar syrup (60% sugar) to get 50 kg of fruit squash (15% sugar), what is the resulting proportion of orange juice and sugar syrup need to be mixed (use Pearson Square)?", "opts": ["10 kg of orange juice and 40 kg of sugar syrup", "45 kg of orange juice and 5 kg of sugar syrup", "35 kg of orange juice and 15 kg of sugar syrup", "None of the above"]},
{"n": 19, "stem": "_____ is the density of material when packed or stacked", "opts": ["True density", "Apparent density", "Material density", "Bulk density"]},
{"n": 20, "stem": "The deficiency caused by lack of vitamin C is _____", "opts": ["Scurvy", "Pellagra", "Beriberi", "Rickets"]},
{"n": 21, "stem": "Which order of statement is correct for marketing plan development?", "opts": ["Market targeting, market segmentation and market positioning", "Market segmentation, market targeting and market positioning", "Market positioning, market segmentation and market targeting", "None of the above"]},
{"n": 22, "stem": "Among the marketing mix variables of product, price, promotion and place, which pair is intended for market positioning?", "opts": ["Price and Product", "Price and Promotion", "Product and Place", "Place and Promotion"]},
{"n": 23, "stem": "Which order of statement is correct for food product development process?", "opts": ["Product strategy development, product design & product process development, product commercialization, product launch and post launch", "Product design & product process development, product launch and post launch, product commercialization, product strategy development", "Product strategy development, product design & product process development, product launch and post launch, product commercialization", "None of the above"]},
{"n": 24, "stem": "In water sorption isotherm, which water layer is strongly bound to the surface of the food?", "opts": ["Monolayer water", "Multilayer water", "Bulk-phase water", "None of the above"]},
{"n": 25, "stem": "Cheese is one of the fermented products and it can be classified under which fermentation type?", "opts": ["Alcohol fermentation", "Acid fermentation", "Bread fermentation", "Peptide fermentation"]},
{"n": 26, "stem": "_____ is the food type that requires oxygen gain protection, water gain or loss protection and good barrier to volatile organics", "opts": ["Canned milk and flesh foods", "Fruit juices and drinks", "Jam, jellies, syrups, pickles, olives and vinegars", "Dried foods"]},
{"n": 27, "stem": "_____ is one of the essential amino acids required for the maintenance of nitrogen balance", "opts": ["Alanine", "Glycine", "Proline", "Lysine"]},
{"n": 28, "stem": "What is the known bioactive component in fermented milk, yogurt?", "opts": ["Lycopene", "Flavonoids", "Lactobacillus sp.", "Streptococcus salivarius sp."]},
{"n": 29, "stem": "In food preservation methods, low temperature storage is grouped under _____", "opts": ["Inactivation", "Inhibition", "Elimination", "None of the above"]},
{"n": 30, "stem": "What is the optimum dry matter requirement for processing potato chips?", "opts": ["In the range 18-20%", "In the range 24-28%", "In the range 20-24%", "None of the above"]}
]"""

KEY = {
    1: ("a", "Plants store energy as starch, animals as glycogen (liver and muscle)."),
    2: ("c", "Phospholipids are complex (compound) lipids: fatty acids and glycerol plus a phosphate group and a base."),
    3: ("d", "Clostridium botulinum produces the deadly botulinum neurotoxin; thermal processes of low-acid canned foods target its spores."),
    4: ("c", "Thixotropic fluids thin with time under constant shear (ketchup, some gels): time-dependent behaviour."),
    5: ("b", "Citrus (orange) is non-climacteric; apple, mango and persimmon are climacteric."),
    7: ("c", "Lipid oxidation is lowest around the monolayer region (aw about 0.3-0.5); it is higher at very low and at higher aw."),
    8: ("d", "Pectin (methyl)esterase de-esterifies pectin; the free carboxyl groups bind calcium, firming the tissue (e.g. low-temperature blanching)."),
    9: ("d", "Sweet, sour, salty and bitter are basic tastes; astringency (puckering, dry mouthfeel) is a secondary sensation."),
    10: ("a", "Initiation forms free (alkyl) radicals; peroxy radicals form in propagation, non-radical products in termination."),
    11: ("b", "Retinol (vitamin A) is fat-soluble; thiamin, folic acid and niacin are water-soluble B vitamins."),
    14: ("c", "12D reduces the count by 10^12: 10^3 x 10^-12 = 10^-9 spores per container."),
    15: ("c", "The Kjeldahl method determines nitrogen (protein = N x factor); Soxhlet measures fat, Gerber milk fat."),
    16: ("d", "NIR spectroscopy works in transmission (liquids), reflectance (solids) or transflectance (dispersions)."),
    17: ("c", "Caramelisation is browning from heating sugars alone; Maillard needs amino groups."),
    19: ("d", "Bulk density is mass per volume of the material as packed or stacked, including the spaces between pieces."),
    20: ("a", "Vitamin C deficiency causes scurvy."),
    21: ("b", "Segmentation, then targeting, then positioning (STP)."),
    23: ("a", "Strategy, design and process development, commercialisation, then launch and post-launch review."),
    24: ("a", "Monolayer water is the most strongly bound, adsorbed directly on polar sites."),
    25: ("b", "Cheese relies on lactic acid fermentation of lactose by lactic acid bacteria."),
    27: ("d", "Lysine is essential; alanine, glycine and proline are made by the body."),
    29: ("b", "Chilling and freezing inhibit (slow or stop) microbial growth and enzyme activity rather than kill microbes."),
    30: ("c", "Chipping potatoes need about 20-24% dry matter (specific gravity above about 1.080) for yield, crispness and low oil uptake."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In mixed storage, which of these vegetables is most likely to be damaged (yellowing) by ethylene from ripening apples?", ["Broccoli", "Garlic", "Dried beans", "Ginger"], "a",
            "Green vegetables such as broccoli are ethylene-sensitive and turn yellow; keep them away from ethylene-producing fruits."),
    new_mcq(2, T, "In starch granules, the crystalline regions are formed mainly by", ["double helices of the short outer chains of amylopectin", "amylose-lipid complexes only", "protein bodies", "cellulose microfibrils"], "a",
            "Amylopectin side chains form double helices packed in crystalline lamellae; branch points lie in the amorphous lamellae."),
    new_mcq(3, T, "Choosing which of the identified market segments a food company will serve is called", ["market segmentation", "market targeting", "market positioning", "product differentiation"], "b",
            "Targeting is the selection of one or more segments to enter, after segmentation and before positioning."),
    new_mcq(4, T, "Which packaging property matters most for crisp fried snacks such as potato chips?", ["A good barrier to water vapour and oxygen (often with nitrogen flushing)", "High water-vapour permeability", "High permeability to carbon dioxide", "Transparency to ultraviolet light"], "a",
            "Chips go soft by gaining moisture and rancid by oxidation, so they need moisture and oxygen barriers and protection from light."),
    new_mcq(5, T, "The two bacteria in a standard yoghurt starter culture are", ["Streptococcus thermophilus and Lactobacillus delbrueckii subsp. bulgaricus", "Lactococcus lactis and Penicillium roqueforti", "Saccharomyces cerevisiae and Acetobacter aceti", "Bacillus subtilis and Aspergillus oryzae"], "a",
            "Yoghurt is fermented by S. thermophilus together with L. delbrueckii subsp. bulgaricus."),
]
SA = [
    ("""Answer the following on enzymes.
a) What are enzymes? (1 mark)
b) List the specific enzyme that is used to determine indices of food quality for the following food materials: (i) fruits and vegetables, (ii) milk, dairy products and ham, (iii) eggs. (3 marks)""",
     [("a) Enzymes: biological catalysts (mostly proteins) that speed up specific reactions without being used up", 1),
      ("b) (i) peroxidase (or catalase) - adequacy of blanching; (ii) alkaline phosphatase - milk pasteurisation (acid phosphatase - cooking of ham); (iii) alpha-amylase - pasteurisation of liquid egg", 3)],
     """a) Enzymes are biological catalysts, mostly proteins, that speed up specific chemical reactions in living cells (and in foods) under mild conditions without being used up; each acts on a particular substrate at its active site, and activity depends on temperature, pH and water activity.
b) Indicator enzymes: (i) Fruits and vegetables - peroxidase (also catalase), the most heat-stable enzyme, used to check that blanching is adequate (negative peroxidase test = enough heat). (ii) Milk and dairy products - alkaline phosphatase, destroyed by correct pasteurisation (phosphatase test); for ham, acid phosphatase activity is used as an index of the cooking temperature reached. (iii) Eggs - alpha-amylase, inactivated by proper pasteurisation of liquid whole egg (alpha-amylase test)."""),
    ("""Answer the following on frying.
a) Define frying. (1 mark)
b) Explain why the frying temperature is limited to a maximum of 180 °C in the food laws of many countries. (3 marks)""",
     [("a) Frying: cooking/ drying food by immersion in (or contact with) hot oil, usually 150-190 °C - heat transfer, water loss, crust formation and oil uptake", 1),
      ("b) Above ~180 °C oil breaks down faster (oxidation, polymerisation, hydrolysis) - polar compounds, off-flavours, smoke/ fire risk; acrylamide formation in starchy foods rises sharply; harmful compounds (acrolein, trans fats, polymers) - so limits protect health and oil quality", 3)],
     """a) Frying is a unit operation in which food is cooked and partly dried by contact with hot edible oil (deep-fat frying by immersion, usually at about 150-190 °C); heat transfer evaporates water, forms a crisp crust, develops colour and flavour and the food absorbs some oil.
b) Food laws limit frying temperature to about 175-180 °C because: (1) at higher temperatures oil deteriorates much faster - oxidation, polymerisation and hydrolysis produce total polar compounds, free fatty acids and polymers that are harmful and shorten oil life; (2) acrylamide (a probable human carcinogen) forms rapidly in starchy foods such as chips above about 170-175 °C; (3) acrolein and other toxic, irritating volatiles form as oil approaches its smoke point, with a fire risk; (4) the product becomes too dark, bitter and burnt outside while undercooked inside. Keeping the temperature lower protects consumers and saves oil."""),
    ("""Answer the following on drying.
a) List three factors that affect the performance of drying. (2 marks)
b) In general, high air temperature is not used for drying. Explain. (2 marks)""",
     [("a) Any three: air temperature, air humidity (RH), air velocity, surface area/ piece size and thickness, food composition/ initial moisture, loading density", 2),
      ("b) High temperature causes case hardening (crust blocks moisture movement), scorching/ browning, loss of heat-sensitive nutrients (vitamin C), flavour and colour, shrinkage and poor rehydration, and wastes energy", 2)],
     """a) Factors affecting drying: (1) temperature of the drying air; (2) relative humidity of the air - drier air takes up more water; (3) air velocity over the product; also the surface area (size and thickness of the pieces), the composition and initial moisture of the food and the loading of the trays.
b) Very hot air is avoided because the surface dries too quickly and forms a hard, impermeable layer (case hardening) that traps moisture inside, so drying slows and the inside may spoil; high temperature also causes scorching and non-enzymatic browning, loss of heat-sensitive vitamins (vitamin C, thiamin), volatile flavours and colour, severe shrinkage and poor rehydration, and uses more energy. Moderate temperatures (often 50-70 °C) give a better product."""),
    ("Outline the purpose of the Hazard Analysis and Critical Control Points (HACCP) system, which is required by any food manufacturer to develop before it opens for business.",
     [("Preventive food-safety system: identify, evaluate and control biological, chemical and physical hazards at critical control points instead of relying on end-product testing", 2),
      ("Purposes: safe food, legal/ regulatory and trade requirement, consumer confidence, fewer recalls and losses, documented records/ due diligence; based on the 7 principles", 2)],
     """HACCP is a systematic, science-based, preventive approach to food safety. Its purpose is to identify, evaluate and control the biological, chemical and physical hazards that are significant for the safety of the product at each step from raw materials to the consumer, by setting critical control points with critical limits, monitoring, corrective actions, verification and records (the seven Codex principles). It shifts control from testing finished products to preventing problems during processing. For the business it: ensures safe food and protects consumers' health; meets legal and licensing requirements of the food authority and the demands of buyers and export markets; builds consumer confidence; reduces product losses, recalls and complaints; and gives documented evidence (due diligence) that the food was produced safely."""),
]
for i, (s, kp, m) in enumerate(SA):
    Q.append(saq(i + 1, T, s, kp, m, marks=4))
Q.append(dict(saq(5, T, """Answer the following on rancidity of fats.
a) Define rancidity and distinguish hydrolytic from oxidative rancidity. (2 marks)
b) Give two ways to prevent oxidative rancidity in packaged fried snacks. (2 marks)""",
    [("a) Rancidity: deterioration of fats/ oils giving unpleasant odour and flavour; hydrolytic - lipase/ water split triglycerides into free fatty acids (butyric acid in butter); oxidative - oxygen attacks unsaturated fatty acids by a free-radical chain reaction to give peroxides, aldehydes, ketones", 2),
     ("b) Any two: antioxidants (tocopherols, BHA/BHT, rosemary extract), oxygen exclusion (nitrogen flushing, vacuum, oxygen absorbers), barrier and light-proof packaging, cool storage, metal chelators (citric acid), fresh/ stable oil", 2)],
    """a) Rancidity is the deterioration of fats and oils that produces unpleasant odours and flavours. Hydrolytic rancidity is caused by water and lipase enzymes (or heat) splitting triglycerides into free fatty acids and glycerol; short-chain acids such as butyric acid in butter give a sharp, soapy or cheesy smell. Oxidative rancidity is the reaction of oxygen with unsaturated fatty acids through a free-radical chain reaction (initiation, propagation, termination), forming hydroperoxides that break down into aldehydes and ketones with 'cardboard' or painty off-flavours; it is speeded by light, heat and metal ions.
b) Prevention in fried snacks: add antioxidants (natural tocopherols or rosemary extract, or permitted BHA/BHT/TBHQ) to the frying oil; flush packs with nitrogen or use vacuum/oxygen absorbers; use opaque metallised films with low oxygen and light transmission; store cool; use fresh, stable oil and chelators such as citric acid to bind pro-oxidant metals.""", marks=4), real=False, new=True))

C1 = """CASE 1
Cereals such as wheat and oats have a similar structure. They are made up of three main parts: the outer layer or husk (bran) containing fibre, the endosperm containing starch and the gluten-forming proteins, and the germ (embryo) containing fat, protein and vitamins. [The printed paper said the germ contains the protein gluten; corrected here.]"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("a) The starch from the cereal is a natural component in food preparation and processing. Identify two functional properties of starch and describe their roles in food preparation and processing. For each, name a food item that uses this functional property in its preparation and/or processing. Present the answer as a table with the columns: functional property of starch, description of role, food item. (10 + 10 = 20 marks)", 20,
     [("Property 1 named (e.g. gelatinisation/ thickening): starch granules absorb water on heating, swell and burst, amylose leaches out, viscosity rises - thickens sauces, soups, gravies, custards", 10),
      ("Property 2 named (e.g. gelation/ retrogradation, dextrinisation, or binding/ stabilising): on cooling amylose forms a gel (blancmange, noodles); dry heat breaks starch to dextrins - colour/ flavour (toast, crusts); with a correct food example each", 10)],
     """Functional property 1 - Gelatinisation (thickening): when starch is heated in water (about 60-80 °C), the granules absorb water, swell and finally burst, amylose leaches out and the mixture becomes viscous and translucent; the starch thickens the liquid. Role: thickening of sauces, gravies, soups, custards and pie fillings, and setting the crumb of bread and cakes. Food item: white (roux) sauce, custard, gravy.
Functional property 2 - Gelation and retrogradation (setting): on cooling, the leached amylose molecules re-associate into a three-dimensional network that traps water and forms a gel that can be cut or moulded; on storage the molecules re-crystallise (retrogradation), which also causes bread staling and 'weeping' (syneresis). Role: setting of puddings and fillings, giving structure to noodles. Food item: blancmange/cornflour pudding, lemon meringue pie filling.
(Other acceptable properties: dextrinisation - dry heat breaks starch into dextrins giving brown colour and flavour, e.g. toast and the crust of bread; binding/ absorbing - starch binds ingredients and absorbs moisture, e.g. burgers, sausages, coatings; anti-caking in icing sugar.)"""),
    ("b) Gluten can play a very important role in many food products such as bread, pasta and pizza dough. Choose one of these food products and explain the role of gluten in this product.", 10,
     [("Gluten formation: glutenin (elasticity) and gliadin (extensibility) hydrate and are kneaded into a viscoelastic network", 4),
      ("Role in the chosen product (bread): traps CO2 from yeast so dough rises, stretches without tearing, coagulates on baking (~70-80 °C) to set the crumb structure and volume; (pasta: firm, non-sticky texture, holds shape in cooking; pizza: stretchable base, chewiness)", 6)],
     """Bread: When wheat flour is mixed with water, the proteins glutenin and gliadin hydrate and, by kneading, form gluten - a viscoelastic network (glutenin gives strength and elasticity, gliadin gives extensibility). Roles: (1) the network holds the dough together and gives it a stretchy, elastic consistency so it can be shaped; (2) it traps the carbon dioxide produced by yeast during fermentation and proofing, so the dough rises and gives a light, open crumb; (3) gluten stretches as the gas cells expand in the oven (oven spring) and then coagulates (sets) at about 70-80 °C together with gelatinised starch, fixing the loaf's volume and crumb structure; (4) it gives bread its chewy texture. Strong (high-protein) flour is used for bread for this reason. (For pasta: gluten from durum semolina gives a firm, elastic dough that holds its shape, does not become sticky and stays 'al dente' on cooking; for pizza dough: gluten lets the dough be stretched thin without tearing and gives a chewy crust.)"""),
    ("c) Cereals undergo primary and secondary processing before they are used to manufacture ingredients and food products. Outline two reasons for the primary processing of cereals such as wheat or oats.", 10,
     [("Reason 1: to make the grain edible/ usable - cleaning, removing husk/ bran and germ, milling into flour/ rolled oats (raw grain is indigestible/ hard)", 5),
      ("Reason 2: to improve safety, keeping quality and suitability - removes contaminants (stones, weed seeds, mycotoxin-damaged grain); removing germ/ fat and heat treating oats (kilning to inactivate lipase) prevents rancidity; gives standard ingredients for secondary processing", 5)],
     """Primary processing changes the raw harvested grain into a usable ingredient (cleaning, conditioning, dehulling, milling, sieving; for oats also kilning and rolling). Reasons:
1. To make the grain edible and usable: the hard husk and bran are removed and the grain is ground into flour, semolina or rolled/flaked oats, which can be cooked and digested and used as ingredients (raw whole grains cannot be used for bread or porridge as such).
2. To make the product safe and give it a longer shelf life: cleaning removes stones, dirt, weed seeds, insects and damaged or mouldy grain; separating the oily germ (wheat) or heat-treating (kilning/stabilising) oats inactivates lipase enzymes so the flour or oats do not go rancid; drying to a safe moisture prevents mould growth.
(Also: to produce standard ingredients of consistent quality and different grades - white, wholemeal, bran, germ - for secondary processing, and to add value and allow fortification.)"""),
    ("d) Secondary processing turns primary processed ingredients into other food products. List two benefits to the consumer or manufacturer of secondary processing of wheat or oats.", 10,
     [("Benefit 1 with explanation: variety of convenient, ready-to-eat products (bread, pasta, biscuits, breakfast cereals, oat bars) - saves time, more choice, more palatable", 5),
      ("Benefit 2 with explanation: added value and profit/ longer shelf life for manufacturer; or improved nutrition (fortification, fibre, wholegrain), safety and consistent quality for consumer", 5)],
     """1. Variety and convenience for the consumer: flour and oats are turned into many different ready-to-eat or quick-to-prepare products - bread, pasta, noodles, biscuits, cakes, breakfast cereals, muesli and oat bars - which save time, suit different tastes and meals and are more palatable than the raw ingredients.
2. Added value for the manufacturer: products sell at a much higher price than flour or oats, creating profit, jobs and new markets; processing and packaging also extend shelf life, reduce waste and make storage and transport easier.
(Also acceptable: improved nutrition - fortification with iron, folic acid and B vitamins, high-fibre or wholegrain products; improved safety and consistent quality through controlled processing.)"""),
])
C2 = """CASE 2
Pork (15% protein, 20% fat and 63% water) and back fat (15% water, 80% fat and 3% protein) are mixed to make 100 kg of a mixture containing 25% fat. [The printed paper gives the back fat protein as 30%, which makes its composition add up to 125%; 3% is used here, as in the standard textbook example.]"""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("a) Draw a composition and material flow diagram for the mixing process.", 15,
     [("Box (mixer) with two inputs and one output, all streams labelled with mass", 5),
      ("Input 1: pork P kg - 15% protein, 20% fat, 63% water (2% other); input 2: back fat B kg - 15% water, 80% fat, 3% protein (2% other)", 6),
      ("Output: mixture 100 kg - 25% fat (protein, water unknown, to be calculated); basis and system boundary shown", 4)],
     """Diagram (described): a rectangle labelled MIXER marks the system boundary. Two arrows enter it:
- Stream 1, PORK, P kg: protein 15%, fat 20%, water 63% (other 2%).
- Stream 2, BACK FAT, B kg: water 15%, fat 80%, protein 3% (other 2%).
One arrow leaves it:
- Stream 3, MIXTURE, 100 kg: fat 25%; protein x%, water y% (to be found).
Basis: 100 kg of mixture; steady state, no losses and no reaction, so mass in = mass out for the total and for each component."""),
    ("b) Set up the equations representing (i) the total mass balance and (ii) the component mass balances for the system. (10 + 10 = 20 marks)", 20,
     [("(i) Total mass balance: P + B = 100", 10),
      ("(ii) Component balances: fat 0.20P + 0.80B = 0.25 x 100 = 25; protein 0.15P + 0.03B = 100x; water 0.63P + 0.15B = 100y", 10)],
     """(i) Total mass balance (in = out): P + B = 100 kg ... (1)
(ii) Component balances:
Fat: 0.20 P + 0.80 B = 0.25 x 100 = 25 kg ... (2)
Protein: 0.15 P + 0.03 B = protein in mixture (kg) ... (3)
Water: 0.63 P + 0.15 B = water in mixture (kg) ... (4)
Equations (1) and (2) are two equations with two unknowns, so they fix P and B; (3) and (4) then give the composition of the mixture."""),
    ("c) (i) Determine the quantity of pork and back fat required. (ii) Check the answer and state the protein and water content of the mixture. (10 + 5 = 15 marks)", 15,
     [("(i) From P = 100 - B: 0.20(100 - B) + 0.80B = 25 -> 20 + 0.60B = 25 -> B = 8.33 kg back fat, P = 91.67 kg pork", 10),
      ("(ii) Check fat: 0.20 x 91.67 + 0.80 x 8.33 = 18.33 + 6.67 = 25 kg; protein 13.75 + 0.25 = 14.0 kg (14%), water 57.75 + 1.25 = 59.0 kg (59%)", 5)],
     """(i) From (1), P = 100 - B. Substituting in (2): 0.20(100 - B) + 0.80 B = 25, so 20 + 0.60 B = 25, B = 5/0.60 = 8.33 kg. Then P = 100 - 8.33 = 91.67 kg. Pork required = 91.67 kg; back fat required = 8.33 kg.
(ii) Check: fat = 0.20 x 91.67 + 0.80 x 8.33 = 18.33 + 6.67 = 25.0 kg (25%). Protein = 0.15 x 91.67 + 0.03 x 8.33 = 13.75 + 0.25 = 14.0 kg (14%). Water = 0.63 x 91.67 + 0.15 x 8.33 = 57.75 + 1.25 = 59.0 kg (59%). The remaining 2 kg (2%) is other matter (ash etc.), so the mixture adds up to 100 kg."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
