"""ME Technical Paper III (Subject Specialisation Paper), Food Science, BCSE 2010 - real paper (RCSC PDF with a text
layer; exam date 24 November 2010, read on the cover). All 7 of 7 pages present; questions taken from the text layer
and checked against the page images.
Re-laid to the 2025 Food Science layout (the latest): 30 MCQs, five short answers x 4, two 50-mark cases (answer one).
The 2010 paper had four short answers x 5 (single questions). Two are repeats (below); the other two (breastfeeding,
factors for microbial growth) are re-marked to 4 each, and a fifth short answer (marked new, food emulsions) is added
for the fifth slot of the 2025 layout, as in the 2011 module. Case marks as printed: Question 1 a 21 (7+7+7), b 9 (3+6),
c 10 (5+5), d 5, e 5 = 50; Question 2 a 40 (20+10+10), b 10 = 50. Case parts printed a.-e. are numbered 1.-5.; the
write-in table of Question 1 a (butter, egg, plain flour) is written as parts (i)-(iii).
Figure: the Question 1 photograph (decorated cupcakes on a stand, page 6) is decorative only - nothing is read from it -
so it is not cropped; the recipe is given in the case text.
Repeats (already live for Food Science; recorded as 2010 appearances, NOT loaded and NOT padded): MCQ 15 (disease from
vitamin B1 deficiency = beriberi; live 2023 MCQ 'Deficiency which results in a condition known as Beriberi...' - same fact
the other way), MCQ 24 (peptide bonds are formed by condensation = live 2011 'Peptide bonds are formed'), MCQ 27
(climacteric fruit = live 2022 'Which of the following is an example of a climacteric fruit?'), short answer 1 (differences
between amylose and amylopectin = live 2025 'Define amylose and amylopectin. What is the difference...'), short answer 2
(what is blanching, its advantages and disadvantages = live 2023 short answer 'a) Define blanching. b) Give 2 advantages of
blanching.'). So Part I has 27 MCQs (21 real + 6 new) and Part II three short answers (two real + one new).
Kept although similar: MCQ 18 (S. thermophilus + L. bulgaricus make yoghurt) - the only similar live item is a NEW question
Claude wrote (2012 N4, the two bacteria of a yoghurt starter), so the real RCSC item is kept; MCQ 11 (energy of 10 g fat,
20 g carbohydrate, 10 g protein - the live MCQ uses other amounts); MCQ 25 (aw below which no micro-organism grows) - the
live 2011 short answer asks four critical aw values, not this single MCQ; MCQ 28 (example of a line extension) - the live
2011 case question asks to identify the Vaalia new flavour as a type of product development; MCQ 30 (HACCP as the
systematic preventive approach - live MCQs ask its acronym, Codex definition and principles); Case 2 (sorghum syrup blend)
- the live mass-balance case blends pork and back fat; Case 1 part 3 (browning of cakes) - the live MCQs ask the name of
the Maillard reaction and caramelisation in other words.
Replaced by new MCQs of the same kind (marked new):
- 4 ('time to obtain 12 log reductions' with options z value/ D value/ TDT/ none: the 12D time is neither the D nor the z
  value; TDT and 'none of the above' are both defensible) -> N1 (F0 value).
- 6 ('the target micro-organism in the food processing industry': C. botulinum (canning), Listeria and Salmonella are all
  targets in different processes, so 'all of the above' is also defensible) -> N2 (C. botulinum in low-acid canning).
- 12 (effectiveness of chemical preservatives depends on pH/ acidity/ temperature/ all: 'pH' and 'acidity' are the same
  idea, and 'all of the above' is arguable) -> N3 (weak-acid preservatives at low pH).
- 23 (main function of ascorbic acid added to orange juice: replacing vitamin C lost in processing and acting as an
  antioxidant to extend shelf life are both defended in textbooks) -> N4 (pectin in jam).
- 26 (enzyme for milk coagulation: chymosin was meant, but chymosin is itself a protease, so 'proteases' is also
  correct) -> N5 (lactase).
- 29 (onions make eyes burn because a reaction produces sulphuric acid: a popular explanation, but the irritant is the
  gas syn-propanethial-S-oxide, which is not shown to form sulphuric acid in the eye - flawed) -> N6 (the onion
  lachrymatory factor).
Keyed with a note: MCQ 3 (softening) keyed polygalacturonase (b), the main pectin-degrading enzyme of ripening and
softening; pectin esterase only prepares the pectin for it (lipoxygenase plays no part, so 'all of the above' is wrong).
MCQ 5 (Biot number) keyed d: all three statements follow the ranges in Singh and Heldman, Introduction to Food Engineering
(Bi < 0.1 negligible internal resistance; Bi > 40 negligible surface resistance; between, both finite). MCQ 11 worked:
10 x 9 + 20 x 4 + 10 x 4 = 210 kcal ('calories' = kilocalories).
Case 2 worked with three mass balances (total, water, flavour): S = 59.26 kg, C = 29.63 kg, P = 11.11 kg (the sugar balance
checks: 75.0%). With 1.1% flavour in corn syrup the balances give C = -5S: no positive solution, because every syrup then
has at least 1.0% flavour and the only way to reach exactly 1.0% would be semi-syrup alone, which has 40% water.
Case 1 part 4 (food manufacturing system of a market cake stall): keyed small-scale batch production (job/ one-off
production accepted for custom orders) - FLAGGED for a food technologist.
Fixes: MCQ 2 'heat resistance enzyme' -> 'heat-resistant enzyme', 'Peroxydase' -> 'Peroxidase'; MCQ 5 'surface resistant'
-> 'surface resistance'; MCQ 14 'that extent' -> 'that extends'; MCQ 17 'Vitamin12' -> 'Vitamin B12'; MCQ 18
'Lactobacellus bulgricus' -> 'Lactobacillus bulgaricus'; MCQ 25 'below which no microorganism can grow' kept.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food Science): BCSE 2010, batch 1"
GROUP_TAG = "foodsci2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
ADDS_TO_PAPER = True  # 2025 is the latest Food Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food Science"

MCQ = r"""[
{"n": 1, "stem": "In which of the following groups are all foods produced using fermentation?", "opts": ["Jam, honey, milk", "Cheese, jam, pickles", "Honey, salami, pickles", "Cheese, yoghurt, salami"]},
{"n": 2, "stem": "____________ is the most heat-resistant enzyme.", "opts": ["Catalase", "Peroxidase", "Lipoxygenase", "None of the above"]},
{"n": 3, "stem": "Which enzyme is responsible for softening of fruits and vegetables?", "opts": ["Pectin esterase", "Polygalacturonase", "Lipoxygenase", "All of the above"]},
{"n": 5, "stem": "Which statement is correct?", "opts": ["There is negligible surface resistance to heat transfer if the Biot number is greater than 40", "There is negligible internal resistance to heat transfer if the Biot number is less than 0.1", "There is finite internal and external resistance to heat transfer if the Biot number is between 0.1 and 40", "All of the above"]},
{"n": 7, "stem": "Which of the following characteristics are essential when a food is to be used by soldiers on active duty?", "opts": ["Light weight and shelf-stable", "High in energy and dietary fibre", "Low-cost and easily transportable", "Biodegradable packaging and energy-dense"]},
{"n": 8, "stem": "What is the principal carbohydrate storage product in animals?", "opts": ["Cellulose", "Protein", "Starch", "Glycogen"]},
{"n": 9, "stem": "What is the purpose of the nutrition panel on a food label?", "opts": ["To show the additives included", "To inform consumers of the nutritional content", "To show the quantity of ingredients in the product", "To inform consumers of nutrient functions in the body"]},
{"n": 10, "stem": "___________ is the sugar that is a product of starch hydrolysis.", "opts": ["Sucrose", "Lactose", "Maltose", "Fructose"]},
{"n": 11, "stem": "A food that has 10 g fat, 20 g carbohydrates and 10 g protein has ____________ calories.", "opts": ["480", "380", "330", "210"]},
{"n": 13, "stem": "The enzyme present in saliva is _____________", "opts": ["Pepsin", "Papain", "Lactase", "Amylase"]},
{"n": 14, "stem": "What is the role of an oxygen scavenger sachet in active packaging?", "opts": ["To absorb moisture, thus preventing mould growth", "To replace nitrogen content, thus preventing flavour changes", "To add carbon dioxide that extends product shelf life", "To absorb undesirable gases that reduce product shelf life"]},
{"n": 16, "stem": "Food manufacturers have responded to concerns about environmental issues by increasing the use of which of the following?", "opts": ["Food additives", "Fresh ingredients", "Organic fertiliser", "Biodegradable packaging"]},
{"n": 17, "stem": "Each of the following is an essential nutrient except", "opts": ["Glucose", "Vitamin B12", "Calcium", "Methionine"]},
{"n": 18, "stem": "The starter culture consisting of a mixture of Streptococcus thermophilus and Lactobacillus bulgaricus is used for making", "opts": ["Dry sausage", "Yoghurt", "Sauerkraut", "All of the above"]},
{"n": 19, "stem": "____________ is a thin layer of unstable forms of cocoa fat that crystallise at the surface of a coating to produce dullness or white specks.", "opts": ["Entrainment", "Bloom", "Enrobing", "None of the above"]},
{"n": 20, "stem": "Which of the following aspects of food processing would be similar in both the domestic and the industrial setting?", "opts": ["Equipment and distribution", "Equipment and storage conditions", "Processing techniques and distribution", "Storage conditions and processing techniques"]},
{"n": 21, "stem": "Several major brands of beer are _________ rather than pasteurised to better preserve the flavour and aroma of the original product.", "opts": ["Centrifuged", "Precipitated", "Filtered", "All of the above"]},
{"n": 22, "stem": "Of what elements are carbohydrates composed?", "opts": ["C, H, O and N", "C, H, O and S", "C, H and N", "C, H and O"]},
{"n": 25, "stem": "__________ is the critical water activity (aw) below which no micro-organism can grow.", "opts": ["0.8", "0.6", "0.5", "None of the above"]},
{"n": 28, "stem": "Which of the following is an example of a line extension?", "opts": ["A simulation of an existing food", "A new flavour for an existing food", "A food manufactured using new technology", "A genetically modified food"]},
{"n": 30, "stem": "__________ is a systematic and preventive approach to the safety of foods.", "opts": ["GMP", "GAP", "HACCP", "QCS"]}
]"""

KEY = {
    1: ("d", "Cheese (lactic acid bacteria, moulds), yoghurt (S. thermophilus and L. bulgaricus) and salami (lactic acid bacteria) are all fermented; jam, honey and fresh milk are not."),
    2: ("b", "Peroxidase is the most heat-stable common enzyme of vegetables; its inactivation is used as the indicator of adequate blanching."),
    3: ("b", "Polygalacturonase breaks down the pectin chains of the cell wall (middle lamella), the main cause of softening during ripening; pectin esterase only de-esterifies pectin to prepare it, and lipoxygenase acts on fats."),
    5: ("d", "All three ranges are correct: Bi < 0.1 negligible internal resistance; Bi > 40 negligible surface resistance; 0.1-40 finite internal and surface resistance (Singh and Heldman)."),
    7: ("a", "Field rations must be light to carry and keep for a long time without refrigeration; high fibre is not a requirement."),
    8: ("d", "Animals store carbohydrate as glycogen in liver and muscle; plants store starch."),
    9: ("b", "The nutrition information panel tells consumers the amounts of energy and nutrients per serving and per 100 g."),
    10: ("c", "Amylases break starch down to maltose (a disaccharide of two glucose units) and dextrins."),
    11: ("d", "Fat 10 g x 9 = 90 kcal; carbohydrate 20 g x 4 = 80 kcal; protein 10 g x 4 = 40 kcal; total 210 kcal."),
    13: ("d", "Saliva contains salivary amylase (ptyalin), which starts starch digestion in the mouth; pepsin is in the stomach."),
    14: ("d", "Oxygen scavengers (e.g. iron powder) absorb oxygen, a gas that causes rancidity, discolouration and mould growth and so shortens shelf life."),
    16: ("d", "Biodegradable and recyclable packaging reduces waste and pollution, a direct response to environmental concerns."),
    17: ("a", "Glucose can be made by the body (from glycogen, amino acids, glycerol), so it is not essential; vitamin B12, calcium and the amino acid methionine must come from the diet."),
    18: ("b", "S. thermophilus and L. delbrueckii subsp. bulgaricus are the classic yoghurt starter, growing together and producing lactic acid and flavour (acetaldehyde)."),
    19: ("b", "Fat bloom is a greyish-white film of unstable cocoa butter crystals on the surface of chocolate or coatings, caused by poor tempering or temperature changes."),
    20: ("d", "Storage conditions (e.g. refrigeration, dry storage) and processing techniques (mixing, baking, boiling) follow the same principles at home and in industry; equipment and distribution differ greatly."),
    21: ("c", "Sterile (membrane) filtration removes yeasts and bacteria without heat, so the fresh flavour and aroma are kept."),
    22: ("d", "Carbohydrates contain only carbon, hydrogen and oxygen (general formula Cx(H2O)y)."),
    25: ("b", "Below about aw 0.6 no micro-organism can grow (the most tolerant xerophilic moulds and osmophilic yeasts stop at about 0.61-0.65)."),
    28: ("b", "A line extension adds a variation (new flavour, size or form) to an existing product line under the same brand."),
    30: ("c", "HACCP (Hazard Analysis and Critical Control Point) is the systematic, preventive approach that identifies hazards and controls them at critical control points."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "The F0 value of a thermal process is the equivalent heating time in minutes at",
            ["121.1 C, for micro-organisms with a z value of 10 C", "100 C, for micro-organisms with a z value of 10 C", "72 C, for micro-organisms with a z value of 8 C", "121.1 C, for micro-organisms with a z value of 18 C"], "a",
            "F0 is the sterilising value expressed as minutes at the reference temperature 121.1 C (250 F) with z = 10 C, the value used for Clostridium botulinum spores."),
    new_mcq(2, T, "Which micro-organism is the main target of the heat process for low-acid canned foods, because its spores survive mild heating and its toxin is deadly?",
            ["Clostridium botulinum", "Lactobacillus plantarum", "Saccharomyces cerevisiae", "Penicillium expansum"], "a",
            "Low-acid canned foods (pH above 4.6) are processed to destroy C. botulinum spores (the 12D botulinum cook); the others are killed by much milder heat."),
    new_mcq(3, T, "Weak-acid preservatives such as benzoic acid and sorbic acid are most effective",
            ["In acid foods (low pH), where more of the acid is undissociated", "In alkaline foods (high pH), where more of the acid is dissociated", "Only in frozen foods", "Equally at every pH"], "a",
            "Only the undissociated acid passes through the microbial cell membrane; the lower the pH, the larger the undissociated fraction, so these preservatives work best in acid foods."),
    new_mcq(4, T, "What is the main function of pectin added to jam?",
            ["To form a gel and give the jam its set", "To sweeten the jam", "To give the jam its colour", "To increase the acidity of the jam"], "a",
            "Pectin forms a gel network with sugar (about 65% soluble solids) and acid (pH about 3), which gives jam its set."),
    new_mcq(5, T, "The enzyme lactase breaks lactose down into",
            ["Glucose and galactose", "Glucose and fructose", "Two molecules of glucose", "Galactose and fructose"], "a",
            "Lactase (beta-galactosidase) hydrolyses lactose, the milk sugar, into glucose and galactose; sucrose gives glucose and fructose, maltose two glucose."),
    new_mcq(6, T, "The compound that makes the eyes water when onions are cut is",
            ["Syn-propanethial-S-oxide", "Allicin", "Capsaicin", "Solanine"], "a",
            "Cutting releases the enzyme alliinase; its products are converted by lachrymatory-factor synthase into the volatile syn-propanethial-S-oxide, which irritates the eyes. Allicin is formed in garlic, capsaicin is the hot compound of chilli."),
]

SA = [
    ("Why is breastfeeding good for babies? (printed for 5 marks; marked out of 4)",
     [("Ideal nutrition: right amounts of energy, protein, fat (including long-chain fatty acids such as DHA), lactose, vitamins and minerals, easily digested and absorbed; changes to meet the baby's needs (colostrum, foremilk/ hindmilk)", 1.5),
      ("Protection: colostrum and milk contain antibodies (secretory IgA), lactoferrin, lysozyme, white cells and bifidus factor - fewer diarrhoeal, respiratory and ear infections; safe, clean, at the right temperature", 1.5),
      ("Other benefits: lower risk of allergies, obesity and diabetes later; better development; bonding between mother and baby; free and always available (exclusive for 6 months, WHO)", 1)],
     """Breastfeeding is the best way to feed a baby because:
1. Ideal nutrition: breast milk contains the right amounts of energy, protein, fat (including the long-chain fatty acids such as DHA needed for brain and eye development), lactose, vitamins and minerals for a baby. Its proteins are easily digested, its iron and zinc are well absorbed, and its composition changes to suit the baby - colostrum in the first days, then mature milk, and foremilk and hindmilk within a feed.
2. Protection against infection: colostrum and breast milk contain antibodies (especially secretory IgA), lactoferrin, lysozyme, living white cells and the bifidus factor, which encourages friendly Lactobacillus bifidus in the gut. Breastfed babies have fewer diarrhoeal, respiratory and ear infections. Breast milk is clean, free of germs and always at the right temperature, so there is no risk from dirty bottles or unsafe water.
3. Long-term health: breastfed children have lower risks of allergies, obesity and type 2 diabetes later in life, and better development.
4. Bonding and convenience: breastfeeding builds a close bond between mother and baby, costs nothing and is always available. WHO recommends exclusive breastfeeding for the first six months, then continued breastfeeding with complementary foods up to two years or beyond."""),
    ("Outline the factors that determine microbial growth in food. (printed for 5 marks; marked out of 4)",
     [("Intrinsic factors (properties of the food): pH/ acidity, water activity (moisture), oxidation-reduction potential, nutrient content, natural antimicrobial substances and biological structures (skins, shells)", 2),
      ("Extrinsic factors (storage environment): temperature, relative humidity, gases of the atmosphere (O2, CO2), time; implicit factors (the microbes present, their numbers and interactions) and processing factors may be added", 2)],
     """Microbial growth in food depends on two main groups of factors.
1. Intrinsic factors (properties of the food itself):
- pH: most bacteria grow best near neutral pH (6.5-7.5); acid foods (below pH 4.6) mainly support yeasts, moulds and acid-tolerant bacteria.
- Water activity (available moisture): most bacteria need aw above about 0.91, yeasts about 0.88 and moulds about 0.80; drying, salting and sugaring lower aw.
- Oxidation-reduction (redox) potential: aerobes need a high Eh, anaerobes such as Clostridium a low Eh.
- Nutrient content: water, energy sources (sugars, starch), nitrogen sources (proteins, amino acids), vitamins and minerals.
- Natural antimicrobial constituents (e.g. lysozyme in egg white, essential oils in spices, lactoferrin in milk) and biological structures (egg shell, fruit skin, seed coat) that protect the food.
2. Extrinsic factors (the storage environment):
- Temperature: psychrophiles, mesophiles and thermophiles grow at different ranges; the danger zone is about 5-60 C.
- Relative humidity of storage: high humidity lets the surface of dry foods pick up moisture and spoil.
- Gases in the atmosphere: oxygen favours aerobes; carbon dioxide (as in modified atmosphere packaging) slows many spoilage organisms.
- Time: the longer the storage, the more growth.
Implicit factors (the kinds and numbers of micro-organisms present and their interactions) and processing (heating, smoking, preservatives) also affect growth."""),
]
for i, (s, kp, m) in enumerate(SA):
    Q.append(saq(i + 1, T, s, kp, m, marks=4))
Q.append(dict(saq(3, T, """Answer the following on food emulsions.
a) What is an emulsion? (1 mark)
b) State the type of emulsion found in milk, butter and mayonnaise, and explain how an emulsifier keeps an emulsion stable. (3 marks)""",
    [("a) Emulsion: a dispersion of droplets of one liquid in another liquid with which it does not mix (immiscible), e.g. oil and water", 1),
     ("b) Milk - oil-in-water; butter - water-in-oil; mayonnaise - oil-in-water (1.5). Emulsifier (e.g. lecithin of egg yolk, mono- and diglycerides) has a water-loving (hydrophilic) and a fat-loving (lipophilic) part; it gathers at the oil-water interface, lowers the interfacial tension and forms a film around the droplets that stops them joining (coalescing) (1.5)", 3)],
    """a) An emulsion is a stable dispersion of small droplets of one liquid (the dispersed phase) in another liquid with which it does not mix (the continuous phase), for example oil and water.
b) Types: milk is an oil-in-water emulsion (fat globules in the watery serum); butter is a water-in-oil emulsion (water droplets in fat); mayonnaise is an oil-in-water emulsion (up to about 80% oil as droplets in vinegar and egg yolk).
How an emulsifier works: an emulsifier such as lecithin (from egg yolk or soya), mono- and diglycerides or certain proteins has a hydrophilic (water-loving) head and a lipophilic (fat-loving) tail. Its molecules gather at the surface of the droplets, with each end in the liquid it likes. This lowers the interfacial tension, so the droplets are easier to form when mixing, and builds a protective film (and sometimes an electric charge) around each droplet, so the droplets repel each other and do not join together (coalesce) and separate. Stabilisers such as gums thicken the continuous phase and slow the droplets' movement.""", marks=4), new=True))

C1 = """CASE I
Cupcakes are small cakes which are often decorated and are a popular treat for people of all ages. A recipe for the cakes:
Cupcakes: 110 grams plain flour; 1/2 teaspoon baking powder; 65 grams butter; 65 grams caster sugar; 1/2 teaspoon vanilla essence; 1 egg; 60 ml milk.
1. Preheat the oven to 200 C. 2. Place paper cases into the cupcake tin. 3. Sift the flour and baking powder. 4. Cream the butter and sugar. 5. Mix in the vanilla essence. 6. Add the egg gradually; mix well. 7. Fold in the flour and milk alternately, about 1/3 at a time. 8. Spoon the mixture into the paper cases. 9. Bake in the preheated oven for 12 to 15 minutes. 10. Turn onto a wire rack to cool.
Butter, egg and plain flour are all key ingredients in the preparation of the cupcakes. The creaming of the butter and sugar and the baking of the cakes are two of the complex processes involved in making them. During baking, the mixture changes colour and the cakes brown. Decorated cupcakes have become a popular product sold at community and farmers' markets."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. For each of the following ingredients, identify the natural food component in the ingredient and explain one main function of that component in the preparation of the cupcakes: (i) butter (7 marks); (ii) egg (7 marks); (iii) plain flour (7 marks).", 21,
     [("(i) Butter: fat (milk fat, about 80%) - traps air during creaming (aeration, light texture); also shortens (coats gluten - tender crumb), adds flavour and keeps the cake moist", 7),
      ("(ii) Egg: protein (albumin/ ovalbumin; also lecithin in yolk) - coagulates on heating to set the structure; also traps air (foam) and emulsifies the fat (lecithin)", 7),
      ("(iii) Plain flour: starch (and protein - gluten) - starch gelatinises on heating with the liquid and sets the crumb structure; gluten forms a network that holds the gas and gives structure", 7)],
     """(i) Butter - natural food component: fat (milk fat, about 80% of butter). Function: during creaming the solid fat traps tiny air bubbles (aeration), which expand in the oven and give the cake its light, even texture. The fat also coats the flour particles and limits gluten development (shortening), so the crumb is tender, and it adds flavour, colour and moistness that improves keeping quality.
(ii) Egg - natural food component: protein (mainly albumins such as ovalbumin in the white; the yolk also contains fat and the emulsifier lecithin). Function: the egg proteins coagulate (set) when heated, at about 60-70 C, forming part of the structure of the cake together with the starch and gluten. The lecithin in the yolk also acts as an emulsifier, holding the fat and the water of the batter together when the egg is added gradually, and the beaten egg helps hold air.
(iii) Plain flour - natural food components: starch (about 70%) and protein (gluten-forming proteins). Function: in the oven the starch granules absorb water from the milk and egg and gelatinise, setting into the soft, firm crumb of the cake. The gluten proteins form a stretchy network that holds the gas from the baking powder and the air from creaming, giving the cake its shape and volume. (Either component with a correct function is accepted.)"""),
    ("2. Select one of the two complex processes (creaming of the butter and sugar, or baking of the cakes): (i) name the process you have selected (3 marks); (ii) outline two important steps which are necessary to maximise the quality of the cupcakes in that process (6 marks).", 9,
     [("(i) Process named: creaming OR baking", 3),
      ("(ii) Two correct steps, 3 marks each, e.g. creaming: butter at room temperature (soft, not melted); fine caster sugar; beat until light, pale and fluffy (enough air); add egg gradually to stop curdling. Baking: preheat the oven to the correct temperature (200 C); fill cases evenly (about two-thirds); place in the centre; do not open the door early; correct time (12-15 min), test with skewer/ spring-back", 6)],
     """(i) Selected process: creaming of the butter and sugar (either process is accepted).
(ii) Two important steps for quality in creaming:
1. Use butter that is soft, at room temperature (about 18-21 C) but not melted, with fine caster sugar. The sharp edges of the small sugar crystals cut into the plastic fat and trap air; melted butter cannot hold air, and coarse sugar gives fewer, larger bubbles.
2. Beat the butter and sugar long enough, until the mixture is pale, light and fluffy and has increased in volume, then add the egg a little at a time with beating, so that the emulsion does not curdle and the trapped air is kept.
(For baking: preheat the oven to the correct temperature (200 C) before the cakes go in, so the batter sets quickly with good rise; fill the cases evenly about two-thirds full and bake in the centre of the oven for the correct time, without opening the door in the first minutes, testing that the cakes spring back or a skewer comes out clean.)"""),
    ("3. Browning of the cakes: (i) name one process which can cause the cakes to brown (5 marks); (ii) outline how this process browns the cakes (5 marks).", 10,
     [("(i) Maillard reaction (non-enzymic browning) - or caramelisation (dextrinisation also accepted)", 5),
      ("(ii) Maillard: on heating (above about 140 C at the surface) reducing sugars react with amino acids/ proteins (from egg, milk, flour) -> series of reactions -> brown melanoidin pigments and flavour compounds; dry hot surface favours it. Caramelisation: sugar (sucrose) heated to high temperature breaks down and polymerises into brown caramel compounds and flavours", 5)],
     """(i) The Maillard reaction (a non-enzymic browning reaction). Caramelisation of the sugar also contributes.
(ii) In the hot oven the surface of the cake dries and reaches temperatures above about 140 C. There, reducing sugars (glucose, lactose from the milk, and sugars formed from sucrose) react with the free amino groups of amino acids and proteins from the egg, milk and flour. A long series of reactions (condensation, Amadori rearrangement, breakdown and polymerisation) produces brown pigments called melanoidins and many flavour and aroma compounds, giving the golden-brown colour and baked flavour of the crust. The inside of the cake stays moist and below 100 C, so it does not brown.
(Caramelisation: when sugar itself is heated to high temperature (above about 160 C for sucrose) it breaks down and its products polymerise into brown caramel pigments with a typical caramel flavour; no protein is needed.)"""),
    ("4. Identify the food manufacturing (production) system which would be used by a cake stall owner to produce the cakes for sale at a community or farmers' market.", 5,
     [("Batch production (small-scale batch production) - a set quantity of one product made at a time with the same recipe and equipment; job/ one-off production accepted for custom orders", 5)],
     """The cake stall owner would use batch production (small-scale batch production): a fixed number of cupcakes (for example several dozen of one flavour) is made at one time, following the same recipe, using the same equipment, and then the next batch (another flavour or decoration) is made. (One-off or job production is used for special custom orders, such as a single decorated cake for a wedding; continuous and mass production are used only in large factories.)"""),
    ("5. Outline two features of this food manufacturing system which make it a suitable system to produce the cupcakes for a community or farmers' market.", 5,
     [("Two features explained, 2.5 each: small, controlled quantities matched to expected sales (little waste, fresh); flexibility - change flavour/ decoration between batches to meet demand; low capital cost - domestic/ small equipment, few workers; consistent quality within a batch (same recipe); handmade, individual appearance valued at markets", 5)],
     """1. Flexibility: in batch production the owner can change the flavour, icing or decoration from one batch to the next, so the stall can offer a variety of cupcakes and respond to customer demand, seasons and special occasions.
2. Small quantities and low cost: only the number of cakes the owner expects to sell at the market is made, so the cakes are fresh and little is wasted, and the process needs only small-scale equipment (mixer, ovens, trays) and one or a few workers, so set-up costs are low.
(Also accepted: every cake in a batch is made with the same recipe and method, so quality and size are consistent; the handmade, decorated look is valued by market customers.)"""),
])

C2 = """CASE II
A blend of sorghum syrup is to be produced by mixing pure sorghum syrup with corn syrup and semi-syrup to produce 100 kg of blended product. Properties of the three syrups are shown in the table below. All percentages are by mass.
Component: % water, % sugar, % flavour, kg
Sorghum syrup (S): 23.0, 75.5, 1.5, ?
Corn syrup (C): 20.0, 80.0, 0.0, ?
Semi-syrup (P): 40.0, 59.0, 1.0, ?
Desired blend: 24.0, 75.0, 1.0, 100.00"""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Determine the mass of: (i) sorghum syrup S (20 marks); (ii) corn syrup C (10 marks); (iii) semi-syrup P (10 marks).", 40,
     [("(i) Balances set up: total S + C + P = 100; water 0.23S + 0.20C + 0.40P = 24; flavour 0.015S + 0.01P = 1 (sugar balance dependent/ used as check) (10); solved: P = 100 - 1.5S, C = 0.5S, 23S + 10S + 4000 - 60S = 2400 -> S = 59.26 kg (10)", 20),
      ("(ii) C = 100 - S - P = 0.5S = 29.63 kg", 10),
      ("(iii) P = 100 - 1.5S = 11.11 kg; check sugar: 0.755 x 59.26 + 0.80 x 29.63 + 0.59 x 11.11 = 44.74 + 23.70 + 6.56 = 75.0 kg (75%)", 10)],
     """Basis: 100 kg of blend. Unknowns S, C and P (kg).
Total mass balance: S + C + P = 100 ... (1)
Water balance: 0.230S + 0.200C + 0.400P = 0.24 x 100 = 24 ... (2)
Flavour balance: 0.015S + 0.000C + 0.010P = 0.01 x 100 = 1 ... (3)
(The sugar balance, 0.755S + 0.800C + 0.590P = 75, is not independent, because the percentages of each stream add up to 100; it is used as a check.)
From (3): 1.5S + P = 100, so P = 100 - 1.5S.
From (1): C = 100 - S - P = 100 - S - 100 + 1.5S = 0.5S.
Substitute in (2) (multiplied by 100): 23S + 20(0.5S) + 40(100 - 1.5S) = 2400
23S + 10S + 4000 - 60S = 2400
-27S = -1600, so S = 59.26 kg.
(i) Sorghum syrup S = 59.26 kg.
(ii) Corn syrup C = 0.5 x 59.26 = 29.63 kg.
(iii) Semi-syrup P = 100 - 1.5 x 59.26 = 11.11 kg.
Check: total 59.26 + 29.63 + 11.11 = 100.00 kg; water 13.63 + 5.93 + 4.44 = 24.0 kg; flavour 0.89 + 0 + 0.11 = 1.00 kg; sugar 44.74 + 23.70 + 6.56 = 75.0 kg. All match the desired blend."""),
    ("2. If the corn syrup in the above problem contains 1.1% flavour, the solution of the mass balance equations gives a negative value for at least one ingredient. What does this indicate about achieving the desired flavour level in the blend?", 10,
     [("Working/ reason: flavour balance becomes 1.5S + 1.1C + P = 100; with S + C + P = 100 this gives 0.5S + 0.1C = 0 (C = -5S): a non-negative solution needs S = C = 0 (only P), which fails the water balance (40% not 24%) (4)", 4),
      ("Meaning: the desired blend (1.0% flavour together with 24% water and 75% sugar) is physically impossible with these three ingredients - every ingredient then has at least 1.0% flavour, two of them more, so the blend cannot be brought down to 1.0%; a negative mass means an ingredient would have to be removed (3)", 3),
      ("What to do: change the specification (accept a higher flavour level) or use another ingredient with less than 1% flavour (e.g. a flavour-free syrup/ sugar solution, or a flavour-stripped syrup) (3)", 3)],
     """With 1.1% flavour in the corn syrup the flavour balance becomes 0.015S + 0.011C + 0.010P = 1, i.e. 1.5S + 1.1C + P = 100. Subtracting the total balance S + C + P = 100 gives 0.5S + 0.1C = 0, so C = -5S. The only answer without a negative mass is S = C = 0 and P = 100 kg, but then the blend would contain 40% water instead of 24%, so the water balance fails; solving all the equations together therefore gives a negative mass for at least one syrup.
This indicates that the desired flavour level cannot be achieved: all three ingredients would contain 1.0% flavour or more (1.5%, 1.1% and 1.0%), and a blend can never have a lower concentration of a component than the lowest of its ingredients - it can reach exactly 1.0% only if it is made entirely of the 1.0% semi-syrup, which does not meet the water and sugar specifications. A negative mass in a mass balance means that the ingredient would have to be taken out of the mixture, which is physically impossible: the specification is infeasible with these raw materials.
To make the product, the processor must either accept a higher flavour level (relax the specification) or use a different ingredient with less than 1% flavour, such as a flavour-free corn syrup or a sugar solution, to dilute the flavour."""),
])

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
